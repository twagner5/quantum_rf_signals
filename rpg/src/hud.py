import pygame, time
from settings import FONT_NAME

def draw_text(surface, text, pos, size=18, color=(255,255,255)):
    font = pygame.font.SysFont(FONT_NAME, size)
    surface.blit(font.render(text, True, color), pos)

def draw_hearts(surface, player, pos=(12,60)):
    heart_w = 24
    hearts = (player.max_health + 1) // 2
    for i in range(hearts):
        hx = pos[0] + i*(heart_w+8)
        v = player.health - i*2
        if v >= 2:
            pygame.draw.circle(surface, (200,30,30), (int(hx+12), int(pos[1]+12)), 10)
        elif v == 1:
            pygame.draw.circle(surface, (200,30,30), (int(hx+10), int(pos[1]+12)), 8)
            pygame.draw.circle(surface, (80,80,80), (int(hx+18), int(pos[1]+12)), 8)
        else:
            pygame.draw.circle(surface, (80,80,80), (int(hx+12), int(pos[1]+12)), 9)

def draw_dialog_box(surface, text_lines, width, height):
    box_w = width - 120; box_h = 160
    x = 60; y = height - box_h - 30
    s = pygame.Surface((box_w, box_h), pygame.SRCALPHA); s.fill((8,8,12,220)); surface.blit(s, (x,y))
    pygame.draw.rect(surface, (220,220,220), (x,y,box_w,box_h), 2)
    font = pygame.font.SysFont(FONT_NAME, 20)
    ty = y + 12
    for line in text_lines:
        surface.blit(font.render(line, True, (230,230,230)), (x+12, ty)); ty += 28
