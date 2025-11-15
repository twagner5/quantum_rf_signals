import pygame
from settings import TILE_SIZE
class Player(pygame.sprite.Sprite):
    def __init__(self, x, y, sheet=None, sounds=None):
        super().__init__()
        self.sounds = sounds
        self.sheet = sheet
        self.frame_w = TILE_SIZE; self.frame_h = TILE_SIZE
        self.frame = 1; self.dir = 0
        self.image = pygame.Surface((self.frame_w, self.frame_h), pygame.SRCALPHA)
        if sheet:
            try:
                self.image.blit(self.sheet, (0,0), (self.frame*self.frame_w, self.dir*self.frame_h, self.frame_w, self.frame_h))
            except Exception:
                pass
        self.rect = self.image.get_rect(topleft=(x,y))
        self.vx = 0; self.vy = 0
        self.base_speed = 120; self.speed = self.base_speed
        self.run_multiplier = 1.7
        self.step_timer = 0.0; self.step_interval = 0.28; self.run_step_interval = 0.14
        self.attack_cooldown = 0.0; self.attacking = False
        self.attack_anim = 0.0; self.attack_anim_time = 0.28
        self.max_health = 6; self.health = 6; self.rupees = 0
        self.world_w = 0; self.world_h = 0
        # Swimming system
        self.is_swimming = False
        self.speed_walk = self.base_speed
        self.speed_swim = 60          # half speed while swimming
        self.last_safe_pos = (x, y)   # so player doesn’t get stuck
    def handle_input(self, keys):
        run = keys[pygame.K_LSHIFT] or keys[pygame.K_RSHIFT]
        if self.is_swimming:
            self.speed = self.speed_swim
        else:
            self.speed = self.base_speed * (self.run_multiplier if run else 1.0)
        if self.attacking:
            self.vx = 0; self.vy = 0; return
        self.vx = 0; self.vy = 0
        if keys[pygame.K_LEFT] or keys[pygame.K_a]: self.vx = -1; self.dir = 1
        if keys[pygame.K_RIGHT] or keys[pygame.K_d]: self.vx = 1; self.dir = 2
        if keys[pygame.K_UP] or keys[pygame.K_w]: self.vy = -1; self.dir = 3
        if keys[pygame.K_DOWN] or keys[pygame.K_s]: self.vy = 1; self.dir = 0
    def update(self, dt, solid_tiles=None, tilemap=None, sounds=None, npc_list=None):
        # Save safe standing position when not swimming
        if not self.is_swimming:
            self.last_safe_pos = self.rect.center
        if self.attack_cooldown > 0: self.attack_cooldown -= dt
        else: self.attacking = False
        moving = self.vx != 0 or self.vy != 0
        if moving:
            self.step_timer -= dt
            interval = self.run_step_interval if self.speed > self.base_speed else self.step_interval
            if self.step_timer <= 0:
                self.step_timer = interval
                try:
                    if sounds and not self.is_swimming:
                        if self.speed > self.base_speed: sounds['step_run'].play()
                        else: sounds['step'].play()
                    elif sounds and self.is_swimming:
                        sound = self.sounds.get('splash')
                        if sound:
                            sound.play()
                except Exception: pass
        mvx = self.vx; mvy = self.vy
        if mvx != 0 and mvy != 0: mvx *= 0.7071; mvy *= 0.7071
        dx = mvx * self.speed * dt; dy = mvy * self.speed * dt
        self.rect.x += int(dx)
        if solid_tiles:
            hits = [t for t in solid_tiles if t.rect.colliderect(self.rect)]
            for t in hits:
                if dx > 0: self.rect.right = t.rect.left
                elif dx < 0: self.rect.left = t.rect.right
        # --- NPC COLLISION (X direction) ---
        if npc_list:
            for n in npc_list:
                if self.rect.colliderect(n.rect):
                    if dx > 0:
                        self.rect.right = n.rect.left
                    elif dx < 0:
                        self.rect.left = n.rect.right
        self.rect.y += int(dy)
        if solid_tiles:
            hits = [t for t in solid_tiles if t.rect.colliderect(self.rect)]
            for t in hits:
                if dy > 0: self.rect.bottom = t.rect.top
                elif dy < 0: self.rect.top = t.rect.bottom
        # --- NPC COLLISION (Y direction) ---
        if npc_list:
            for n in npc_list:
                if self.rect.colliderect(n.rect):
                    if dy > 0:
                        self.rect.bottom = n.rect.top
                    elif dy < 0:
                        self.rect.top = n.rect.bottom
        # --- WORLD BOUNDARY COLLISION ---
        if self.rect.left < 0:
            self.rect.left = 0
        if self.rect.top < 0:
            self.rect.top = 0
        if self.rect.right > self.world_w:
            self.rect.right = self.world_w
        if self.rect.bottom > self.world_h:
            self.rect.bottom = self.world_h
        # --- SWIMMING CHECK ---
        if tilemap:
            tx = self.rect.centerx // TILE_SIZE
            ty = self.rect.centery // TILE_SIZE

            try:
                tile = int(tilemap[ty][tx])
            except:
                tile = 0

            if tile == 1:  # water tile
                if not self.is_swimming:
                    self.set_swimming(True, sounds=sounds)
                self.speed = self.speed_swim
            else:
                if self.is_swimming:
                    self.set_swimming(False, sounds=sounds)
                # reset walking speed (handle_input will reapply run multiplier)
                self.speed = self.base_speed

        if self.attack_anim > 0: self.attack_anim -= dt
    def do_attack(self):
        if self.attack_cooldown <= 0:
            self.attack_cooldown = 0.25; self.attacking = True; self.attack_anim = self.attack_anim_time
    def attack_hitbox(self):
        if self.attack_cooldown > 0.0:
            size = pygame.Rect(0,0, int(TILE_SIZE*0.6), int(TILE_SIZE*0.6))
            if self.dir == 0:
                size.centerx = self.rect.centerx; size.top = self.rect.bottom
            elif self.dir == 3:
                size.centerx = self.rect.centerx; size.bottom = self.rect.top
            elif self.dir == 1:
                size.centery = self.rect.centery; size.right = self.rect.left
            else:
                size.centery = self.rect.centery; size.left = self.rect.right
            return size
        return None
    def take_damage(self, amt, kb=(0,0), sounds=None):
        self.health -= amt
        if self.health < 0: self.health = 0
        self.rect.x += kb[0]; self.rect.y += kb[1]
        try:
            sound = self.sounds.get('hurt')
            if sound:
                sound.stop()
                sound.play()
        except Exception: pass
    def set_swimming(self, swimming, sounds=None):
        if swimming and not self.is_swimming:
            self.is_swimming = True
        elif not swimming and self.is_swimming:
            self.is_swimming = False
