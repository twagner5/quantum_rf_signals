import pygame, os, random, time, sys
from settings import WIDTH, HEIGHT, TILE_SIZE, FPS
from player import Player
from tilemap import TileMap
from npc import NPC
from enemy import Enemy
from hud import draw_text, draw_hearts, draw_dialog_box
from dialogue_system import DialogueSystem

class Camera:
    def __init__(self,w,h): self.rect = pygame.Rect(0,0,w,h)
    def update(self,target):
        x = target.rect.centerx - WIDTH//2; y = target.rect.centery - HEIGHT//2
        self.rect.x = max(0, min(x, target.world_w - WIDTH)); self.rect.y = max(0, min(y, target.world_h - HEIGHT))

class Game:
    def __init__(self, screen):
        self.screen = screen
        self.clock = pygame.time.Clock()
        self.sounds = self.load_sounds()
        self.sheet = pygame.image.load(os.path.join('..','assets','sprites','hero_sheet.png')).convert_alpha()
        self.player = Player(100,100,self.sheet)
        self.tileset = self.build_tileset()
        self.DOOR_LINKS = {
            "map.csv": [
                {"x": 2, "y": 2, "target_map": "map2.csv", "spawn_x": 2, "spawn_y": 2}
            ],
            "map2.csv": [
                {"x": 16, "y": 9, "target_map": "map.csv", "spawn_x": 16, "spawn_y": 9}
            ]
        }
        self.map_name = 'map.csv'
        self.tmap = TileMap(os.path.join('..','assets','maps',self.map_name), self.tileset)
        # spawn safety
        self.player.world_w = self.tmap.width * TILE_SIZE; self.player.world_h = self.tmap.height * TILE_SIZE
        spawn_found=False
        for ry,row in enumerate(self.tmap.map):
            for rx,cell in enumerate(row):
                try: idx=int(cell)
                except: idx=0
                if idx != 2:
                    self.player.rect.topleft = (rx * TILE_SIZE + 8, ry * TILE_SIZE + 8)
                    spawn_found=True; break
            if spawn_found: break
        self.cam = Camera(self.player.world_w, self.player.world_h)
        # dialogue & quests
        self.dialog_db = DialogueSystem(os.path.join('..','src','dialogues.json'))
        d1 = self.dialog_db.get_dialog('villager')
        d2 = self.dialog_db.get_dialog('warden')
        # --- PER-MAP NPC & ENEMY REGISTRY ---
        self.MAP_NPCS = {
            "map.csv": [
                NPC(13*48,7*48, 'Villager', d1,
                    portrait=os.path.join('..','assets','sprites','villager.png'),
                    patrol=[(13*48,7*48),(14*48,5*48)]
                )
            ],
            "map2.csv": [
                NPC(8*48,10*48, 'Warden', d2,
                    portrait=os.path.join('..','assets','sprites','villager2.png'),
                    patrol=[(8*48,10*48),(10*48,11*48)]
                )
            ]
        }

        enemy_img = pygame.image.load(os.path.join('..','assets','sprites','enemy.png')).convert_alpha()

        self.MAP_ENEMIES = {
            "map.csv": pygame.sprite.Group(
                Enemy(6*48, 6*48, enemy_img)
            ),
            "map2.csv": pygame.sprite.Group()  # No enemies yet
        }

        # items
        class Item(pygame.sprite.Sprite):
            def __init__(self,x,y,image): super().__init__(); self.image=image; self.rect=self.image.get_rect(center=(x,y))
        ru_img = pygame.image.load(os.path.join('..','assets','sprites','rupee.png')).convert_alpha()

        # --- PER-MAP ITEMS ---
        self.MAP_ITEMS = {
            "map.csv": pygame.sprite.Group(
                Item(2*48+24, 10*48+24, ru_img)
            ),
            "map2.csv": pygame.sprite.Group()  # no items here yet
        }

        # Load initial map NPCs & enemies
        self.npcs = self.MAP_NPCS.get(self.map_name, [])
        self.enemies = self.MAP_ENEMIES.get(self.map_name, pygame.sprite.Group())
        self.items = self.MAP_ITEMS.get(self.map_name, pygame.sprite.Group())
        # game state
        self.dialog_target = None; self.dialog_box_lines = []; self.quest_flags = {}; self.flash = 0; self.cam_shake = 0

    def load_sounds(self):
        try:
            pygame.mixer.init()
            return {
                'step': pygame.mixer.Sound(os.path.join('..','assets','sound','step.wav')),
                'step_run': pygame.mixer.Sound(os.path.join('..','assets','sound','step_run.wav')),
                'swing': pygame.mixer.Sound(os.path.join('..','assets','sound','sword.mp3')),
                'hit': pygame.mixer.Sound(os.path.join('..','assets','sound','hit.wav')),
                'hurt': pygame.mixer.Sound(os.path.join('..','assets','sound','hurt.wav')),
                'quest': pygame.mixer.Sound(os.path.join('..','assets','sound','quest.wav'))
            }
        except Exception:
            return {}

    def build_tileset(self):
        grass = pygame.image.load(os.path.join('..','assets','tiles','grass.png')).convert_alpha()
        water = pygame.image.load(os.path.join('..','assets','tiles','water.png')).convert_alpha()
        wall = pygame.image.load(os.path.join('..','assets','tiles','wall.png')).convert_alpha()
        door = pygame.image.load(os.path.join('..','assets','tiles','door.png')).convert_alpha()
        return {0:(grass, False), 1:(water, False), 2:(wall, True), 3:(door, False)}

    def loop(self):
        dt = self.clock.tick(FPS) / 1000.0
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit(); sys.exit()
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_p:
                    return 'pause'
                if event.key == pygame.K_SPACE:
                    if self.dialog_target:
                        node = self.dialog_target.current_line()
                        if node and node.get('choices'):
                            # for now, choose first choice automatically
                            self.dialog_target.choose(0)
                            node = self.dialog_target.current_line()
                            if node: self.dialog_box_lines = [node.get('text','')]
                        else:
                            self.dialog_target.next_line()
                            line = self.dialog_target.current_line()
                            if line:
                                self.dialog_box_lines = [line.get('text','')]
                            else:
                                self.dialog_box_lines = []
                                self.dialog_target = None
                    else:
                        self.player.do_attack()
                if event.key == pygame.K_z:
                    for n in self.npcs:
                        if self.player.rect.colliderect(n.rect.inflate(24,24)):
                            n.start_dialog(); self.dialog_target = n
                            node = n.current_line()
                            if node:
                                self.dialog_box_lines = [node.get('text','')]
                            break

        keys = pygame.key.get_pressed(); self.player.handle_input(keys)
        self.player.update(dt, self.tmap.solid_tiles, sounds=self.sounds, npc_list=self.npcs)
        if self.player.health <= 0:
            print("DEBUG: Player died, returning death")
            return 'death'
        for n in self.npcs:
            n.update(dt, player=self.player, solid_tiles=self.tmap.solid_tiles)
        for e in list(self.enemies):
            e.update(
                dt,
                self.player,
                solid_tiles=self.tmap.solid_tiles,
                npc_list=self.npcs
            )
        hitbox = self.player.attack_hitbox()
        if hitbox:
            try:
                sound = self.sounds.get('swing')
                if sound:
                    sound.play()
            except: pass
            for e in list(self.enemies):
                if hitbox.colliderect(e.rect):
                    nx = e.rect.centerx - self.player.rect.centerx; ny = e.rect.centery - self.player.rect.centery
                    nd = (nx*nx + ny*ny) ** 0.5 or 1
                    kb = (int((nx/nd)*12), int((ny/nd)*12))
                    e.hurt(1, kb, sounds=self.sounds)
                    if e.hp <= 0:
                        try:
                            sound = self.sounds.get('hit')
                            if sound:
                                sound.play()
                        except: pass
                        self.enemies.remove(e)
        for it in list(self.items):
            if self.player.rect.colliderect(it.rect):
                self.player.rupees += 1
                self.items.remove(it)
                try:
                    sound = self.sounds.get('quest')
                    if sound:
                        sound.play()
                except:
                    pass
        # door transition
        px = self.player.rect.centerx // TILE_SIZE
        py = self.player.rect.centery // TILE_SIZE

        try:
            tile = self.tmap.map[py][px]
        except:
            tile = None

        if tile is not None and tile != '':
            # --- WATER / SWIMMING SYSTEM ---
            # Water tile ID = 1 (from your tileset)
            if int(tile) == 1:
                self.player.set_swimming(True, self.sounds)
            else:
                self.player.set_swimming(False, self.sounds)
            if int(tile) == 3:  # door
                door_list = self.DOOR_LINKS.get(self.map_name, [])
                for door in door_list:
                    if door["x"] == px and door["y"] == py:
                        target = door["target_map"]
                        # Load new map
                        self.map_name = target
                        self.tmap = TileMap(os.path.join('..','assets','maps', target), self.tileset)
                        # Update world size
                        self.player.world_w = self.tmap.width * TILE_SIZE
                        self.player.world_h = self.tmap.height * TILE_SIZE
                        # Place player
                        self.player.rect.topleft = (
                            door["spawn_x"] * TILE_SIZE,
                            door["spawn_y"] * TILE_SIZE
                        )
                        # Stop sliding movement
                        self.player.vx = 0
                        self.player.vy = 0
                        # --- LOAD MAP-SPECIFIC NPCs AND ENEMIES ---
                        self.npcs = self.MAP_NPCS.get(self.map_name, [])
                        self.enemies = self.MAP_ENEMIES.get(self.map_name, pygame.sprite.Group())
                        self.items = self.MAP_ITEMS.get(self.map_name, pygame.sprite.Group())

                        # recenter camera now that player moved
                        self.cam.update(self.player)

                        break

        # camera
        self.cam.update(self.player)
        cam_used = self.cam.rect.copy()
        # draw
        self.screen.fill((30,40,50))
        self.tmap.draw(self.screen, cam_used)
        for n in self.npcs: n.draw(self.screen)
        for e in self.enemies: self.screen.blit(e.image, (e.rect.x - cam_used.x, e.rect.y - cam_used.y))
        for it in self.items: self.screen.blit(it.image, (it.rect.x - cam_used.x, it.rect.y - cam_used.y))
        self.screen.blit(self.player.image, (self.player.rect.x - cam_used.x, self.player.rect.y - cam_used.y))
        if getattr(self.player,'attack_anim',0) > 0:
            try:
                slash = pygame.image.load(os.path.join('..','assets','sprites','sword_slash.png')).convert_alpha()
                total = slash.get_width() // 48
                tnorm = self.player.attack_anim / self.player.attack_anim_time
                idx = int((1-tnorm) * total); idx = max(0, min(total-1, idx))
                frame = slash.subsurface((idx*48,0,48,48))
                self.screen.blit(frame, (self.player.rect.centerx - cam_used.x - 48//4, self.player.rect.centery - cam_used.y - 48//4))
            except: pass
        draw_text(self.screen, f'Rupees: {self.player.rupees}, Health: {self.player.health}', (12,12))
        draw_text(self.screen, 'SPACE: attack • Z: talk • P: pause', (12,40))
        draw_hearts(self.screen, self.player)
        if self.dialog_box_lines:
            draw_dialog_box(self.screen, self.dialog_box_lines, WIDTH, HEIGHT)
        pygame.display.flip()
        return None
