import pygame, math, random

class NPC(pygame.sprite.Sprite):
    def __init__(self,x,y,name,dialog_data, portrait=None, patrol=None):
        super().__init__()
        self.image = pygame.image.load(portrait).convert_alpha() if portrait else pygame.Surface((48,48), pygame.SRCALPHA)
        if not portrait:
            self.image.fill((180,150,90)); pygame.draw.rect(self.image,(60,40,20),(8,6,32,24))
        self.rect = self.image.get_rect(topleft=(x,y))
        self.name = name
        self.dialog_lines = dialog_data
        #self.dialog = dialog_data
        self.dialog_index = 0
        self.talking = False
        self.patrol = patrol or []
        self.start_id = next(iter(dialog_data), None)
        self.current_id = None
        self.current = 0
        self.dialog_active = False
        self.pidx = 0
        self.wait = 0
        self.wander_timer = 0
        self.wander_interval = random.uniform(1.5, 3.0)
        self.wander_dir = pygame.Vector2(0,0)
        self.wander_rect = pygame.Rect(x - 96, y - 96, 192, 192)
        self.speed = 50   # slow gentle NPC movement
    # def start_dialog(self):
    #     self.talking = True; self.dialog_index = 0; self.current = 0
    # def current_line(self):
    #     if not self.talking: return None
    #     lines = self.dialog.get('lines', [])
    #     if self.dialog_index < len(lines):
    #         return lines[self.dialog_index]
    #     return None

    def start_dialog(self):
        self.current_id = self.start_id
        self.dialog_active = True

    def current_line(self):
        if not self.current_id:
            return None
        return self.dialog_lines[self.current_id]

    # def next_line(self):
    #     """Advance linear dialogs that have 'next' or 'end'."""
    #     node = self.current_line()
    #     if not node:
    #         return None

    #     if node.get("end"):
    #         # End conversation
    #         self.dialog_active = False
    #         self.current_id = None
    #         return None

    #     # If linear "next"
    #     next_id = node.get("next")
    #     if next_id:
    #         self.current_id = next_id
    #         return self.current_line()

    #     # If choices exist, caller handles them — stop here
    #     if node.get("choices"):
    #         return node

    #     # Default end
    #     self.dialog_active = False
    #     self.current_id = None
    #     return None

    def next_line(self):
        node = self.current_line()
        if not node:
            return None

        # If this line is the last line, DO NOT end automatically.
        # Just return the same node and let SPACE close it later.
        if node.get("end"):
            return node

        # Normal linear next
        next_id = node.get("next")
        if next_id:
            self.current_id = next_id
            return self.current_line()

        # If choices exist, stop here
        if node.get("choices"):
            return node

        # Default: no next → treat as an end line
        return node

    def choose(self, goto_id):
        """goto_id is a string like 'v_yes' or 'v_no'."""
        if goto_id not in self.dialog_lines:
            print("WARNING: Missing dialog ID:", goto_id)
            self.dialog_active = False
            return None

        self.current_id = goto_id
        return self.current_line()

    # def choose(self, choice):
    #     """
    #     choice can be either:
    #     - an integer index
    #     - a dict with {"text": ..., "next": ...}
    #     """

    #     node = self.dialog[self.current]
    #     choices = node.get('choices', [])

    #     # If choice is a dict, pull its "next" value
    #     if isinstance(choice, dict):
    #         next_id = choice.get("next")
    #         if next_id is not None and next_id < len(self.dialog):
    #             self.current = next_id
    #         else:
    #             self.current = None
    #         return

    #     # If choice is an index
    #     if isinstance(choice, int) and 0 <= choice < len(choices):
    #         next_id = choices[choice].get("next")
    #         if next_id is not None and next_id < len(self.dialog):
    #             self.current = next_id
    #         else:
    #             self.current = None
    #     else:
    #         self.current = None

    # def next_line(self):
    #     self.dialog_index += 1
    #     if self.dialog_index >= len(self.dialog.get('lines', [])):
    #         self.talking = False

    def choose_new_direction(self):
        """Pick a random movement vector including idle."""
        dirs = [
            pygame.Vector2(0, 0),
            pygame.Vector2(1, 0),
            pygame.Vector2(-1, 0),
            pygame.Vector2(0, 1),
            pygame.Vector2(0, -1),
        ]
        self.target_dir = random.choice(dirs)
        self.move_timer = random.uniform(0.8, 1.6)

    def update(self, dt, player, solid_tiles):
        # Pick new move direction
        if self.wander_timer <= 0:
            self.choose_new_direction()
        else:
            self.wander_timer -= dt

        if self.target_dir.length() == 0:
            return  # NPC idle, not moving

        # Proposed movement
        dx = self.target_dir.x * self.speed * dt
        dy = self.target_dir.y * self.speed * dt

        # --- X MOVEMENT ---
        self.rect.x += int(dx)

        # Solid tile collisions
        for t in solid_tiles:
            if t.rect.colliderect(self.rect):
                # Undo movement if blocked
                self.rect.x -= int(dx)
                dx = 0
                self.target_dir.x = 0

        # Wander-box boundaries
        if not self.wander_rect.contains(self.rect):
            self.rect.x -= int(dx)
            self.target_dir.x = 0

        # Player collision
        if self.rect.colliderect(player.rect):
            self.rect.x -= int(dx)
            self.target_dir.x = 0

        # --- Y MOVEMENT ---
        self.rect.y += int(dy)

        for t in solid_tiles:
            if t.rect.colliderect(self.rect):
                self.rect.y -= int(dy)
                dy = 0
                self.target_dir.y = 0

        if not self.wander_rect.contains(self.rect):
            self.rect.y -= int(dy)
            self.target_dir.y = 0

        if self.rect.colliderect(player.rect):
            self.rect.y -= int(dy)
            self.target_dir.y = 0

    def draw(self, surf):
        surf.blit(self.image, self.rect)

    def _collide_solid(self, solid_tiles):
        for tile in solid_tiles:
            if self.rect.colliderect(tile):
                return True
        return False
