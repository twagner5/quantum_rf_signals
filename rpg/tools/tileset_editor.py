import pygame, csv, os
from settings import TILE_SIZE

def main(cols=18, rows=12, out='assets/maps/custom_map.csv'):
    pygame.init(); TILE=TILE_SIZE; win = pygame.display.set_mode((cols*TILE, rows*TILE)); clock = pygame.time.Clock(); font = pygame.font.SysFont(None, 18)
    grid = [[0 for _ in range(cols)] for __ in range(rows)]; running = True
    while running:
        for e in pygame.event.get():
            if e.type == pygame.QUIT: running=False
            if e.type == pygame.MOUSEBUTTONDOWN:
                mx,my = e.pos; cx = mx//TILE; cy = my//TILE
                grid[cy][cx] = (grid[cy][cx] + 1) % 4
        win.fill((30,30,40))
        for y in range(rows):
            for x in range(cols):
                r = pygame.Rect(x*TILE,y*TILE,TILE,TILE)
                color = (90,150,90) if grid[y][x]==0 else ((70,130,170) if grid[y][x]==1 else (140,120,100) if grid[y][x]==2 else (170,140,100))
                pygame.draw.rect(win, color, r)
        pygame.display.flip(); clock.tick(30)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out,'w', newline='') as f: csv.writer(f).writerows(grid)
    print('Saved', out)

if __name__=='__main__': main()
