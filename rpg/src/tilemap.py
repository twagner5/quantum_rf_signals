import pygame, csv
from settings import TILE_SIZE
class Tile(pygame.sprite.Sprite):
    def __init__(self, image, x, y, solid=False, index=0):
        super().__init__()
        self.image = image
        self.rect = self.image.get_rect(topleft=(x,y))
        self.solid = solid
        self.index = index
class TileMap:
    def __init__(self, map_csv, tileset):
        self.map = []
        self.tiles = pygame.sprite.Group()
        self.solid_tiles = pygame.sprite.Group()
        self.width = 0; self.height = 0
        self.load_map(map_csv, tileset)
    def load_map(self, map_csv, tileset):
        self.tiles.empty(); self.solid_tiles.empty(); self.map = []
        with open(map_csv, newline='') as f:
            reader = csv.reader(f)
            for row_idx, row in enumerate(reader):
                self.width = max(self.width, len(row))
                self.map.append(row)
                for col_idx, cell in enumerate(row):
                    if cell == '': continue
                    idx = int(cell)
                    if idx in tileset:
                        img, solid = tileset[idx]
                        x = col_idx * TILE_SIZE; y = row_idx * TILE_SIZE
                        tile = Tile(img, x, y, solid, index=idx)
                        self.tiles.add(tile)
                        if solid: self.solid_tiles.add(tile)
            self.height = len(self.map)
    def draw(self, surface, camera_rect):
        for tile in self.tiles:
            if camera_rect.colliderect(tile.rect):
                surface.blit(tile.image, (tile.rect.x - camera_rect.x, tile.rect.y - camera_rect.y))
