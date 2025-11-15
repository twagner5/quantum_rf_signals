import pygame, sys, os
from settings import WIDTH, HEIGHT, FPS
from game import Game
pygame.init()
screen = pygame.display.set_mode((WIDTH, HEIGHT), pygame.FULLSCREEN | pygame.SCALED)
clock = pygame.time.Clock()

def draw_text(surf, text, size, x, y):
    font = pygame.font.SysFont(None, size); surf.blit(font.render(text, True, (255,255,255)), (x,y))

def main_menu():
    menu_bg = pygame.image.load(os.path.join('..','assets','ui','menu_bg.jpeg')).convert()
    menu_bg = pygame.transform.scale(menu_bg, (WIDTH, HEIGHT))

    while True:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit(); sys.exit()
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_RETURN:
                    return
                if event.key == pygame.K_ESCAPE:
                    pygame.quit(); sys.exit()

        screen.blit(menu_bg, (0,0))
        draw_text(screen, 'Beren and Luthien', 48, WIDTH//2-125, 80)
        draw_text(screen, "Press ENTER to Start", 32, WIDTH//2 - 100, HEIGHT - 80)
        pygame.display.flip()

def pause_menu():
    while True:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit(); sys.exit()
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_p: return 'resume'
                if event.key == pygame.K_ESCAPE: return 'exit_to_menu'
        screen.fill((10,10,10))
        draw_text(screen, 'PAUSED', 64, WIDTH//2-100, 120)
        draw_text(screen, 'P: Resume    ESC: Menu', 24, WIDTH//2-160, 260)
        pygame.display.flip(); clock.tick(FPS)

def death_screen():
    death_bg = pygame.image.load(os.path.join('..','assets','ui','death_bg.jpeg')).convert()
    death_bg = pygame.transform.scale(death_bg, (WIDTH, HEIGHT))

    waiting = True
    while waiting:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit()
                sys.exit()
            if event.type == pygame.KEYDOWN:
                if event.key == pygame.K_r:
                    return 'respawn'
                if event.key == pygame.K_m:
                    return 'menu'

        screen.blit(death_bg, (0,0))
        draw_text(screen, "YOU DIED", 64, WIDTH//2-120, 100)
        draw_text(screen, "R = Respawn   M = Menu", 32, WIDTH//2-180, 240)
        pygame.display.flip()
        clock.tick(FPS)

def main():
    main_menu()
    game = Game(screen)
    while True:
        res = game.loop()

        if res == 'pause':
            choice = pause_menu()
            if choice == 'exit_to_menu':
                main_menu()
                game = Game(screen)
            continue

        if res == 'exit_to_menu':
            main_menu()
            game = Game(screen)
            continue

        if res == 'death':
            outcome = death_screen()
            if outcome == 'respawn':
                game = Game(screen)
                continue
            elif outcome == 'menu':
                main_menu()
                game = Game(screen)
                continue

if __name__ == '__main__':
    main()
