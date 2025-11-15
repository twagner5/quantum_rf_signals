import pygame, math
class Enemy(pygame.sprite.Sprite):
    def __init__(self,x,y,image, health):
        super().__init__(); self.image=image; self.rect=self.image.get_rect(topleft=(x,y))
        self.hp=health; self.speed=60; self.chase_distance=160; self.knockback=18
        self.patrol=[]; self.current=0
    def hurt(self, amt, kb=(0,0), sounds=None):
        self.hp -= amt
        try:
            if sounds and 'hit' in sounds: sounds['hit'].play()
        except Exception: pass
        self.rect.x += kb[0]; self.rect.y += kb[1]
    def update(self, dt, player, solid_tiles=None, npc_list=None, sounds=None):
        # --- MOVEMENT VECTOR (Chasing or Patrolling) ---
        mvx = 0
        mvy = 0

        # Chase player
        dx = player.rect.centerx - self.rect.centerx
        dy = player.rect.centery - self.rect.centery
        dist = math.hypot(dx, dy)

        if dist < self.chase_distance:
            if dist != 0:
                mvx = (dx / dist)
                mvy = (dy / dist)
        elif self.patrol:
            # Patrolling mode
            tx, ty = self.patrol[self.current]
            pdx = tx - self.rect.x
            pdy = ty - self.rect.y
            pdist = math.hypot(pdx, pdy)

            if pdist < 6:
                self.current = (self.current + 1) % len(self.patrol)
            else:
                mvx = pdx / pdist
                mvy = pdy / pdist

        # --- APPLY MOVEMENT ---
        dx = mvx * self.speed * dt
        dy = mvy * self.speed * dt

        # -------- HANDLE X MOVEMENT + WALL COLLISION --------
        self.rect.x += int(dx)
        if solid_tiles:
            hits = [t for t in solid_tiles if t.rect.colliderect(self.rect)]
            for t in hits:
                if dx > 0:
                    self.rect.right = t.rect.left
                elif dx < 0:
                    self.rect.left = t.rect.right

        # -------- HANDLE Y MOVEMENT + WALL COLLISION --------
        self.rect.y += int(dy)
        if solid_tiles:
            hits = [t for t in solid_tiles if t.rect.colliderect(self.rect)]
            for t in hits:
                if dy > 0:
                    self.rect.bottom = t.rect.top
                elif dy < 0:
                    self.rect.top = t.rect.bottom

        # -------- COLLISION WITH PLAYER --------
        if self.rect.colliderect(player.rect):
            # Damage Player
            nx = player.rect.centerx - self.rect.centerx
            ny = player.rect.centery - self.rect.centery
            nd = math.hypot(nx, ny) or 1
            kb = (int((nx / nd) * self.knockback), int((ny / nd) * self.knockback))

            player.take_damage(1, kb, player.sounds if hasattr(player, "sounds") else None)

            # Also push enemy slightly away so they don't overlap
            self.rect.x -= int(mvx * 10)
            self.rect.y -= int(mvy * 10)

        # -------- NPC AVOIDANCE (Optional) --------
        if npc_list:
            for npc in npc_list:
                if npc.rect.colliderect(self.rect):
                    # Push apart gently
                    if abs(dx) > abs(dy):
                        self.rect.x -= int(dx * 0.5)
                    else:
                        self.rect.y -= int(dy * 0.5)
