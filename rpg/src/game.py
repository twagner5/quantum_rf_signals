import pygame, os, random, time, sys
from settings import WIDTH, HEIGHT, TILE_SIZE, FPS
from player import Player
from tilemap import TileMap
from npc import NPC
from enemy import Enemy
from hud import draw_text, draw_hearts, draw_dialog_box
from dialogue_system import DialogueSystem
from map_edges import map_edges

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
        self.player = Player(100,100,self.sheet, self.sounds)
        self.tileset = self.build_tileset()
        self.dialog_waiting_to_close = False

        self.choice_options = None      # list of strings
        self.choice_index = 0           # which choice is highlighted

        pygame.mixer.music.load(os.path.join("..", "assets", "audio", "bgm.ogg"))
        pygame.mixer.music.set_volume(1)   # adjust to your liking (0–1)
        pygame.mixer.music.play(-1)         # -1 = loop forever

        # EDGE LINK MAPS (replace door system)
        # example: walking off the RIGHT edge of map.csv loads map2.csv
        self.MAP_EDGE_LINKS = map_edges

        # initial map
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
        # Define NPCs/enemies per-map; they will be loaded when a map becomes active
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
                Enemy(6*48, 6*48, enemy_img, 10)
            ),
            "map2.csv": pygame.sprite.Group()  # No enemies yet
        }

        # items helper + rupee image
        class Item(pygame.sprite.Sprite):
            def __init__(self,x,y,image): super().__init__(); self.image=image; self.rect=self.image.get_rect(center=(x,y))
        ru_img = pygame.image.load(os.path.join('..','assets','sprites','rupee.png')).convert_alpha()
        self.rupee_image = ru_img

        # --- PER-MAP ITEMS ---
        self.MAP_ITEMS = {
            "map.csv": pygame.sprite.Group(
                Item(2*48+24, 10*48+24, ru_img)
            ),
            "map2.csv": pygame.sprite.Group()  # no items here yet
        }

        # Load initial map NPCs, enemies, items
        self.npcs = self.MAP_NPCS.get(self.map_name, [])
        self.enemies = self.MAP_ENEMIES.get(self.map_name, pygame.sprite.Group())
        self.items = self.MAP_ITEMS.get(self.map_name, pygame.sprite.Group())

        # --- Transition state (edge scrolling) ---
        self.transitioning = False
        self.transition_dir = None        # "left", "right", "up", "down"
        self.transition_offset = 0.0      # pixels scrolled so far
        self.transition_speed = 280.0     # pixels/sec (tweak for speed)
        self.next_map_name = None
        self.next_tmap = None             # temporary TileMap while transitioning

        # game state
        self.dialog_target = None; self.dialog_box_lines = []; self.quest_flags = {}; self.flash = 0; self.cam_shake = 0

    def drop_rupee(self, x, y):
        """Spawn a rupee at pixel position (x, y) on the current map."""
        class Item(pygame.sprite.Sprite):
            def __init__(self, x, y, image):
                super().__init__()
                self.image = image
                self.rect = image.get_rect(center=(x, y))

        rupee = Item(x, y, self.rupee_image)
        self.items.add(rupee)

    def play_cutscene(self, filename):
        from moviepy.editor import VideoFileClip

        video_path = os.path.join("../", "assets", "cutscenes", filename)

        clip = VideoFileClip(video_path)

        # Pause game audio so SFX/music don't overlap the video
        pygame.mixer.pause()

        for frame in clip.iter_frames(fps=30, dtype="uint8"):
            for event in pygame.event.get():
                if event.type == pygame.QUIT:
                    pygame.quit(); sys.exit()
                if event.type == pygame.KEYDOWN:
                    # Skip cutscene with SPACE or ESC
                    if event.key in (pygame.K_ESCAPE, pygame.K_SPACE):
                        clip.close()
                        pygame.mixer.unpause()
                        return

            # Convert MoviePy frame (numpy array) to Pygame surface
            surf = pygame.surfarray.make_surface(frame.swapaxes(0, 1))
            surf = pygame.transform.scale(surf, (WIDTH, HEIGHT))

            self.screen.blit(surf, (0, 0))
            pygame.display.update()
            self.clock.tick(30)

        clip.close()

        # Resume game audio
        pygame.mixer.unpause()

    def load_sounds(self):
        try:
            pygame.mixer.init()
            sounds = {
                'step': pygame.mixer.Sound(os.path.join('..','assets','sound','step.wav')),
                'step_run': pygame.mixer.Sound(os.path.join('..','assets','sound','step_run.wav')),
                'swing': pygame.mixer.Sound(os.path.join('..','assets','sound','sword.wav')),
                'hit': pygame.mixer.Sound(os.path.join('..','assets','sound','hit.wav')),
                'hurt': pygame.mixer.Sound(os.path.join('..','assets','sound','hurt.wav')),
                'quest': pygame.mixer.Sound(os.path.join('..','assets','sound','quest.wav')),
                'splash': pygame.mixer.Sound(os.path.join('..','assets','sound','splash.wav'))
            }
            # Set sound effect volume levels
            sounds['step'].set_volume(0.6)
            sounds['step_run'].set_volume(0.2)
            sounds['swing'].set_volume(0.7)
            sounds['hit'].set_volume(0.2)
            sounds['hurt'].set_volume(0.5)
            sounds['quest'].set_volume(1)
            sounds['splash'].set_volume(0.5)

            return sounds
        except Exception:
            return {}

    def build_tileset(self):
        grass = pygame.image.load(os.path.join('..','assets','tiles','grass.png')).convert_alpha()
        water = pygame.image.load(os.path.join('..','assets','tiles','water.png')).convert_alpha()
        wall = pygame.image.load(os.path.join('..','assets','tiles','wall.png')).convert_alpha()
        door = pygame.image.load(os.path.join('..','assets','tiles','door.png')).convert_alpha()
        return {0:(grass, False), 1:(water, False), 2:(wall, True), 3:(door, False)}

    # ---------------------------
    # Transition helpers
    # ---------------------------
    def start_transition(self, direction, next_map):
        # begin smooth transition in `direction` into `next_map`
        if self.transitioning:
            return
        self.transitioning = True
        self.transition_dir = direction
        self.transition_offset = 0.0
        self.next_map_name = next_map
        # preload target tilemap so we can draw it during scroll
        try:
            self.next_tmap = TileMap(os.path.join('..','assets','maps', self.next_map_name), self.tileset)
        except Exception:
            self.next_tmap = None
        # stop motion
        self.player.vx = 0; self.player.vy = 0

    def update_transition(self, dt):
        # advance transition
        self.transition_offset += self.transition_speed * dt

        # dimension to cross: width for left/right, height for up/down
        cross_pixels = self.tmap.width * TILE_SIZE if self.transition_dir in ('left','right') else self.tmap.height * TILE_SIZE

        if self.transition_offset >= cross_pixels:
            # finish immediately
            self.finish_transition()

    def finish_transition(self):
        # finalize map change
        self.transitioning = False
        # if next map not loaded for some reason, try to load it now
        if not self.next_tmap and self.next_map_name:
            self.next_tmap = TileMap(os.path.join('..','assets','maps', self.next_map_name), self.tileset)

        # switch to next map
        if self.next_map_name:
            self.map_name = self.next_map_name
            self.tmap = self.next_tmap

            # update world bounds
            self.player.world_w = self.tmap.width * TILE_SIZE
            self.player.world_h = self.tmap.height * TILE_SIZE

            # place player on the opposite edge depending on direction
            if self.transition_dir == 'right':
                # walked off right side -> appear on left edge of new map
                self.player.rect.left = 8
            elif self.transition_dir == 'left':
                self.player.rect.right = self.player.world_w - 8
            elif self.transition_dir == 'up':
                self.player.rect.bottom = self.player.world_h - 8
            elif self.transition_dir == 'down':
                self.player.rect.top = 8

            # stop movement
            self.player.vx = 0; self.player.vy = 0

            # load map-specific actors & items (fresh groups)
            self.npcs = self.MAP_NPCS.get(self.map_name, [])
            self.enemies = self.MAP_ENEMIES.get(self.map_name, pygame.sprite.Group())
            self.items = self.MAP_ITEMS.get(self.map_name, pygame.sprite.Group())

        # clear next map cache
        self.next_map_name = None
        self.next_tmap = None
        self.transition_dir = None
        self.transition_offset = 0.0

        # recenter camera
        self.cam.update(self.player)

    def draw_transition(self):
        """
        Draw the current map and the next map offset by transition_offset.
        We use camera rect shifts so TileMap.draw(...) still works.
        """
        if not self.transition_dir:
            return

        # current camera rect
        cam_curr = self.cam.rect.copy()
        offset = int(self.transition_offset)

        curr_map_pixels_w = self.tmap.width * TILE_SIZE
        curr_map_pixels_h = self.tmap.height * TILE_SIZE

        # Calculate shifted camera rects depending on direction
        if self.transition_dir == 'right':
            cam_curr.x += offset                      # moves current map left visually
            cam_next = self.cam.rect.copy()
            cam_next.x = self.cam.rect.x - curr_map_pixels_w + offset
        elif self.transition_dir == 'left':
            cam_curr.x -= offset                      # moves current map right visually
            cam_next = self.cam.rect.copy()
            cam_next.x = self.cam.rect.x + curr_map_pixels_w - offset
        elif self.transition_dir == 'down':
            cam_curr.y += offset                      # moves current map up visually
            cam_next = self.cam.rect.copy()
            cam_next.y = self.cam.rect.y - curr_map_pixels_h + offset
        else:  # up
            cam_curr.y -= offset                      # moves current map down visually
            cam_next = self.cam.rect.copy()
            cam_next.y = self.cam.rect.y + curr_map_pixels_h - offset

        # draw current map
        try:
            self.tmap.draw(self.screen, cam_curr)
        except Exception:
            # fallback: draw with unshifted camera
            self.tmap.draw(self.screen, self.cam.rect)

        # draw current map actors shifted with cam_curr
        for n in self.npcs:
            try:
                self.screen.blit(n.image, (n.rect.x - cam_curr.x, n.rect.y - cam_curr.y))
            except Exception:
                pass
        for e in self.enemies:
            try:
                self.screen.blit(e.image, (e.rect.x - cam_curr.x, e.rect.y - cam_curr.y), sounds=self.sounds)
            except Exception:
                pass
        for it in self.items:
            try:
                self.screen.blit(it.image, (it.rect.x - cam_curr.x, it.rect.y - cam_curr.y))
            except Exception:
                pass

        # draw player shifted with cam_curr
        try:
            self.screen.blit(self.player.image, (self.player.rect.x - cam_curr.x, self.player.rect.y - cam_curr.y))
        except Exception:
            pass

        # draw next map tiles using preloaded next_tmap (if available)
        if self.next_tmap:
            try:
                self.next_tmap.draw(self.screen, cam_next)
            except Exception:
                pass

        # optionally draw a basic fade overlay (softening transition)
        # alpha fade where edge is being crossed (subtle)
        # We avoid heavy surfaces on some systems; keep it light:
        # compute a small overlay alpha based on how far into the transition we are
        # (not required, remove if performance issues)
        #alpha = int(min(120, (offset / max(1, curr_map_pixels_w)) * 120))
        #if alpha > 0:
        #    s = pygame.Surface((WIDTH, HEIGHT), pygame.SRCALPHA)
        #    s.fill((0,0,0, alpha))
        #    self.screen.blit(s, (0,0))

    # ---------------------------
    # Main loop
    # ---------------------------
    def loop(self):
        dt = self.clock.tick(FPS) / 1000.0

        # process events (always allow quitting)
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit(); sys.exit()
            if event.type == pygame.KEYDOWN:
                # still allow PAUSE even if transitioning
                if event.key == pygame.K_p:
                    return 'pause'
                if not self.transitioning:
            #         if event.key == pygame.K_SPACE:
            #             if self.dialog_target:
            #                 node = self.dialog_target.current_line()
            #                 if node and node.get('choices'):
            #                     # for now, choose first choice automatically
            #                     self.dialog_target.choose(0)
            #                     node = self.dialog_target.current_line()
            #                     if node:
            #                         self.dialog_box_lines = [node.get('text','')]
            #                         # -------- CUTSCENE CHECK --------
            #                         if "cutscene" in node:
            #                             self.dialog_target = None
            #                             return ("cutscene", node["cutscene"])
            #                         # --------------------------------
            #                 else:
            #                     self.dialog_target.next_line()
            #                     line = self.dialog_target.current_line()
            #                     if line:
            #                         self.dialog_box_lines = [line.get('text','')]
            #                         # -------- CUTSCENE CHECK --------
            #                         if "cutscene" in line:
            #                             self.dialog_target = None
            #                             return ("cutscene", line["cutscene"])
            #                         # --------------------------------
            #                     else:
            #                         self.dialog_box_lines = []
            #                         self.dialog_target = None
            #             else:
            #                 self.player.do_attack()
            #         if event.key == pygame.K_z:
            #             for n in self.npcs:
            #                 if self.player.rect.colliderect(n.rect.inflate(24,24)):
            #                     n.start_dialog(); self.dialog_target = n
            #                     node = n.current_line()
            #                     if node:
            #                         self.dialog_box_lines = [node.get('text','')]
            #                     break
                        if event.key == pygame.K_SPACE:
                            if self.dialog_target:
                                # If we are on an end-node, SPACE closes the dialog
                                if self.dialog_waiting_to_close:
                                    self.dialog_target = None
                                    self.dialog_box_lines = []
                                    self.dialog_waiting_to_close = False
                                    return

                                node = self.dialog_target.current_line()

                                if node and node.get("choices"):
                                    choices = node["choices"]

                                    # Determine the actual selected choice
                                    chosen = choices[self.choice_index]
                                    goto = chosen["goto"]

                                    new_node = self.dialog_target.choose(goto)

                                    if new_node:
                                        # show the new line
                                        self.dialog_box_lines = [new_node.get("text", "")]

                                        # check for new choices
                                        if new_node.get("choices"):
                                            self.choice_options = [c["text"] for c in new_node["choices"]]
                                            self.choice_index = 0
                                            for i, c in enumerate(self.choice_options):
                                                prefix = "> " if i == self.choice_index else "  "
                                                self.dialog_box_lines.append(prefix + c)

                                        else:
                                            self.choice_options = []
                                            self.choice_index = 0

                                        # Mark if this new node is an end-node
                                        self.dialog_waiting_to_close = new_node.get("end", False)

                                        # cutscene trigger
                                        if "cutscene" in new_node:
                                            self.play_cutscene(new_node["cutscene"])
                                        if new_node.get("end") or self.dialog_target.current_line() is None:
                                            self.dialog_target = None
                                            self.dialog_box_lines = []
                                            return
                                    else:
                                        # safety fallback
                                        self.dialog_target = None
                                        self.dialog_box_lines = []
                                else:
                                    # no choices → linear next
                                    self.dialog_target.next_line()
                                    line = self.dialog_target.current_line()
                                    if line:
                                        self.dialog_box_lines = [line.get("text","")]

                                        # Mark if this is an end-node
                                        self.dialog_waiting_to_close = line.get("end", False)

                                        # cutscene trigger?
                                        if "cutscene" in line:
                                            self.play_cutscene(line["cutscene"])
                                    else:
                                        # no next line → end dialog regardless
                                        self.dialog_target = None
                                        self.dialog_box_lines = []
                            else:
                                self.player.do_attack()
                        if event.key == pygame.K_z:
                            for n in self.npcs:
                                if self.player.rect.colliderect(n.rect.inflate(24,24)):
                                    n.start_dialog(); self.dialog_target = n
                                    node = n.current_line()
                                    if node:
                                        self.dialog_box_lines = [node.get('text','')]
                                        if node.get("choices"):
                                            self.choice_options = [c["text"] for c in node["choices"]]
                                            self.choice_index = 0
                                            for i, c in enumerate(self.choice_options):
                                                prefix = "> " if i == self.choice_index else "  "
                                                self.dialog_box_lines.append(prefix + c)
                                        else:
                                            self.choice_options = []
                        if self.dialog_target and self.choice_options:

                            if event.key == pygame.K_UP:
                                self.choice_index = (self.choice_index - 1) % len(self.choice_options)

                            if event.key == pygame.K_DOWN:
                                self.choice_index = (self.choice_index + 1) % len(self.choice_options)

                            # Rebuild dialog lines to show updated selection
                            node = self.dialog_target.current_line()
                            if node:
                                self.dialog_box_lines = [node.get("text","")]
                                for i, c in enumerate(self.choice_options):
                                    prefix = "> " if i == self.choice_index else "  "
                                    self.dialog_box_lines.append(prefix + c)

        # If in transition, advance transition and draw; skip gameplay updates
        if self.transitioning:
            self.update_transition(dt)
            # draw transition frames
            self.screen.fill((30,40,50))
            self.draw_transition()
            pygame.display.flip()
            return None

        # normal gameplay update
        keys = pygame.key.get_pressed(); self.player.handle_input(keys)
        self.player.update(
            dt,
            solid_tiles=self.tmap.solid_tiles,
            tilemap=self.tmap.map,
            sounds=self.sounds,
            npc_list=self.npcs
        )

        # death check
        if self.player.health <= 0:
            return 'death'

        # update NPCs and enemies with collision against solids
        for n in self.npcs:
            n.update(dt, player=self.player, solid_tiles=self.tmap.solid_tiles)
        for e in list(self.enemies):
            e.update(
                dt,
                self.player,
                solid_tiles=self.tmap.solid_tiles,
                npc_list=self.npcs
            )

        # attack handling
        hitbox = self.player.attack_hitbox()
        if hitbox:
            try:
                sound = self.sounds.get('swing')
                if sound:
                    sound.stop()
                    sound.play()
            except: pass
            for e in list(self.enemies):
                if hitbox.colliderect(e.rect):
                    nx = e.rect.centerx - self.player.rect.centerx; ny = e.rect.centery - self.player.rect.centery
                    nd = (nx*nx + ny*ny) ** 0.5 or 1
                    kb = (int((nx/nd)*12), int((ny/nd)*12))
                    e.hurt(1, kb, sounds=self.sounds)
                    if e.hp <= 0:
                        # play death hit sound
                        try:
                            sound = self.sounds.get('hit')
                            if sound:
                                sound.stop()
                                sound.play()
                        except:
                            pass
                        # -------------- RUPEE DROP --------------
                        # 50% chance (change to any % you want)
                        if random.random() < 0.50:
                            self.drop_rupee(e.rect.centerx, e.rect.centery)
                        self.enemies.remove(e)

        # item pickup
        for it in list(self.items):
            if self.player.rect.colliderect(it.rect):
                self.player.rupees += 1
                self.items.remove(it)
                try:
                    sound = self.sounds.get('quest')
                    if sound:
                        sound.stop()
                        sound.play()
                except:
                    pass

        # EDGE-BASED TRANSITION TRIGGER: check if player touches world edges
        links = self.MAP_EDGE_LINKS.get(self.map_name, {})
        # right
        if self.player.rect.right >= self.player.world_w:
            if "right" in links:
                self.start_transition("right", links["right"])
        # left
        elif self.player.rect.left <= 0:
            if "left" in links:
                self.start_transition("left", links["left"])
        # up
        elif self.player.rect.top <= 0:
            if "up" in links:
                self.start_transition("up", links["up"])
        # down
        elif self.player.rect.bottom >= self.player.world_h:
            if "down" in links:
                self.start_transition("down", links["down"])

        # camera
        self.cam.update(self.player)
        cam_used = self.cam.rect.copy()

        # draw normal (non-transition)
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

        # # Draw choices
        # if self.choice_options:
        #     x = 50
        #     y = HEIGHT - 150
        #     for i, option in enumerate(self.choice_options):
        #         text = option["text"] if isinstance(option, dict) else option
        #         prefix = "> " if i == self.choice_index else "  "
        #         draw_text(self.screen, prefix + text, (x, y + i * 24))

        pygame.display.flip()
        return None
