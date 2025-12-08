#include <OLED1306_rutinas.c>
// Configuracion del juego
#define SNAKE_SIZE 4
#define GRID_WIDTH 32
#define GRID_HEIGHT 14
#define MAX_SNAKE_LENGTH 100
#define INITIAL_LENGTH 3
#define GAME_SPEED 1
#define GAME_AREA_OFFSET 8

typedef struct {
    unsigned char x;
    unsigned char y;
} Point;

// Variables globales del juego
Point snakes[MAX_SNAKE_LENGTH];
unsigned char snake_length;
Point food;
char game_over;
unsigned int score;
unsigned int hscore =0;
unsigned char food_seed = 0;

// Variables del joystick
char current_direction = 'U';
char next_direction = 'U';
unsigned int adc_result_x, adc_result_y;

#define JOY_THRESHOLD_HIGH 590
#define JOY_THRESHOLD_LOW  434
#define SNAKE_UP    'U'
#define SNAKE_DOWN  'D'
#define SNAKE_LEFT  'L'
#define SNAKE_RIGHT 'R'



unsigned char readButton() {
    if (Button(&PORTA, 2, 20, 0) == 255) {
        return 1;
    }
    return 0;
}

void Read_Joystick() {
    char requested_direction = current_direction;
    adc_result_x = ADC_Read(0);
    adc_result_y = ADC_Read(1);

    if (adc_result_y < JOY_THRESHOLD_LOW) {
        requested_direction = SNAKE_UP;
    } else if (adc_result_y > JOY_THRESHOLD_HIGH) {
        requested_direction = SNAKE_DOWN;
    } else if (adc_result_x < JOY_THRESHOLD_LOW) {
        requested_direction = SNAKE_LEFT;
    } else if (adc_result_x > JOY_THRESHOLD_HIGH) {
        requested_direction = SNAKE_RIGHT;
    }

    // Prevenir movimientos ilegales
    if (!((current_direction == SNAKE_UP && requested_direction == SNAKE_DOWN) ||
          (current_direction == SNAKE_DOWN && requested_direction == SNAKE_UP) ||
          (current_direction == SNAKE_LEFT && requested_direction == SNAKE_RIGHT) ||
          (current_direction == SNAKE_RIGHT && requested_direction == SNAKE_LEFT))) {
        next_direction = requested_direction;
    }
}

void Update_LED_Direction(char dir) {
    switch(dir) {
        case SNAKE_UP:
            PORTE.RE0 = 0;
            PORTE.RE1 = 1;
            PORTE.RE2 = 1;
            break;
        case SNAKE_DOWN:
            PORTE.RE0 = 1;
            PORTE.RE1 = 0;
            PORTE.RE2 = 1;
            break;
        case SNAKE_LEFT:
            PORTE.RE0 = 1;
            PORTE.RE1 = 1;
            PORTE.RE2 = 0;
            break;
        case SNAKE_RIGHT:
            PORTE.RE0 = 0;
            PORTE.RE1 = 0;
            PORTE.RE2 = 0;
            break;
        default:
            break;
    }
}


// Generar posicion aleatoria para la comida
void Generate_Food() {
    unsigned char valid;
    unsigned char i;

    do {
        valid = 1;
        // Generar posicion usando semilla simple
        food_seed = (food_seed * 73 + 47) % 251;
        food.x = food_seed % GRID_WIDTH;
        food.y = (food_seed / GRID_WIDTH) % GRID_HEIGHT;

        // Verificar que no colisione con la serpiente
        for (i = 0; i < snake_length; i++) {
            if (snakes[i].x == food.x && snakes[i].y == food.y) {
                valid = 0;
                break;
            }
        }
    } while (!valid);
}

// Inicializar el juego
void Init_Game() {
    unsigned char i;

    snake_length = INITIAL_LENGTH;
    score = 0;
    game_over = 0;
    current_direction = SNAKE_RIGHT;
    next_direction = SNAKE_RIGHT;

    // Posicion inicial de la serpiente
    for (i = 0; i < INITIAL_LENGTH; i++) {
        snakes[i].x = GRID_WIDTH / 4 - i;
        snakes[i].y = GRID_HEIGHT / 2;
    }

    Generate_Food();
}

// Verificar colision consigo misma
unsigned char Check_Self_Collision() {
    unsigned char i;
    for (i = 1; i < snake_length; i++) {
        if (snakes[0].x == snakes[i].x && snakes[0].y == snakes[i].y) {
            return 1;
        }
    }
    return 0;
}

// Actualizar posicion de la serpiente
void Update_Snake() {
    unsigned char i;
    Point new_head;

    // Incrementar semilla con cada movimiento para variar posiciones
    food_seed++;

    // Actualizar direccion y LEDs
    current_direction = next_direction;
    Update_LED_Direction(current_direction);

    // Calcular nueva posicion de la cabeza
    new_head = snakes[0];

    switch(current_direction) {
        case SNAKE_UP:
            new_head.y--;
            if (new_head.y >= GRID_HEIGHT) new_head.y = GRID_HEIGHT - 1;
            break;
        case SNAKE_DOWN:
            new_head.y++;
            if (new_head.y >= GRID_HEIGHT) new_head.y = 0;
            break;
        case SNAKE_LEFT:
            new_head.x--;
            if (new_head.x >= GRID_WIDTH) new_head.x = GRID_WIDTH - 1;
            break;
        case SNAKE_RIGHT:
            new_head.x++;
            if (new_head.x >= GRID_WIDTH) new_head.x = 0;
            break;
    }

    // Mover el cuerpo desde la cola hacia la cabeza
    for (i = snake_length - 1; i > 0; i--) {
        snakes[i] = snakes[i - 1];
    }

    snakes[0] = new_head;

    // Verificar si comio
    if (snakes[0].x == food.x && snakes[0].y == food.y) {
        if (snake_length < MAX_SNAKE_LENGTH) {
            snake_length++;
            score += 10;
        }
        Generate_Food();
    }

    // Verificar colisiones
    if (Check_Self_Collision()) {
        game_over = 1;
    }
}

// Dibujar la serpiente
void Draw_Snake() {
    unsigned char i, x, y, px, py;

    for (i = 0; i < snake_length; i++) {
        x = snakes[i].x * SNAKE_SIZE;
        y = snakes[i].y * SNAKE_SIZE + GAME_AREA_OFFSET;

        // Dibujar segmento 4x4 para la cabeza y 2x2 para cuerpo
        if (i == 0) {
            // Cabeza la mas grande
            ssd1306_fill_rect(x, y, SNAKE_SIZE, SNAKE_SIZE);
        } else {
            // Cuerpo
            ssd1306_fill_rect(x + 1, y + 1, SNAKE_SIZE - 2, SNAKE_SIZE - 2);
        }
    }
}

// Dibujar la comida
void Draw_Food() {
    unsigned char x, y;
    x = food.x * SNAKE_SIZE;
    y = food.y * SNAKE_SIZE + GAME_AREA_OFFSET;

    // Dibujar comida centrada
    ssd1306_fill_rect(x + 1, y + 1, SNAKE_SIZE - 2, SNAKE_SIZE - 2);
}

// Pantalla de inicio
void Show_Start_Screen() {
    ssd1306_buffer_clear();
    
    ssd1306_show_splash(snake);
    Delay_ms(1000);
    
    ssd1306_draw_string(20, 10, "SNAKE GAME");
    ssd1306_draw_string(5, 30, "Presiona el boton");
    ssd1306_draw_string(10, 45, "para iniciar!");
    ssd1306_update();

    // Esperar a que se presione el boton
    while (!readButton()) {
        Delay_ms(50);
    }
    
    Delay_ms(200);
}

// Pantalla de Game Over
void Show_Game_Over() {
    ssd1306_buffer_clear();
    ssd1306_draw_string(25, 10, "GAME OVER!");
    ssd1306_draw_string(30, 25, "Score:");
    ssd1306_draw_int(70, 25, score);
    ssd1306_draw_string(10, 40, "Presiona para");
    ssd1306_draw_string(15, 55, "para reiniciar");
    ssd1306_update();
    if(score>hscore)hscore = score;
    Delay_ms(1000);

    // Esperar el boton
    while (!readButton()) {
        Delay_ms(50);
    }

    Delay_ms(200);
}


void main() {
    // Configuracion de puertos
    ANSELB = 0;              // I2C digital
    ANSELA = 0x03;           // A0, A1 analogicos
    TRISA = 0xFF;            // Puerto A entradas
    ANSELE = 0;              // Puerto E digital
    TRISE = 0x00;            // Puerto E salidas (LED)

    // Inicializar i2c y el adc
    I2C1_Init(400000);
    ADC_Init();

    // Inicializar OLED
    ssd1306_init();
    Delay_ms(100);


    while(1) {
        Show_Start_Screen();
        Init_Game();

        // Bucle del juego
        while (!game_over) {
            unsigned int elapsed_time = 0;

            // Leer joystick continuamente para actualizar de inmediato
            while (elapsed_time < GAME_SPEED) {
                Read_Joystick();
                elapsed_time++;
            }

            Update_Snake();

            // Dibujar todo
            ssd1306_buffer_clear();
            Draw_Food();
            Draw_Snake();

            ssd1306_draw_string(0, 0, "SC:");
            ssd1306_draw_int(20, 0, score);
            
            ssd1306_draw_string(70,0, "HS:");
            ssd1306_draw_int(90, 0, hscore);
            
            ssd1306_draw_hline(0,8,128);

            ssd1306_update();
        }

        Show_Game_Over();
    }
}