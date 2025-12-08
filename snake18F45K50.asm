
_ssd1306_write:

;oled1306_rutinas.c,6 :: 		void ssd1306_write(unsigned char is_data, unsigned char value) {
;oled1306_rutinas.c,7 :: 		I2C1_Start();                          // INICIA I2C - 18F45K50 SOLO TIENE UN MSSP I2CX -> I2C1
	CALL        _I2C1_Start+0, 0
;oled1306_rutinas.c,8 :: 		I2C1_Wr((SSD1306_ADDR << 1) | 0);     // DIRECCION OLED + MODO ESCRITURA
	MOVLW       120
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;oled1306_rutinas.c,9 :: 		I2C1_Wr(is_data ? 0x40 : 0x00);       // CONTROL BYTE: 0x00 = CMD, 0x40 = DATA
	MOVF        FARG_ssd1306_write_is_data+0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_ssd1306_write0
	MOVLW       64
	MOVWF       ?FLOC___ssd1306_writeT0+0 
	GOTO        L_ssd1306_write1
L_ssd1306_write0:
	CLRF        ?FLOC___ssd1306_writeT0+0 
L_ssd1306_write1:
	MOVF        ?FLOC___ssd1306_writeT0+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;oled1306_rutinas.c,10 :: 		I2C1_Wr(value);                        // DATO O COMANDO
	MOVF        FARG_ssd1306_write_value+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;oled1306_rutinas.c,11 :: 		I2C1_Stop();                           // FINALIZA
	CALL        _I2C1_Stop+0, 0
;oled1306_rutinas.c,12 :: 		}
L_end_ssd1306_write:
	RETURN      0
; end of _ssd1306_write

_ssd1306_cmd:

;oled1306_rutinas.c,14 :: 		void ssd1306_cmd(unsigned char cmd) {
;oled1306_rutinas.c,15 :: 		ssd1306_write(0, cmd);
	CLRF        FARG_ssd1306_write_is_data+0 
	MOVF        FARG_ssd1306_cmd_cmd+0, 0 
	MOVWF       FARG_ssd1306_write_value+0 
	CALL        _ssd1306_write+0, 0
;oled1306_rutinas.c,16 :: 		}
L_end_ssd1306_cmd:
	RETURN      0
; end of _ssd1306_cmd

_ssd1306_data:

;oled1306_rutinas.c,18 :: 		void ssd1306_data(unsigned char dat) {
;oled1306_rutinas.c,19 :: 		ssd1306_write(1, dat);
	MOVLW       1
	MOVWF       FARG_ssd1306_write_is_data+0 
	MOVF        FARG_ssd1306_data_dat+0, 0 
	MOVWF       FARG_ssd1306_write_value+0 
	CALL        _ssd1306_write+0, 0
;oled1306_rutinas.c,20 :: 		}
L_end_ssd1306_data:
	RETURN      0
; end of _ssd1306_data

_ssd1306_init:

;oled1306_rutinas.c,23 :: 		void ssd1306_init() {
;oled1306_rutinas.c,24 :: 		Delay_ms(100);
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       134
	MOVWF       R12, 0
	MOVLW       153
	MOVWF       R13, 0
L_ssd1306_init2:
	DECFSZ      R13, 1, 1
	BRA         L_ssd1306_init2
	DECFSZ      R12, 1, 1
	BRA         L_ssd1306_init2
	DECFSZ      R11, 1, 1
	BRA         L_ssd1306_init2
;oled1306_rutinas.c,25 :: 		ssd1306_cmd(0xAE); // OLED OFF
	MOVLW       174
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,26 :: 		ssd1306_cmd(0xD5); ssd1306_cmd(0x80);
	MOVLW       213
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       128
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,27 :: 		ssd1306_cmd(0xA8); ssd1306_cmd(0x3F);
	MOVLW       168
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       63
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,28 :: 		ssd1306_cmd(0xD3); ssd1306_cmd(0x00);
	MOVLW       211
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	CLRF        FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,29 :: 		ssd1306_cmd(0x40);
	MOVLW       64
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,30 :: 		ssd1306_cmd(0x8D); ssd1306_cmd(0x14);
	MOVLW       141
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       20
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,31 :: 		ssd1306_cmd(0x20); ssd1306_cmd(0x00);
	MOVLW       32
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	CLRF        FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,32 :: 		ssd1306_cmd(0xA1);
	MOVLW       161
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,33 :: 		ssd1306_cmd(0xC8);
	MOVLW       200
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,34 :: 		ssd1306_cmd(0xDA); ssd1306_cmd(0x12);
	MOVLW       218
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       18
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,35 :: 		ssd1306_cmd(0x81); ssd1306_cmd(0x7F);
	MOVLW       129
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       127
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,36 :: 		ssd1306_cmd(0xD9); ssd1306_cmd(0xF1);
	MOVLW       217
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       241
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,37 :: 		ssd1306_cmd(0xDB); ssd1306_cmd(0x40);
	MOVLW       219
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
	MOVLW       64
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,38 :: 		ssd1306_cmd(0xA4);
	MOVLW       164
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,39 :: 		ssd1306_cmd(0xA6);
	MOVLW       166
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,40 :: 		ssd1306_cmd(0xAF); // OLED ON
	MOVLW       175
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,41 :: 		}
L_end_ssd1306_init:
	RETURN      0
; end of _ssd1306_init

_ssd1306_set_cursor:

;oled1306_rutinas.c,212 :: 		void ssd1306_set_cursor(unsigned char page, unsigned char col) {
;oled1306_rutinas.c,213 :: 		ssd1306_cmd(0xB0 + (page & 0x07));
	MOVLW       7
	ANDWF       FARG_ssd1306_set_cursor_page+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	ADDLW       176
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,214 :: 		ssd1306_cmd(0x00 + (col & 0x0F));      // COLUMNA BAJA
	MOVLW       15
	ANDWF       FARG_ssd1306_set_cursor_col+0, 0 
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,215 :: 		ssd1306_cmd(0x10 + ((col >> 4) & 0x0F)); // COLUMNA ALTA
	MOVF        FARG_ssd1306_set_cursor_col+0, 0 
	MOVWF       R0 
	RRCF        R0, 1 
	BCF         R0, 7 
	RRCF        R0, 1 
	BCF         R0, 7 
	RRCF        R0, 1 
	BCF         R0, 7 
	RRCF        R0, 1 
	BCF         R0, 7 
	MOVLW       15
	ANDWF       R0, 1 
	MOVF        R0, 0 
	ADDLW       16
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,216 :: 		}
L_end_ssd1306_set_cursor:
	RETURN      0
; end of _ssd1306_set_cursor

_ssd1306_clear:

;oled1306_rutinas.c,218 :: 		void ssd1306_clear(){
;oled1306_rutinas.c,220 :: 		for (p = 0; p < 8; p++) {
	CLRF        ssd1306_clear_p_L0+0 
L_ssd1306_clear3:
	MOVLW       8
	SUBWF       ssd1306_clear_p_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_clear4
;oled1306_rutinas.c,221 :: 		ssd1306_cmd(0xB0 + p);
	MOVF        ssd1306_clear_p_L0+0, 0 
	ADDLW       176
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,222 :: 		ssd1306_cmd(0x00);
	CLRF        FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,223 :: 		ssd1306_cmd(0x10);
	MOVLW       16
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,224 :: 		for (c = 0; c < 128; c++) {
	CLRF        ssd1306_clear_c_L0+0 
L_ssd1306_clear6:
	MOVLW       128
	SUBWF       ssd1306_clear_c_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_clear7
;oled1306_rutinas.c,225 :: 		ssd1306_data(0x00);
	CLRF        FARG_ssd1306_data_dat+0 
	CALL        _ssd1306_data+0, 0
;oled1306_rutinas.c,224 :: 		for (c = 0; c < 128; c++) {
	INCF        ssd1306_clear_c_L0+0, 1 
;oled1306_rutinas.c,226 :: 		}
	GOTO        L_ssd1306_clear6
L_ssd1306_clear7:
;oled1306_rutinas.c,220 :: 		for (p = 0; p < 8; p++) {
	INCF        ssd1306_clear_p_L0+0, 1 
;oled1306_rutinas.c,227 :: 		}
	GOTO        L_ssd1306_clear3
L_ssd1306_clear4:
;oled1306_rutinas.c,228 :: 		}
L_end_ssd1306_clear:
	RETURN      0
; end of _ssd1306_clear

_ssd1306_buffer_clear:

;oled1306_rutinas.c,231 :: 		void ssd1306_buffer_clear() {
;oled1306_rutinas.c,233 :: 		for (i = 0; i < 128*8; i++) {
	CLRF        R1 
	CLRF        R2 
L_ssd1306_buffer_clear9:
	MOVLW       4
	SUBWF       R2, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_buffer_clear183
	MOVLW       0
	SUBWF       R1, 0 
L__ssd1306_buffer_clear183:
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_buffer_clear10
;oled1306_rutinas.c,234 :: 		frame_buffer[i] = 0x00;
	MOVLW       _frame_buffer+0
	ADDWF       R1, 0 
	MOVWF       FSR1 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R2, 0 
	MOVWF       FSR1H 
	CLRF        POSTINC1+0 
;oled1306_rutinas.c,233 :: 		for (i = 0; i < 128*8; i++) {
	INFSNZ      R1, 1 
	INCF        R2, 1 
;oled1306_rutinas.c,235 :: 		}
	GOTO        L_ssd1306_buffer_clear9
L_ssd1306_buffer_clear10:
;oled1306_rutinas.c,236 :: 		}
L_end_ssd1306_buffer_clear:
	RETURN      0
; end of _ssd1306_buffer_clear

_ssd1306_draw_pixel:

;oled1306_rutinas.c,239 :: 		void ssd1306_draw_pixel(unsigned char x, unsigned char y, unsigned char color) {
;oled1306_rutinas.c,242 :: 		if (x >= 128 || y >= 64) return; // FUERA DE RANGO IMPRIMIBLE
	MOVLW       128
	SUBWF       FARG_ssd1306_draw_pixel_x+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L__ssd1306_draw_pixel164
	MOVLW       64
	SUBWF       FARG_ssd1306_draw_pixel_y+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L__ssd1306_draw_pixel164
	GOTO        L_ssd1306_draw_pixel14
L__ssd1306_draw_pixel164:
	GOTO        L_end_ssd1306_draw_pixel
L_ssd1306_draw_pixel14:
;oled1306_rutinas.c,244 :: 		page = y / 8;      // PAGINA (0-7)
	MOVLW       3
	MOVWF       R0 
	MOVF        FARG_ssd1306_draw_pixel_y+0, 0 
	MOVWF       R5 
	MOVLW       0
	MOVWF       R6 
	MOVF        R0, 0 
L__ssd1306_draw_pixel185:
	BZ          L__ssd1306_draw_pixel186
	RRCF        R5, 1 
	BCF         R5, 7 
	ADDLW       255
	GOTO        L__ssd1306_draw_pixel185
L__ssd1306_draw_pixel186:
;oled1306_rutinas.c,245 :: 		shift = y % 8;     // BIT DENTRO DEL BYTE (0-7)
	MOVLW       7
	ANDWF       FARG_ssd1306_draw_pixel_y+0, 0 
	MOVWF       R4 
;oled1306_rutinas.c,246 :: 		index = page * 128 + x;
	MOVLW       7
	MOVWF       R0 
	MOVLW       0
	MOVWF       R6 
	MOVF        R0, 0 
L__ssd1306_draw_pixel187:
	BZ          L__ssd1306_draw_pixel188
	RLCF        R5, 1 
	BCF         R5, 0 
	RLCF        R6, 1 
	ADDLW       255
	GOTO        L__ssd1306_draw_pixel187
L__ssd1306_draw_pixel188:
	MOVF        FARG_ssd1306_draw_pixel_x+0, 0 
	ADDWF       R5, 1 
	MOVLW       0
	ADDWFC      R6, 1 
;oled1306_rutinas.c,248 :: 		if (color) {
	MOVF        FARG_ssd1306_draw_pixel_color+0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_ssd1306_draw_pixel15
;oled1306_rutinas.c,249 :: 		frame_buffer[index] |= (1 << shift);
	MOVLW       _frame_buffer+0
	ADDWF       R5, 0 
	MOVWF       R2 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R6, 0 
	MOVWF       R3 
	MOVF        R4, 0 
	MOVWF       R1 
	MOVLW       1
	MOVWF       R0 
	MOVF        R1, 0 
L__ssd1306_draw_pixel189:
	BZ          L__ssd1306_draw_pixel190
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__ssd1306_draw_pixel189
L__ssd1306_draw_pixel190:
	MOVFF       R2, FSR0
	MOVFF       R3, FSR0H
	MOVF        POSTINC0+0, 0 
	IORWF       R0, 1 
	MOVFF       R2, FSR1
	MOVFF       R3, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;oled1306_rutinas.c,250 :: 		} else {
	GOTO        L_ssd1306_draw_pixel16
L_ssd1306_draw_pixel15:
;oled1306_rutinas.c,251 :: 		frame_buffer[index] &= ~(1 << shift);
	MOVLW       _frame_buffer+0
	ADDWF       R5, 0 
	MOVWF       R2 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R6, 0 
	MOVWF       R3 
	MOVF        R4, 0 
	MOVWF       R1 
	MOVLW       1
	MOVWF       R0 
	MOVF        R1, 0 
L__ssd1306_draw_pixel191:
	BZ          L__ssd1306_draw_pixel192
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__ssd1306_draw_pixel191
L__ssd1306_draw_pixel192:
	COMF        R0, 1 
	MOVFF       R2, FSR0
	MOVFF       R3, FSR0H
	MOVF        POSTINC0+0, 0 
	ANDWF       R0, 1 
	MOVFF       R2, FSR1
	MOVFF       R3, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;oled1306_rutinas.c,252 :: 		}
L_ssd1306_draw_pixel16:
;oled1306_rutinas.c,253 :: 		}
L_end_ssd1306_draw_pixel:
	RETURN      0
; end of _ssd1306_draw_pixel

_ssd1306_draw_hline:

;oled1306_rutinas.c,257 :: 		void ssd1306_draw_hline(unsigned char x, unsigned char y, unsigned char w) {
;oled1306_rutinas.c,259 :: 		for (i = 0; i < w; i++)
	CLRF        ssd1306_draw_hline_i_L0+0 
L_ssd1306_draw_hline17:
	MOVF        FARG_ssd1306_draw_hline_w+0, 0 
	SUBWF       ssd1306_draw_hline_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_hline18
;oled1306_rutinas.c,260 :: 		ssd1306_draw_pixel(x + i, y, 1);
	MOVF        ssd1306_draw_hline_i_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_hline_x+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        FARG_ssd1306_draw_hline_y+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,259 :: 		for (i = 0; i < w; i++)
	INCF        ssd1306_draw_hline_i_L0+0, 1 
;oled1306_rutinas.c,260 :: 		ssd1306_draw_pixel(x + i, y, 1);
	GOTO        L_ssd1306_draw_hline17
L_ssd1306_draw_hline18:
;oled1306_rutinas.c,261 :: 		}
L_end_ssd1306_draw_hline:
	RETURN      0
; end of _ssd1306_draw_hline

_ssd1306_draw_vline:

;oled1306_rutinas.c,264 :: 		void ssd1306_draw_vline(unsigned char x, unsigned char y, unsigned char h) {
;oled1306_rutinas.c,266 :: 		for (i = 0; i < h; i++)
	CLRF        ssd1306_draw_vline_i_L0+0 
L_ssd1306_draw_vline20:
	MOVF        FARG_ssd1306_draw_vline_h+0, 0 
	SUBWF       ssd1306_draw_vline_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_vline21
;oled1306_rutinas.c,267 :: 		ssd1306_draw_pixel(x, y + i, 1);
	MOVF        FARG_ssd1306_draw_vline_x+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_vline_i_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_vline_y+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,266 :: 		for (i = 0; i < h; i++)
	INCF        ssd1306_draw_vline_i_L0+0, 1 
;oled1306_rutinas.c,267 :: 		ssd1306_draw_pixel(x, y + i, 1);
	GOTO        L_ssd1306_draw_vline20
L_ssd1306_draw_vline21:
;oled1306_rutinas.c,268 :: 		}
L_end_ssd1306_draw_vline:
	RETURN      0
; end of _ssd1306_draw_vline

_ssd1306_draw_rect:

;oled1306_rutinas.c,271 :: 		void ssd1306_draw_rect(unsigned char x, unsigned char y, unsigned char w, unsigned char h) {
;oled1306_rutinas.c,272 :: 		ssd1306_draw_hline(x, y, w);           // ARRIBA
	MOVF        FARG_ssd1306_draw_rect_x+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_x+0 
	MOVF        FARG_ssd1306_draw_rect_y+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_y+0 
	MOVF        FARG_ssd1306_draw_rect_w+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_w+0 
	CALL        _ssd1306_draw_hline+0, 0
;oled1306_rutinas.c,273 :: 		ssd1306_draw_hline(x, y + h - 1, w);   // ABAJO
	MOVF        FARG_ssd1306_draw_rect_x+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_x+0 
	MOVF        FARG_ssd1306_draw_rect_h+0, 0 
	ADDWF       FARG_ssd1306_draw_rect_y+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_y+0 
	DECF        FARG_ssd1306_draw_hline_y+0, 1 
	MOVF        FARG_ssd1306_draw_rect_w+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_w+0 
	CALL        _ssd1306_draw_hline+0, 0
;oled1306_rutinas.c,274 :: 		ssd1306_draw_vline(x, y, h);           // IZQUIERDA
	MOVF        FARG_ssd1306_draw_rect_x+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	MOVF        FARG_ssd1306_draw_rect_y+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        FARG_ssd1306_draw_rect_h+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,275 :: 		ssd1306_draw_vline(x + w - 1, y, h);   // DERECHA
	MOVF        FARG_ssd1306_draw_rect_w+0, 0 
	ADDWF       FARG_ssd1306_draw_rect_x+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	DECF        FARG_ssd1306_draw_vline_x+0, 1 
	MOVF        FARG_ssd1306_draw_rect_y+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        FARG_ssd1306_draw_rect_h+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,276 :: 		}
L_end_ssd1306_draw_rect:
	RETURN      0
; end of _ssd1306_draw_rect

_ssd1306_fill_rect:

;oled1306_rutinas.c,279 :: 		void ssd1306_fill_rect(unsigned char x, unsigned char y, unsigned char w, unsigned char h) {
;oled1306_rutinas.c,281 :: 		for (i = 0; i < h; i++) {
	CLRF        ssd1306_fill_rect_i_L0+0 
L_ssd1306_fill_rect23:
	MOVF        FARG_ssd1306_fill_rect_h+0, 0 
	SUBWF       ssd1306_fill_rect_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_fill_rect24
;oled1306_rutinas.c,282 :: 		ssd1306_draw_hline(x, y + i, w);
	MOVF        FARG_ssd1306_fill_rect_x+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_x+0 
	MOVF        ssd1306_fill_rect_i_L0+0, 0 
	ADDWF       FARG_ssd1306_fill_rect_y+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_y+0 
	MOVF        FARG_ssd1306_fill_rect_w+0, 0 
	MOVWF       FARG_ssd1306_draw_hline_w+0 
	CALL        _ssd1306_draw_hline+0, 0
;oled1306_rutinas.c,281 :: 		for (i = 0; i < h; i++) {
	INCF        ssd1306_fill_rect_i_L0+0, 1 
;oled1306_rutinas.c,283 :: 		}
	GOTO        L_ssd1306_fill_rect23
L_ssd1306_fill_rect24:
;oled1306_rutinas.c,284 :: 		}
L_end_ssd1306_fill_rect:
	RETURN      0
; end of _ssd1306_fill_rect

_ssd1306_draw_circle:

;oled1306_rutinas.c,286 :: 		void ssd1306_draw_circle(unsigned char x0, unsigned char y0, unsigned char r) {
;oled1306_rutinas.c,290 :: 		x = 0;
	CLRF        ssd1306_draw_circle_x_L0+0 
;oled1306_rutinas.c,291 :: 		y = r;
	MOVF        FARG_ssd1306_draw_circle_r+0, 0 
	MOVWF       ssd1306_draw_circle_y_L0+0 
;oled1306_rutinas.c,292 :: 		d = 1 - r;
	MOVF        FARG_ssd1306_draw_circle_r+0, 0 
	SUBLW       1
	MOVWF       ssd1306_draw_circle_d_L0+0 
	CLRF        ssd1306_draw_circle_d_L0+1 
	MOVLW       0
	SUBWFB      ssd1306_draw_circle_d_L0+1, 1 
;oled1306_rutinas.c,294 :: 		while (x <= y) {
L_ssd1306_draw_circle26:
	MOVLW       128
	XORWF       ssd1306_draw_circle_y_L0+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORWF       ssd1306_draw_circle_x_L0+0, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_ssd1306_draw_circle27
;oled1306_rutinas.c,296 :: 		ssd1306_draw_pixel(x0 + x, y0 + y, 1);
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,297 :: 		ssd1306_draw_pixel(x0 + y, y0 + x, 1);
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,298 :: 		ssd1306_draw_pixel(x0 - x, y0 + y, 1);
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,299 :: 		ssd1306_draw_pixel(x0 - y, y0 + x, 1);
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,300 :: 		ssd1306_draw_pixel(x0 + x, y0 - y, 1);
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,301 :: 		ssd1306_draw_pixel(x0 + y, y0 - x, 1);
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,302 :: 		ssd1306_draw_pixel(x0 - x, y0 - y, 1);
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,303 :: 		ssd1306_draw_pixel(x0 - y, y0 - x, 1);
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_x+0 
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_draw_circle_y0+0, 0 
	MOVWF       FARG_ssd1306_draw_pixel_y+0 
	MOVLW       1
	MOVWF       FARG_ssd1306_draw_pixel_color+0 
	CALL        _ssd1306_draw_pixel+0, 0
;oled1306_rutinas.c,305 :: 		if (d < 0) {
	MOVLW       128
	XORWF       ssd1306_draw_circle_d_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_draw_circle198
	MOVLW       0
	SUBWF       ssd1306_draw_circle_d_L0+0, 0 
L__ssd1306_draw_circle198:
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_circle28
;oled1306_rutinas.c,306 :: 		d = d + 2 * x + 3;
	MOVF        ssd1306_draw_circle_x_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	BTFSC       ssd1306_draw_circle_x_L0+0, 7 
	MOVLW       255
	MOVWF       R1 
	RLCF        R0, 1 
	RLCF        R1, 1 
	BCF         R0, 0 
	MOVF        R0, 0 
	ADDWF       ssd1306_draw_circle_d_L0+0, 1 
	MOVF        R1, 0 
	ADDWFC      ssd1306_draw_circle_d_L0+1, 1 
	MOVLW       3
	ADDWF       ssd1306_draw_circle_d_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_draw_circle_d_L0+1, 1 
;oled1306_rutinas.c,307 :: 		} else {
	GOTO        L_ssd1306_draw_circle29
L_ssd1306_draw_circle28:
;oled1306_rutinas.c,308 :: 		d = d + 2 * (x - y) + 5;
	MOVF        ssd1306_draw_circle_y_L0+0, 0 
	SUBWF       ssd1306_draw_circle_x_L0+0, 0 
	MOVWF       R3 
	MOVLW       0
	BTFSC       ssd1306_draw_circle_x_L0+0, 7 
	MOVLW       255
	MOVWF       R4 
	MOVLW       0
	BTFSC       ssd1306_draw_circle_y_L0+0, 7 
	MOVLW       255
	SUBWFB      R4, 1 
	MOVF        R3, 0 
	MOVWF       R0 
	MOVF        R4, 0 
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVF        R0, 0 
	ADDWF       ssd1306_draw_circle_d_L0+0, 1 
	MOVF        R1, 0 
	ADDWFC      ssd1306_draw_circle_d_L0+1, 1 
	MOVLW       5
	ADDWF       ssd1306_draw_circle_d_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_draw_circle_d_L0+1, 1 
;oled1306_rutinas.c,309 :: 		y--;
	DECF        ssd1306_draw_circle_y_L0+0, 1 
;oled1306_rutinas.c,310 :: 		}
L_ssd1306_draw_circle29:
;oled1306_rutinas.c,311 :: 		x++;
	INCF        ssd1306_draw_circle_x_L0+0, 1 
;oled1306_rutinas.c,312 :: 		}
	GOTO        L_ssd1306_draw_circle26
L_ssd1306_draw_circle27:
;oled1306_rutinas.c,313 :: 		}
L_end_ssd1306_draw_circle:
	RETURN      0
; end of _ssd1306_draw_circle

_ssd1306_fill_circle:

;oled1306_rutinas.c,314 :: 		void ssd1306_fill_circle(unsigned char x0, unsigned char y0, unsigned char r) {
;oled1306_rutinas.c,319 :: 		x = 0;
	CLRF        ssd1306_fill_circle_x_L0+0 
;oled1306_rutinas.c,320 :: 		y = r;
	MOVF        FARG_ssd1306_fill_circle_r+0, 0 
	MOVWF       ssd1306_fill_circle_y_L0+0 
;oled1306_rutinas.c,321 :: 		d = 1 - r;
	MOVF        FARG_ssd1306_fill_circle_r+0, 0 
	SUBLW       1
	MOVWF       ssd1306_fill_circle_d_L0+0 
	CLRF        ssd1306_fill_circle_d_L0+1 
	MOVLW       0
	SUBWFB      ssd1306_fill_circle_d_L0+1, 1 
;oled1306_rutinas.c,323 :: 		while (x <= y) {
L_ssd1306_fill_circle30:
	MOVLW       128
	XORWF       ssd1306_fill_circle_y_L0+0, 0 
	MOVWF       R0 
	MOVLW       128
	XORWF       ssd1306_fill_circle_x_L0+0, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle31
;oled1306_rutinas.c,325 :: 		y_start = y0 - y;
	MOVF        ssd1306_fill_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_fill_circle_y0+0, 0 
	MOVWF       R1 
	MOVF        R1, 0 
	MOVWF       ssd1306_fill_circle_y_start_L0+0 
;oled1306_rutinas.c,326 :: 		y_end = y0 + y;
	MOVF        ssd1306_fill_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_fill_circle_y0+0, 0 
	MOVWF       ssd1306_fill_circle_y_end_L0+0 
;oled1306_rutinas.c,327 :: 		if (y_start < 0) y_start = 0;
	MOVLW       0
	SUBWF       R1, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle32
	CLRF        ssd1306_fill_circle_y_start_L0+0 
L_ssd1306_fill_circle32:
;oled1306_rutinas.c,328 :: 		if (y_end >= 64) y_end = 63;
	MOVLW       64
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle33
	MOVLW       63
	MOVWF       ssd1306_fill_circle_y_end_L0+0 
L_ssd1306_fill_circle33:
;oled1306_rutinas.c,329 :: 		ssd1306_draw_vline(x0 + x, y_start, y_end - y_start + 1);
	MOVF        ssd1306_fill_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_fill_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	INCF        FARG_ssd1306_draw_vline_h+0, 1 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,330 :: 		ssd1306_draw_vline(x0 - x, y_start, y_end - y_start + 1);
	MOVF        ssd1306_fill_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_fill_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	INCF        FARG_ssd1306_draw_vline_h+0, 1 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,332 :: 		y_start = y0 - x;
	MOVF        ssd1306_fill_circle_x_L0+0, 0 
	SUBWF       FARG_ssd1306_fill_circle_y0+0, 0 
	MOVWF       R1 
	MOVF        R1, 0 
	MOVWF       ssd1306_fill_circle_y_start_L0+0 
;oled1306_rutinas.c,333 :: 		y_end = y0 + x;
	MOVF        ssd1306_fill_circle_x_L0+0, 0 
	ADDWF       FARG_ssd1306_fill_circle_y0+0, 0 
	MOVWF       ssd1306_fill_circle_y_end_L0+0 
;oled1306_rutinas.c,334 :: 		if (y_start < 0) y_start = 0;
	MOVLW       0
	SUBWF       R1, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle34
	CLRF        ssd1306_fill_circle_y_start_L0+0 
L_ssd1306_fill_circle34:
;oled1306_rutinas.c,335 :: 		if (y_end >= 64) y_end = 63;
	MOVLW       64
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle35
	MOVLW       63
	MOVWF       ssd1306_fill_circle_y_end_L0+0 
L_ssd1306_fill_circle35:
;oled1306_rutinas.c,336 :: 		ssd1306_draw_vline(x0 + y, y_start, y_end - y_start + 1);
	MOVF        ssd1306_fill_circle_y_L0+0, 0 
	ADDWF       FARG_ssd1306_fill_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	INCF        FARG_ssd1306_draw_vline_h+0, 1 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,337 :: 		ssd1306_draw_vline(x0 - y, y_start, y_end - y_start + 1);
	MOVF        ssd1306_fill_circle_y_L0+0, 0 
	SUBWF       FARG_ssd1306_fill_circle_x0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_x+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_y+0 
	MOVF        ssd1306_fill_circle_y_start_L0+0, 0 
	SUBWF       ssd1306_fill_circle_y_end_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_vline_h+0 
	INCF        FARG_ssd1306_draw_vline_h+0, 1 
	CALL        _ssd1306_draw_vline+0, 0
;oled1306_rutinas.c,339 :: 		if (d < 0) {
	MOVLW       128
	XORWF       ssd1306_fill_circle_d_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_fill_circle200
	MOVLW       0
	SUBWF       ssd1306_fill_circle_d_L0+0, 0 
L__ssd1306_fill_circle200:
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_fill_circle36
;oled1306_rutinas.c,340 :: 		d = d + 2 * x + 3;
	MOVF        ssd1306_fill_circle_x_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	BTFSC       ssd1306_fill_circle_x_L0+0, 7 
	MOVLW       255
	MOVWF       R1 
	RLCF        R0, 1 
	RLCF        R1, 1 
	BCF         R0, 0 
	MOVF        R0, 0 
	ADDWF       ssd1306_fill_circle_d_L0+0, 1 
	MOVF        R1, 0 
	ADDWFC      ssd1306_fill_circle_d_L0+1, 1 
	MOVLW       3
	ADDWF       ssd1306_fill_circle_d_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_fill_circle_d_L0+1, 1 
;oled1306_rutinas.c,341 :: 		} else {
	GOTO        L_ssd1306_fill_circle37
L_ssd1306_fill_circle36:
;oled1306_rutinas.c,342 :: 		d = d + 2 * (x - y) + 5;
	MOVF        ssd1306_fill_circle_y_L0+0, 0 
	SUBWF       ssd1306_fill_circle_x_L0+0, 0 
	MOVWF       R3 
	MOVLW       0
	BTFSC       ssd1306_fill_circle_x_L0+0, 7 
	MOVLW       255
	MOVWF       R4 
	MOVLW       0
	BTFSC       ssd1306_fill_circle_y_L0+0, 7 
	MOVLW       255
	SUBWFB      R4, 1 
	MOVF        R3, 0 
	MOVWF       R0 
	MOVF        R4, 0 
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVF        R0, 0 
	ADDWF       ssd1306_fill_circle_d_L0+0, 1 
	MOVF        R1, 0 
	ADDWFC      ssd1306_fill_circle_d_L0+1, 1 
	MOVLW       5
	ADDWF       ssd1306_fill_circle_d_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_fill_circle_d_L0+1, 1 
;oled1306_rutinas.c,343 :: 		y--;
	DECF        ssd1306_fill_circle_y_L0+0, 1 
;oled1306_rutinas.c,344 :: 		}
L_ssd1306_fill_circle37:
;oled1306_rutinas.c,345 :: 		x++;
	INCF        ssd1306_fill_circle_x_L0+0, 1 
;oled1306_rutinas.c,346 :: 		}
	GOTO        L_ssd1306_fill_circle30
L_ssd1306_fill_circle31:
;oled1306_rutinas.c,347 :: 		}
L_end_ssd1306_fill_circle:
	RETURN      0
; end of _ssd1306_fill_circle

_ssd1306_update:

;oled1306_rutinas.c,356 :: 		void ssd1306_update() {
;oled1306_rutinas.c,358 :: 		for (page = 0; page < 8; page++) {
	CLRF        ssd1306_update_page_L0+0 
L_ssd1306_update38:
	MOVLW       8
	SUBWF       ssd1306_update_page_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_update39
;oled1306_rutinas.c,359 :: 		ssd1306_cmd(0xB0 + page);   // SE SELECCIONA PAGINA
	MOVF        ssd1306_update_page_L0+0, 0 
	ADDLW       176
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,360 :: 		ssd1306_cmd(0x00);          // COLUMNA BAJA
	CLRF        FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,361 :: 		ssd1306_cmd(0x10);          // COLUMNA ALTA
	MOVLW       16
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,362 :: 		for (col = 0; col < 128; col++) {
	CLRF        ssd1306_update_col_L0+0 
L_ssd1306_update41:
	MOVLW       128
	SUBWF       ssd1306_update_col_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_update42
;oled1306_rutinas.c,363 :: 		ssd1306_data(frame_buffer[page * 128 + col]);
	MOVLW       7
	MOVWF       R2 
	MOVF        ssd1306_update_page_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__ssd1306_update202:
	BZ          L__ssd1306_update203
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__ssd1306_update202
L__ssd1306_update203:
	MOVF        ssd1306_update_col_L0+0, 0 
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       _frame_buffer+0
	ADDWF       R0, 0 
	MOVWF       FSR0 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       FARG_ssd1306_data_dat+0 
	CALL        _ssd1306_data+0, 0
;oled1306_rutinas.c,362 :: 		for (col = 0; col < 128; col++) {
	INCF        ssd1306_update_col_L0+0, 1 
;oled1306_rutinas.c,364 :: 		}
	GOTO        L_ssd1306_update41
L_ssd1306_update42:
;oled1306_rutinas.c,358 :: 		for (page = 0; page < 8; page++) {
	INCF        ssd1306_update_page_L0+0, 1 
;oled1306_rutinas.c,365 :: 		}
	GOTO        L_ssd1306_update38
L_ssd1306_update39:
;oled1306_rutinas.c,366 :: 		}
L_end_ssd1306_update:
	RETURN      0
; end of _ssd1306_update

_ssd1306_draw_char:

;oled1306_rutinas.c,369 :: 		void ssd1306_draw_char(unsigned char x, unsigned char y, char c) {
;oled1306_rutinas.c,382 :: 		if (c < 32 || c > 126) return;
	MOVLW       32
	SUBWF       FARG_ssd1306_draw_char_c+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L__ssd1306_draw_char167
	MOVF        FARG_ssd1306_draw_char_c+0, 0 
	SUBLW       126
	BTFSS       STATUS+0, 0 
	GOTO        L__ssd1306_draw_char167
	GOTO        L_ssd1306_draw_char46
L__ssd1306_draw_char167:
	GOTO        L_end_ssd1306_draw_char
L_ssd1306_draw_char46:
;oled1306_rutinas.c,383 :: 		if (x > 128 - 6 || y >= 64) return;
	MOVLW       128
	XORLW       0
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_draw_char205
	MOVF        FARG_ssd1306_draw_char_x+0, 0 
	SUBLW       122
L__ssd1306_draw_char205:
	BTFSS       STATUS+0, 0 
	GOTO        L__ssd1306_draw_char166
	MOVLW       64
	SUBWF       FARG_ssd1306_draw_char_y+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L__ssd1306_draw_char166
	GOTO        L_ssd1306_draw_char49
L__ssd1306_draw_char166:
	GOTO        L_end_ssd1306_draw_char
L_ssd1306_draw_char49:
;oled1306_rutinas.c,386 :: 		page_top = y / 8;
	MOVF        FARG_ssd1306_draw_char_y+0, 0 
	MOVWF       ssd1306_draw_char_page_top_L0+0 
	RRCF        ssd1306_draw_char_page_top_L0+0, 1 
	BCF         ssd1306_draw_char_page_top_L0+0, 7 
	RRCF        ssd1306_draw_char_page_top_L0+0, 1 
	BCF         ssd1306_draw_char_page_top_L0+0, 7 
	RRCF        ssd1306_draw_char_page_top_L0+0, 1 
	BCF         ssd1306_draw_char_page_top_L0+0, 7 
;oled1306_rutinas.c,387 :: 		page_bottom = (y + 7) / 8; // UN CARACTER DE 8 FILAS PUEDE CRUZAR DOS PAGINAS
	MOVLW       7
	ADDWF       FARG_ssd1306_draw_char_y+0, 0 
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       8
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       ssd1306_draw_char_page_bottom_L0+0 
;oled1306_rutinas.c,390 :: 		font_index = (c - 32) * 5;
	MOVLW       32
	SUBWF       FARG_ssd1306_draw_char_c+0, 0 
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	SUBWFB      R1, 1 
	MOVLW       5
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Mul_16X16_U+0, 0
	MOVF        R0, 0 
	MOVWF       ssd1306_draw_char_font_index_L0+0 
	MOVF        R1, 0 
	MOVWF       ssd1306_draw_char_font_index_L0+1 
;oled1306_rutinas.c,393 :: 		shift = y % 8;
	MOVLW       7
	ANDWF       FARG_ssd1306_draw_char_y+0, 0 
	MOVWF       ssd1306_draw_char_shift_L0+0 
;oled1306_rutinas.c,396 :: 		for (col = 0; col < 5; col++) {
	CLRF        ssd1306_draw_char_col_L0+0 
L_ssd1306_draw_char50:
	MOVLW       5
	SUBWF       ssd1306_draw_char_col_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_char51
;oled1306_rutinas.c,397 :: 		glyph_byte = Font[font_index + col];
	MOVF        ssd1306_draw_char_col_L0+0, 0 
	ADDWF       ssd1306_draw_char_font_index_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	ADDWFC      ssd1306_draw_char_font_index_L0+1, 0 
	MOVWF       R1 
	MOVLW       _Font+0
	ADDWF       R0, 0 
	MOVWF       TBLPTRL 
	MOVLW       hi_addr(_Font+0)
	ADDWFC      R1, 0 
	MOVWF       TBLPTRH 
	MOVLW       higher_addr(_Font+0)
	MOVWF       TBLPTRU 
	MOVLW       0
	ADDWFC      TBLPTRU, 1 
	TBLRD*+
	MOVFF       TABLAT+0, ssd1306_draw_char_glyph_byte_L0+0
;oled1306_rutinas.c,399 :: 		index_top = page_top * 128 + x + col;
	MOVLW       7
	MOVWF       R0 
	MOVF        ssd1306_draw_char_page_top_L0+0, 0 
	MOVWF       ssd1306_draw_char_index_top_L0+0 
	MOVLW       0
	MOVWF       ssd1306_draw_char_index_top_L0+1 
	MOVF        R0, 0 
L__ssd1306_draw_char206:
	BZ          L__ssd1306_draw_char207
	RLCF        ssd1306_draw_char_index_top_L0+0, 1 
	BCF         ssd1306_draw_char_index_top_L0+0, 0 
	RLCF        ssd1306_draw_char_index_top_L0+1, 1 
	ADDLW       255
	GOTO        L__ssd1306_draw_char206
L__ssd1306_draw_char207:
	MOVF        FARG_ssd1306_draw_char_x+0, 0 
	ADDWF       ssd1306_draw_char_index_top_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_draw_char_index_top_L0+1, 1 
	MOVF        ssd1306_draw_char_col_L0+0, 0 
	ADDWF       ssd1306_draw_char_index_top_L0+0, 1 
	MOVLW       0
	ADDWFC      ssd1306_draw_char_index_top_L0+1, 1 
;oled1306_rutinas.c,401 :: 		if (page_top == page_bottom) {
	MOVF        ssd1306_draw_char_page_top_L0+0, 0 
	XORWF       ssd1306_draw_char_page_bottom_L0+0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_ssd1306_draw_char53
;oled1306_rutinas.c,403 :: 		frame_buffer[index_top] |= (glyph_byte << shift);
	MOVLW       _frame_buffer+0
	ADDWF       ssd1306_draw_char_index_top_L0+0, 0 
	MOVWF       R2 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      ssd1306_draw_char_index_top_L0+1, 0 
	MOVWF       R3 
	MOVF        ssd1306_draw_char_shift_L0+0, 0 
	MOVWF       R1 
	MOVF        ssd1306_draw_char_glyph_byte_L0+0, 0 
	MOVWF       R0 
	MOVF        R1, 0 
L__ssd1306_draw_char208:
	BZ          L__ssd1306_draw_char209
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__ssd1306_draw_char208
L__ssd1306_draw_char209:
	MOVFF       R2, FSR0
	MOVFF       R3, FSR0H
	MOVF        POSTINC0+0, 0 
	IORWF       R0, 1 
	MOVFF       R2, FSR1
	MOVFF       R3, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;oled1306_rutinas.c,404 :: 		} else {
	GOTO        L_ssd1306_draw_char54
L_ssd1306_draw_char53:
;oled1306_rutinas.c,406 :: 		if (page_top < 8) {
	MOVLW       8
	SUBWF       ssd1306_draw_char_page_top_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_char55
;oled1306_rutinas.c,407 :: 		bits_top = glyph_byte << shift;
	MOVF        ssd1306_draw_char_shift_L0+0, 0 
	MOVWF       R1 
	MOVF        ssd1306_draw_char_glyph_byte_L0+0, 0 
	MOVWF       R0 
	MOVF        R1, 0 
L__ssd1306_draw_char210:
	BZ          L__ssd1306_draw_char211
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__ssd1306_draw_char210
L__ssd1306_draw_char211:
;oled1306_rutinas.c,408 :: 		frame_buffer[index_top] |= bits_top;
	MOVLW       _frame_buffer+0
	ADDWF       ssd1306_draw_char_index_top_L0+0, 0 
	MOVWF       R1 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      ssd1306_draw_char_index_top_L0+1, 0 
	MOVWF       R2 
	MOVFF       R1, FSR0
	MOVFF       R2, FSR0H
	MOVF        POSTINC0+0, 0 
	IORWF       R0, 1 
	MOVFF       R1, FSR1
	MOVFF       R2, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;oled1306_rutinas.c,409 :: 		}
L_ssd1306_draw_char55:
;oled1306_rutinas.c,410 :: 		if (page_bottom < 8) {
	MOVLW       8
	SUBWF       ssd1306_draw_char_page_bottom_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_char56
;oled1306_rutinas.c,411 :: 		index_bottom = page_bottom * 128 + x + col;
	MOVLW       7
	MOVWF       R2 
	MOVF        ssd1306_draw_char_page_bottom_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__ssd1306_draw_char212:
	BZ          L__ssd1306_draw_char213
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__ssd1306_draw_char212
L__ssd1306_draw_char213:
	MOVF        FARG_ssd1306_draw_char_x+0, 0 
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVF        ssd1306_draw_char_col_L0+0, 0 
	ADDWF       R0, 0 
	MOVWF       R3 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       R4 
;oled1306_rutinas.c,412 :: 		bits_bottom = glyph_byte >> (8 - shift);
	MOVF        ssd1306_draw_char_shift_L0+0, 0 
	SUBLW       8
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	SUBWFB      R1, 1 
	MOVF        R0, 0 
	MOVWF       R1 
	MOVF        ssd1306_draw_char_glyph_byte_L0+0, 0 
	MOVWF       R0 
	MOVF        R1, 0 
L__ssd1306_draw_char214:
	BZ          L__ssd1306_draw_char215
	RRCF        R0, 1 
	BCF         R0, 7 
	ADDLW       255
	GOTO        L__ssd1306_draw_char214
L__ssd1306_draw_char215:
;oled1306_rutinas.c,413 :: 		frame_buffer[index_bottom] |= bits_bottom;
	MOVLW       _frame_buffer+0
	ADDWF       R3, 0 
	MOVWF       R1 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R4, 0 
	MOVWF       R2 
	MOVFF       R1, FSR0
	MOVFF       R2, FSR0H
	MOVF        POSTINC0+0, 0 
	IORWF       R0, 1 
	MOVFF       R1, FSR1
	MOVFF       R2, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;oled1306_rutinas.c,414 :: 		}
L_ssd1306_draw_char56:
;oled1306_rutinas.c,415 :: 		}
L_ssd1306_draw_char54:
;oled1306_rutinas.c,396 :: 		for (col = 0; col < 5; col++) {
	INCF        ssd1306_draw_char_col_L0+0, 1 
;oled1306_rutinas.c,416 :: 		}
	GOTO        L_ssd1306_draw_char50
L_ssd1306_draw_char51:
;oled1306_rutinas.c,419 :: 		if (x + 5 < 128) {
	MOVLW       5
	ADDWF       FARG_ssd1306_draw_char_x+0, 0 
	MOVWF       R1 
	CLRF        R2 
	MOVLW       0
	ADDWFC      R2, 1 
	MOVLW       128
	XORWF       R2, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_draw_char216
	MOVLW       128
	SUBWF       R1, 0 
L__ssd1306_draw_char216:
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_char57
;oled1306_rutinas.c,420 :: 		index_top = page_top * 128 + x + 5;
	MOVLW       7
	MOVWF       R2 
	MOVF        ssd1306_draw_char_page_top_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__ssd1306_draw_char217:
	BZ          L__ssd1306_draw_char218
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__ssd1306_draw_char217
L__ssd1306_draw_char218:
	MOVF        FARG_ssd1306_draw_char_x+0, 0 
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       5
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVF        R0, 0 
	MOVWF       ssd1306_draw_char_index_top_L0+0 
	MOVF        R1, 0 
	MOVWF       ssd1306_draw_char_index_top_L0+1 
;oled1306_rutinas.c,421 :: 		frame_buffer[index_top] = 0x00;
	MOVLW       _frame_buffer+0
	ADDWF       R0, 0 
	MOVWF       FSR1 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R1, 0 
	MOVWF       FSR1H 
	CLRF        POSTINC1+0 
;oled1306_rutinas.c,422 :: 		if (page_top != page_bottom && page_bottom < 8) {
	MOVF        ssd1306_draw_char_page_top_L0+0, 0 
	XORWF       ssd1306_draw_char_page_bottom_L0+0, 0 
	BTFSC       STATUS+0, 2 
	GOTO        L_ssd1306_draw_char60
	MOVLW       8
	SUBWF       ssd1306_draw_char_page_bottom_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_char60
L__ssd1306_draw_char165:
;oled1306_rutinas.c,423 :: 		index_bottom = page_bottom * 128 + x + 5;
	MOVLW       7
	MOVWF       R2 
	MOVF        ssd1306_draw_char_page_bottom_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__ssd1306_draw_char219:
	BZ          L__ssd1306_draw_char220
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__ssd1306_draw_char219
L__ssd1306_draw_char220:
	MOVF        FARG_ssd1306_draw_char_x+0, 0 
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       5
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
;oled1306_rutinas.c,424 :: 		frame_buffer[index_bottom] = 0x00;
	MOVLW       _frame_buffer+0
	ADDWF       R0, 0 
	MOVWF       FSR1 
	MOVLW       hi_addr(_frame_buffer+0)
	ADDWFC      R1, 0 
	MOVWF       FSR1H 
	CLRF        POSTINC1+0 
;oled1306_rutinas.c,425 :: 		}
L_ssd1306_draw_char60:
;oled1306_rutinas.c,426 :: 		}
L_ssd1306_draw_char57:
;oled1306_rutinas.c,427 :: 		}
L_end_ssd1306_draw_char:
	RETURN      0
; end of _ssd1306_draw_char

_ssd1306_draw_string:

;oled1306_rutinas.c,430 :: 		void ssd1306_draw_string(unsigned char x, unsigned char y, const char *str) {
;oled1306_rutinas.c,432 :: 		cx = x;
	MOVF        FARG_ssd1306_draw_string_x+0, 0 
	MOVWF       ssd1306_draw_string_cx_L0+0 
;oled1306_rutinas.c,433 :: 		while (*str && cx < 128) {
L_ssd1306_draw_string61:
	MOVF        FARG_ssd1306_draw_string_str+0, 0 
	MOVWF       TBLPTRL 
	MOVF        FARG_ssd1306_draw_string_str+1, 0 
	MOVWF       TBLPTRH 
	MOVF        FARG_ssd1306_draw_string_str+2, 0 
	MOVWF       TBLPTRU 
	TBLRD*+
	MOVFF       TABLAT+0, R0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_ssd1306_draw_string62
	MOVLW       128
	SUBWF       ssd1306_draw_string_cx_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_string62
L__ssd1306_draw_string168:
;oled1306_rutinas.c,434 :: 		ssd1306_draw_char(cx, y, *str);
	MOVF        ssd1306_draw_string_cx_L0+0, 0 
	MOVWF       FARG_ssd1306_draw_char_x+0 
	MOVF        FARG_ssd1306_draw_string_y+0, 0 
	MOVWF       FARG_ssd1306_draw_char_y+0 
	MOVF        FARG_ssd1306_draw_string_str+0, 0 
	MOVWF       TBLPTRL 
	MOVF        FARG_ssd1306_draw_string_str+1, 0 
	MOVWF       TBLPTRH 
	MOVF        FARG_ssd1306_draw_string_str+2, 0 
	MOVWF       TBLPTRU 
	TBLRD*+
	MOVFF       TABLAT+0, FARG_ssd1306_draw_char_c+0
	CALL        _ssd1306_draw_char+0, 0
;oled1306_rutinas.c,435 :: 		cx += 6;
	MOVLW       6
	ADDWF       ssd1306_draw_string_cx_L0+0, 1 
;oled1306_rutinas.c,436 :: 		str++;
	MOVLW       1
	ADDWF       FARG_ssd1306_draw_string_str+0, 1 
	MOVLW       0
	ADDWFC      FARG_ssd1306_draw_string_str+1, 1 
	ADDWFC      FARG_ssd1306_draw_string_str+2, 1 
;oled1306_rutinas.c,437 :: 		}
	GOTO        L_ssd1306_draw_string61
L_ssd1306_draw_string62:
;oled1306_rutinas.c,438 :: 		}
L_end_ssd1306_draw_string:
	RETURN      0
; end of _ssd1306_draw_string

_ssd1306_draw_int:

;oled1306_rutinas.c,441 :: 		void ssd1306_draw_int(unsigned char x, unsigned char y, unsigned int num) {
;oled1306_rutinas.c,443 :: 		unsigned char i = 0;
	CLRF        ssd1306_draw_int_i_L0+0 
;oled1306_rutinas.c,444 :: 		if (num == 0) {
	MOVLW       0
	XORWF       FARG_ssd1306_draw_int_num+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_draw_int223
	MOVLW       0
	XORWF       FARG_ssd1306_draw_int_num+0, 0 
L__ssd1306_draw_int223:
	BTFSS       STATUS+0, 2 
	GOTO        L_ssd1306_draw_int65
;oled1306_rutinas.c,445 :: 		ssd1306_draw_char(x, y, '0');
	MOVF        FARG_ssd1306_draw_int_x+0, 0 
	MOVWF       FARG_ssd1306_draw_char_x+0 
	MOVF        FARG_ssd1306_draw_int_y+0, 0 
	MOVWF       FARG_ssd1306_draw_char_y+0 
	MOVLW       48
	MOVWF       FARG_ssd1306_draw_char_c+0 
	CALL        _ssd1306_draw_char+0, 0
;oled1306_rutinas.c,446 :: 		return;
	GOTO        L_end_ssd1306_draw_int
;oled1306_rutinas.c,447 :: 		}
L_ssd1306_draw_int65:
;oled1306_rutinas.c,448 :: 		while (num > 0) {
L_ssd1306_draw_int66:
	MOVLW       0
	MOVWF       R0 
	MOVF        FARG_ssd1306_draw_int_num+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__ssd1306_draw_int224
	MOVF        FARG_ssd1306_draw_int_num+0, 0 
	SUBLW       0
L__ssd1306_draw_int224:
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_int67
;oled1306_rutinas.c,449 :: 		buf[i++] = '0' + (num % 10);
	MOVLW       ssd1306_draw_int_buf_L0+0
	MOVWF       FLOC__ssd1306_draw_int+0 
	MOVLW       hi_addr(ssd1306_draw_int_buf_L0+0)
	MOVWF       FLOC__ssd1306_draw_int+1 
	MOVF        ssd1306_draw_int_i_L0+0, 0 
	ADDWF       FLOC__ssd1306_draw_int+0, 1 
	BTFSC       STATUS+0, 0 
	INCF        FLOC__ssd1306_draw_int+1, 1 
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FARG_ssd1306_draw_int_num+0, 0 
	MOVWF       R0 
	MOVF        FARG_ssd1306_draw_int_num+1, 0 
	MOVWF       R1 
	CALL        _Div_16X16_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVLW       48
	ADDWF       R0, 1 
	MOVFF       FLOC__ssd1306_draw_int+0, FSR1
	MOVFF       FLOC__ssd1306_draw_int+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
	INCF        ssd1306_draw_int_i_L0+0, 1 
;oled1306_rutinas.c,450 :: 		num /= 10;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FARG_ssd1306_draw_int_num+0, 0 
	MOVWF       R0 
	MOVF        FARG_ssd1306_draw_int_num+1, 0 
	MOVWF       R1 
	CALL        _Div_16X16_U+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_ssd1306_draw_int_num+0 
	MOVF        R1, 0 
	MOVWF       FARG_ssd1306_draw_int_num+1 
;oled1306_rutinas.c,451 :: 		}
	GOTO        L_ssd1306_draw_int66
L_ssd1306_draw_int67:
;oled1306_rutinas.c,452 :: 		while (i > 0) {
L_ssd1306_draw_int68:
	MOVF        ssd1306_draw_int_i_L0+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_draw_int69
;oled1306_rutinas.c,453 :: 		ssd1306_draw_char(x, y, buf[--i]);
	MOVF        FARG_ssd1306_draw_int_x+0, 0 
	MOVWF       FARG_ssd1306_draw_char_x+0 
	MOVF        FARG_ssd1306_draw_int_y+0, 0 
	MOVWF       FARG_ssd1306_draw_char_y+0 
	DECF        ssd1306_draw_int_i_L0+0, 1 
	MOVLW       ssd1306_draw_int_buf_L0+0
	MOVWF       FSR0 
	MOVLW       hi_addr(ssd1306_draw_int_buf_L0+0)
	MOVWF       FSR0H 
	MOVF        ssd1306_draw_int_i_L0+0, 0 
	ADDWF       FSR0, 1 
	BTFSC       STATUS+0, 0 
	INCF        FSR0H, 1 
	MOVF        POSTINC0+0, 0 
	MOVWF       FARG_ssd1306_draw_char_c+0 
	CALL        _ssd1306_draw_char+0, 0
;oled1306_rutinas.c,454 :: 		x += 6;
	MOVLW       6
	ADDWF       FARG_ssd1306_draw_int_x+0, 1 
;oled1306_rutinas.c,455 :: 		}
	GOTO        L_ssd1306_draw_int68
L_ssd1306_draw_int69:
;oled1306_rutinas.c,456 :: 		}
L_end_ssd1306_draw_int:
	RETURN      0
; end of _ssd1306_draw_int

_ssd1306_show_splash:

;oled1306_rutinas.c,459 :: 		void ssd1306_show_splash(const unsigned char *bitmap) {
;oled1306_rutinas.c,462 :: 		for (page = 0; page < 8; page++) {
	CLRF        ssd1306_show_splash_page_L0+0 
L_ssd1306_show_splash70:
	MOVLW       8
	SUBWF       ssd1306_show_splash_page_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_show_splash71
;oled1306_rutinas.c,463 :: 		ssd1306_cmd(0xB0 + page);
	MOVF        ssd1306_show_splash_page_L0+0, 0 
	ADDLW       176
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,464 :: 		ssd1306_cmd(0x00);
	CLRF        FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,465 :: 		ssd1306_cmd(0x10);
	MOVLW       16
	MOVWF       FARG_ssd1306_cmd_cmd+0 
	CALL        _ssd1306_cmd+0, 0
;oled1306_rutinas.c,466 :: 		for (col = 0; col < 128; col++) {
	CLRF        ssd1306_show_splash_col_L0+0 
L_ssd1306_show_splash73:
	MOVLW       128
	SUBWF       ssd1306_show_splash_col_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_ssd1306_show_splash74
;oled1306_rutinas.c,467 :: 		index = page * 128 + col;
	MOVLW       7
	MOVWF       R2 
	MOVF        ssd1306_show_splash_page_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__ssd1306_show_splash226:
	BZ          L__ssd1306_show_splash227
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__ssd1306_show_splash226
L__ssd1306_show_splash227:
	MOVF        ssd1306_show_splash_col_L0+0, 0 
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
;oled1306_rutinas.c,468 :: 		ssd1306_data(bitmap[index]);
	MOVF        R0, 0 
	ADDWF       FARG_ssd1306_show_splash_bitmap+0, 0 
	MOVWF       TBLPTRL 
	MOVF        R1, 0 
	ADDWFC      FARG_ssd1306_show_splash_bitmap+1, 0 
	MOVWF       TBLPTRH 
	MOVLW       0
	ADDWFC      FARG_ssd1306_show_splash_bitmap+2, 0 
	MOVWF       TBLPTRU 
	TBLRD*+
	MOVFF       TABLAT+0, FARG_ssd1306_data_dat+0
	CALL        _ssd1306_data+0, 0
;oled1306_rutinas.c,466 :: 		for (col = 0; col < 128; col++) {
	INCF        ssd1306_show_splash_col_L0+0, 1 
;oled1306_rutinas.c,469 :: 		}
	GOTO        L_ssd1306_show_splash73
L_ssd1306_show_splash74:
;oled1306_rutinas.c,462 :: 		for (page = 0; page < 8; page++) {
	INCF        ssd1306_show_splash_page_L0+0, 1 
;oled1306_rutinas.c,470 :: 		}
	GOTO        L_ssd1306_show_splash70
L_ssd1306_show_splash71:
;oled1306_rutinas.c,471 :: 		}
L_end_ssd1306_show_splash:
	RETURN      0
; end of _ssd1306_show_splash

_readButton:

;snake18F45K50.c,39 :: 		unsigned char readButton() {
;snake18F45K50.c,40 :: 		if (Button(&PORTA, 2, 20, 0) == 255) {
	MOVLW       PORTA+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTA+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       2
	MOVWF       FARG_Button_pin+0 
	MOVLW       20
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 0 
	XORLW       255
	BTFSS       STATUS+0, 2 
	GOTO        L_readButton76
;snake18F45K50.c,41 :: 		return 1;
	MOVLW       1
	MOVWF       R0 
	GOTO        L_end_readButton
;snake18F45K50.c,42 :: 		}
L_readButton76:
;snake18F45K50.c,43 :: 		return 0;
	CLRF        R0 
;snake18F45K50.c,44 :: 		}
L_end_readButton:
	RETURN      0
; end of _readButton

_Read_Joystick:

;snake18F45K50.c,46 :: 		void Read_Joystick() {
;snake18F45K50.c,47 :: 		char requested_direction = current_direction;
	MOVF        _current_direction+0, 0 
	MOVWF       Read_Joystick_requested_direction_L0+0 
;snake18F45K50.c,48 :: 		adc_result_x = ADC_Read(0);
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _adc_result_x+0 
	MOVF        R1, 0 
	MOVWF       _adc_result_x+1 
;snake18F45K50.c,49 :: 		adc_result_y = ADC_Read(1);
	MOVLW       1
	MOVWF       FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _adc_result_y+0 
	MOVF        R1, 0 
	MOVWF       _adc_result_y+1 
;snake18F45K50.c,51 :: 		if (adc_result_y < JOY_THRESHOLD_LOW) {
	MOVLW       1
	SUBWF       R1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick230
	MOVLW       178
	SUBWF       R0, 0 
L__Read_Joystick230:
	BTFSC       STATUS+0, 0 
	GOTO        L_Read_Joystick77
;snake18F45K50.c,52 :: 		requested_direction = SNAKE_UP;
	MOVLW       85
	MOVWF       Read_Joystick_requested_direction_L0+0 
;snake18F45K50.c,53 :: 		} else if (adc_result_y > JOY_THRESHOLD_HIGH) {
	GOTO        L_Read_Joystick78
L_Read_Joystick77:
	MOVF        _adc_result_y+1, 0 
	SUBLW       2
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick231
	MOVF        _adc_result_y+0, 0 
	SUBLW       78
L__Read_Joystick231:
	BTFSC       STATUS+0, 0 
	GOTO        L_Read_Joystick79
;snake18F45K50.c,54 :: 		requested_direction = SNAKE_DOWN;
	MOVLW       68
	MOVWF       Read_Joystick_requested_direction_L0+0 
;snake18F45K50.c,55 :: 		} else if (adc_result_x < JOY_THRESHOLD_LOW) {
	GOTO        L_Read_Joystick80
L_Read_Joystick79:
	MOVLW       1
	SUBWF       _adc_result_x+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick232
	MOVLW       178
	SUBWF       _adc_result_x+0, 0 
L__Read_Joystick232:
	BTFSC       STATUS+0, 0 
	GOTO        L_Read_Joystick81
;snake18F45K50.c,56 :: 		requested_direction = SNAKE_LEFT;
	MOVLW       76
	MOVWF       Read_Joystick_requested_direction_L0+0 
;snake18F45K50.c,57 :: 		} else if (adc_result_x > JOY_THRESHOLD_HIGH) {
	GOTO        L_Read_Joystick82
L_Read_Joystick81:
	MOVF        _adc_result_x+1, 0 
	SUBLW       2
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick233
	MOVF        _adc_result_x+0, 0 
	SUBLW       78
L__Read_Joystick233:
	BTFSC       STATUS+0, 0 
	GOTO        L_Read_Joystick83
;snake18F45K50.c,58 :: 		requested_direction = SNAKE_RIGHT;
	MOVLW       82
	MOVWF       Read_Joystick_requested_direction_L0+0 
;snake18F45K50.c,59 :: 		}
L_Read_Joystick83:
L_Read_Joystick82:
L_Read_Joystick80:
L_Read_Joystick78:
;snake18F45K50.c,62 :: 		if (!((current_direction == SNAKE_UP && requested_direction == SNAKE_DOWN) ||
	MOVF        _current_direction+0, 0 
	XORLW       85
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick172
	MOVF        Read_Joystick_requested_direction_L0+0, 0 
	XORLW       68
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick172
	GOTO        L_Read_Joystick89
;snake18F45K50.c,63 :: 		(current_direction == SNAKE_DOWN && requested_direction == SNAKE_UP) ||
L__Read_Joystick172:
	MOVF        _current_direction+0, 0 
	XORLW       68
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick171
	MOVF        Read_Joystick_requested_direction_L0+0, 0 
	XORLW       85
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick171
	GOTO        L_Read_Joystick89
L__Read_Joystick171:
;snake18F45K50.c,64 :: 		(current_direction == SNAKE_LEFT && requested_direction == SNAKE_RIGHT) ||
	MOVF        _current_direction+0, 0 
	XORLW       76
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick170
	MOVF        Read_Joystick_requested_direction_L0+0, 0 
	XORLW       82
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick170
	GOTO        L_Read_Joystick89
L__Read_Joystick170:
;snake18F45K50.c,65 :: 		(current_direction == SNAKE_RIGHT && requested_direction == SNAKE_LEFT))) {
	MOVF        _current_direction+0, 0 
	XORLW       82
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick169
	MOVF        Read_Joystick_requested_direction_L0+0, 0 
	XORLW       76
	BTFSS       STATUS+0, 2 
	GOTO        L__Read_Joystick169
	GOTO        L_Read_Joystick89
L__Read_Joystick169:
	CLRF        R0 
	GOTO        L_Read_Joystick88
L_Read_Joystick89:
	MOVLW       1
	MOVWF       R0 
L_Read_Joystick88:
	MOVF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Read_Joystick94
;snake18F45K50.c,66 :: 		next_direction = requested_direction;
	MOVF        Read_Joystick_requested_direction_L0+0, 0 
	MOVWF       _next_direction+0 
;snake18F45K50.c,67 :: 		}
L_Read_Joystick94:
;snake18F45K50.c,68 :: 		}
L_end_Read_Joystick:
	RETURN      0
; end of _Read_Joystick

_Update_LED_Direction:

;snake18F45K50.c,70 :: 		void Update_LED_Direction(char dir) {
;snake18F45K50.c,71 :: 		switch(dir) {
	GOTO        L_Update_LED_Direction95
;snake18F45K50.c,72 :: 		case SNAKE_UP:
L_Update_LED_Direction97:
;snake18F45K50.c,73 :: 		PORTE.RE0 = 0;
	BCF         PORTE+0, 0 
;snake18F45K50.c,74 :: 		PORTE.RE1 = 1;
	BSF         PORTE+0, 1 
;snake18F45K50.c,75 :: 		PORTE.RE2 = 1;
	BSF         PORTE+0, 2 
;snake18F45K50.c,76 :: 		break;
	GOTO        L_Update_LED_Direction96
;snake18F45K50.c,77 :: 		case SNAKE_DOWN:
L_Update_LED_Direction98:
;snake18F45K50.c,78 :: 		PORTE.RE0 = 1;
	BSF         PORTE+0, 0 
;snake18F45K50.c,79 :: 		PORTE.RE1 = 0;
	BCF         PORTE+0, 1 
;snake18F45K50.c,80 :: 		PORTE.RE2 = 1;
	BSF         PORTE+0, 2 
;snake18F45K50.c,81 :: 		break;
	GOTO        L_Update_LED_Direction96
;snake18F45K50.c,82 :: 		case SNAKE_LEFT:
L_Update_LED_Direction99:
;snake18F45K50.c,83 :: 		PORTE.RE0 = 1;
	BSF         PORTE+0, 0 
;snake18F45K50.c,84 :: 		PORTE.RE1 = 1;
	BSF         PORTE+0, 1 
;snake18F45K50.c,85 :: 		PORTE.RE2 = 0;
	BCF         PORTE+0, 2 
;snake18F45K50.c,86 :: 		break;
	GOTO        L_Update_LED_Direction96
;snake18F45K50.c,87 :: 		case SNAKE_RIGHT:
L_Update_LED_Direction100:
;snake18F45K50.c,88 :: 		PORTE.RE0 = 0;
	BCF         PORTE+0, 0 
;snake18F45K50.c,89 :: 		PORTE.RE1 = 0;
	BCF         PORTE+0, 1 
;snake18F45K50.c,90 :: 		PORTE.RE2 = 0;
	BCF         PORTE+0, 2 
;snake18F45K50.c,91 :: 		break;
	GOTO        L_Update_LED_Direction96
;snake18F45K50.c,92 :: 		default:
L_Update_LED_Direction101:
;snake18F45K50.c,93 :: 		break;
	GOTO        L_Update_LED_Direction96
;snake18F45K50.c,94 :: 		}
L_Update_LED_Direction95:
	MOVF        FARG_Update_LED_Direction_dir+0, 0 
	XORLW       85
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_LED_Direction97
	MOVF        FARG_Update_LED_Direction_dir+0, 0 
	XORLW       68
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_LED_Direction98
	MOVF        FARG_Update_LED_Direction_dir+0, 0 
	XORLW       76
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_LED_Direction99
	MOVF        FARG_Update_LED_Direction_dir+0, 0 
	XORLW       82
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_LED_Direction100
	GOTO        L_Update_LED_Direction101
L_Update_LED_Direction96:
;snake18F45K50.c,95 :: 		}
L_end_Update_LED_Direction:
	RETURN      0
; end of _Update_LED_Direction

_Generate_Food:

;snake18F45K50.c,99 :: 		void Generate_Food() {
;snake18F45K50.c,103 :: 		do {
L_Generate_Food102:
;snake18F45K50.c,104 :: 		valid = 1;
	MOVLW       1
	MOVWF       Generate_Food_valid_L0+0 
;snake18F45K50.c,106 :: 		food_seed = (food_seed * 73 + 47) % 251;
	MOVLW       73
	MULWF       _food_seed+0 
	MOVF        PRODL+0, 0 
	MOVWF       R0 
	MOVF        PRODH+0, 0 
	MOVWF       R1 
	MOVLW       47
	ADDWF       R0, 1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       251
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _food_seed+0 
;snake18F45K50.c,107 :: 		food.x = food_seed % GRID_WIDTH;
	MOVLW       31
	ANDWF       R0, 0 
	MOVWF       R2 
	MOVF        R2, 0 
	MOVWF       _food+0 
;snake18F45K50.c,108 :: 		food.y = (food_seed / GRID_WIDTH) % GRID_HEIGHT;
	MOVLW       5
	MOVWF       R3 
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R3, 0 
L__Generate_Food236:
	BZ          L__Generate_Food237
	RRCF        R2, 1 
	BCF         R2, 7 
	ADDLW       255
	GOTO        L__Generate_Food236
L__Generate_Food237:
	MOVF        R2, 0 
	MOVWF       R0 
	MOVLW       14
	MOVWF       R4 
	CALL        _Div_8X8_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       _food+1 
;snake18F45K50.c,111 :: 		for (i = 0; i < snake_length; i++) {
	CLRF        Generate_Food_i_L0+0 
L_Generate_Food105:
	MOVF        _snake_length+0, 0 
	SUBWF       Generate_Food_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_Generate_Food106
;snake18F45K50.c,112 :: 		if (snakes[i].x == food.x && snakes[i].y == food.y) {
	MOVF        Generate_Food_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       FSR0 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       R1 
	MOVF        R1, 0 
	XORWF       _food+0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Generate_Food110
	MOVF        Generate_Food_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 1 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 1 
	MOVLW       1
	ADDWF       R0, 0 
	MOVWF       FSR0 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	XORWF       _food+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Generate_Food110
L__Generate_Food173:
;snake18F45K50.c,113 :: 		valid = 0;
	CLRF        Generate_Food_valid_L0+0 
;snake18F45K50.c,114 :: 		break;
	GOTO        L_Generate_Food106
;snake18F45K50.c,115 :: 		}
L_Generate_Food110:
;snake18F45K50.c,111 :: 		for (i = 0; i < snake_length; i++) {
	INCF        Generate_Food_i_L0+0, 1 
;snake18F45K50.c,116 :: 		}
	GOTO        L_Generate_Food105
L_Generate_Food106:
;snake18F45K50.c,117 :: 		} while (!valid);
	MOVF        Generate_Food_valid_L0+0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_Generate_Food102
;snake18F45K50.c,118 :: 		}
L_end_Generate_Food:
	RETURN      0
; end of _Generate_Food

_Init_Game:

;snake18F45K50.c,121 :: 		void Init_Game() {
;snake18F45K50.c,124 :: 		snake_length = INITIAL_LENGTH;
	MOVLW       3
	MOVWF       _snake_length+0 
;snake18F45K50.c,125 :: 		score = 0;
	CLRF        _score+0 
	CLRF        _score+1 
;snake18F45K50.c,126 :: 		game_over = 0;
	CLRF        _game_over+0 
;snake18F45K50.c,127 :: 		current_direction = SNAKE_RIGHT;
	MOVLW       82
	MOVWF       _current_direction+0 
;snake18F45K50.c,128 :: 		next_direction = SNAKE_RIGHT;
	MOVLW       82
	MOVWF       _next_direction+0 
;snake18F45K50.c,131 :: 		for (i = 0; i < INITIAL_LENGTH; i++) {
	CLRF        Init_Game_i_L0+0 
L_Init_Game111:
	MOVLW       3
	SUBWF       Init_Game_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_Init_Game112
;snake18F45K50.c,132 :: 		snakes[i].x = GRID_WIDTH / 4 - i;
	MOVF        Init_Game_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       FSR1 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       FSR1H 
	MOVF        Init_Game_i_L0+0, 0 
	SUBLW       8
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
;snake18F45K50.c,133 :: 		snakes[i].y = GRID_HEIGHT / 2;
	MOVF        Init_Game_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 1 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 1 
	MOVLW       1
	ADDWF       R0, 0 
	MOVWF       FSR1 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       FSR1H 
	MOVLW       7
	MOVWF       POSTINC1+0 
;snake18F45K50.c,131 :: 		for (i = 0; i < INITIAL_LENGTH; i++) {
	INCF        Init_Game_i_L0+0, 1 
;snake18F45K50.c,134 :: 		}
	GOTO        L_Init_Game111
L_Init_Game112:
;snake18F45K50.c,136 :: 		Generate_Food();
	CALL        _Generate_Food+0, 0
;snake18F45K50.c,137 :: 		}
L_end_Init_Game:
	RETURN      0
; end of _Init_Game

_Check_Self_Collision:

;snake18F45K50.c,140 :: 		unsigned char Check_Self_Collision() {
;snake18F45K50.c,142 :: 		for (i = 1; i < snake_length; i++) {
	MOVLW       1
	MOVWF       R3 
L_Check_Self_Collision114:
	MOVF        _snake_length+0, 0 
	SUBWF       R3, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_Check_Self_Collision115
;snake18F45K50.c,143 :: 		if (snakes[0].x == snakes[i].x && snakes[0].y == snakes[i].y) {
	MOVF        R3, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       FSR2 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       FSR2H 
	MOVF        POSTINC2+0, 0 
	MOVWF       R1 
	MOVF        _snakes+0, 0 
	XORWF       R1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Check_Self_Collision119
	MOVF        R3, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 1 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 1 
	MOVLW       1
	ADDWF       R0, 0 
	MOVWF       FSR2 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       FSR2H 
	MOVF        _snakes+1, 0 
	XORWF       POSTINC2+0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Check_Self_Collision119
L__Check_Self_Collision174:
;snake18F45K50.c,144 :: 		return 1;
	MOVLW       1
	MOVWF       R0 
	GOTO        L_end_Check_Self_Collision
;snake18F45K50.c,145 :: 		}
L_Check_Self_Collision119:
;snake18F45K50.c,142 :: 		for (i = 1; i < snake_length; i++) {
	INCF        R3, 1 
;snake18F45K50.c,146 :: 		}
	GOTO        L_Check_Self_Collision114
L_Check_Self_Collision115:
;snake18F45K50.c,147 :: 		return 0;
	CLRF        R0 
;snake18F45K50.c,148 :: 		}
L_end_Check_Self_Collision:
	RETURN      0
; end of _Check_Self_Collision

_Update_Snake:

;snake18F45K50.c,151 :: 		void Update_Snake() {
;snake18F45K50.c,156 :: 		food_seed++;
	INCF        _food_seed+0, 1 
;snake18F45K50.c,159 :: 		current_direction = next_direction;
	MOVF        _next_direction+0, 0 
	MOVWF       _current_direction+0 
;snake18F45K50.c,160 :: 		Update_LED_Direction(current_direction);
	MOVF        _next_direction+0, 0 
	MOVWF       FARG_Update_LED_Direction_dir+0 
	CALL        _Update_LED_Direction+0, 0
;snake18F45K50.c,163 :: 		new_head = snakes[0];
	MOVLW       2
	MOVWF       R0 
	MOVLW       Update_Snake_new_head_L0+0
	MOVWF       FSR1 
	MOVLW       hi_addr(Update_Snake_new_head_L0+0)
	MOVWF       FSR1H 
	MOVLW       _snakes+0
	MOVWF       FSR0 
	MOVLW       hi_addr(_snakes+0)
	MOVWF       FSR0H 
L_Update_Snake120:
	MOVF        POSTINC0+0, 0 
	MOVWF       POSTINC1+0 
	DECF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Update_Snake120
;snake18F45K50.c,165 :: 		switch(current_direction) {
	GOTO        L_Update_Snake121
;snake18F45K50.c,166 :: 		case SNAKE_UP:
L_Update_Snake123:
;snake18F45K50.c,167 :: 		new_head.y--;
	DECF        Update_Snake_new_head_L0+1, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       Update_Snake_new_head_L0+1 
;snake18F45K50.c,168 :: 		if (new_head.y >= GRID_HEIGHT) new_head.y = GRID_HEIGHT - 1;
	MOVLW       14
	SUBWF       Update_Snake_new_head_L0+1, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_Update_Snake124
	MOVLW       13
	MOVWF       Update_Snake_new_head_L0+1 
L_Update_Snake124:
;snake18F45K50.c,169 :: 		break;
	GOTO        L_Update_Snake122
;snake18F45K50.c,170 :: 		case SNAKE_DOWN:
L_Update_Snake125:
;snake18F45K50.c,171 :: 		new_head.y++;
	MOVF        Update_Snake_new_head_L0+1, 0 
	ADDLW       1
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       Update_Snake_new_head_L0+1 
;snake18F45K50.c,172 :: 		if (new_head.y >= GRID_HEIGHT) new_head.y = 0;
	MOVLW       14
	SUBWF       Update_Snake_new_head_L0+1, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_Update_Snake126
	CLRF        Update_Snake_new_head_L0+1 
L_Update_Snake126:
;snake18F45K50.c,173 :: 		break;
	GOTO        L_Update_Snake122
;snake18F45K50.c,174 :: 		case SNAKE_LEFT:
L_Update_Snake127:
;snake18F45K50.c,175 :: 		new_head.x--;
	DECF        Update_Snake_new_head_L0+0, 0 
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       Update_Snake_new_head_L0+0 
;snake18F45K50.c,176 :: 		if (new_head.x >= GRID_WIDTH) new_head.x = GRID_WIDTH - 1;
	MOVLW       32
	SUBWF       Update_Snake_new_head_L0+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_Update_Snake128
	MOVLW       31
	MOVWF       Update_Snake_new_head_L0+0 
L_Update_Snake128:
;snake18F45K50.c,177 :: 		break;
	GOTO        L_Update_Snake122
;snake18F45K50.c,178 :: 		case SNAKE_RIGHT:
L_Update_Snake129:
;snake18F45K50.c,179 :: 		new_head.x++;
	MOVF        Update_Snake_new_head_L0+0, 0 
	ADDLW       1
	MOVWF       R0 
	MOVF        R0, 0 
	MOVWF       Update_Snake_new_head_L0+0 
;snake18F45K50.c,180 :: 		if (new_head.x >= GRID_WIDTH) new_head.x = 0;
	MOVLW       32
	SUBWF       Update_Snake_new_head_L0+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_Update_Snake130
	CLRF        Update_Snake_new_head_L0+0 
L_Update_Snake130:
;snake18F45K50.c,181 :: 		break;
	GOTO        L_Update_Snake122
;snake18F45K50.c,182 :: 		}
L_Update_Snake121:
	MOVF        _current_direction+0, 0 
	XORLW       85
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_Snake123
	MOVF        _current_direction+0, 0 
	XORLW       68
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_Snake125
	MOVF        _current_direction+0, 0 
	XORLW       76
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_Snake127
	MOVF        _current_direction+0, 0 
	XORLW       82
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_Snake129
L_Update_Snake122:
;snake18F45K50.c,185 :: 		for (i = snake_length - 1; i > 0; i--) {
	DECF        _snake_length+0, 0 
	MOVWF       Update_Snake_i_L0+0 
L_Update_Snake131:
	MOVF        Update_Snake_i_L0+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_Update_Snake132
;snake18F45K50.c,186 :: 		snakes[i] = snakes[i - 1];
	MOVF        Update_Snake_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       FSR1 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       FSR1H 
	DECF        Update_Snake_i_L0+0, 0 
	MOVWF       R3 
	CLRF        R4 
	MOVLW       0
	SUBWFB      R4, 1 
	MOVF        R3, 0 
	MOVWF       R0 
	MOVF        R4, 0 
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       FSR0 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       FSR0H 
	MOVLW       2
	MOVWF       R0 
L_Update_Snake134:
	MOVF        POSTINC0+0, 0 
	MOVWF       POSTINC1+0 
	DECF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Update_Snake134
;snake18F45K50.c,185 :: 		for (i = snake_length - 1; i > 0; i--) {
	DECF        Update_Snake_i_L0+0, 1 
;snake18F45K50.c,187 :: 		}
	GOTO        L_Update_Snake131
L_Update_Snake132:
;snake18F45K50.c,189 :: 		snakes[0] = new_head;
	MOVLW       2
	MOVWF       R0 
	MOVLW       _snakes+0
	MOVWF       FSR1 
	MOVLW       hi_addr(_snakes+0)
	MOVWF       FSR1H 
	MOVLW       Update_Snake_new_head_L0+0
	MOVWF       FSR0 
	MOVLW       hi_addr(Update_Snake_new_head_L0+0)
	MOVWF       FSR0H 
L_Update_Snake135:
	MOVF        POSTINC0+0, 0 
	MOVWF       POSTINC1+0 
	DECF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Update_Snake135
;snake18F45K50.c,192 :: 		if (snakes[0].x == food.x && snakes[0].y == food.y) {
	MOVF        _snakes+0, 0 
	XORWF       _food+0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Update_Snake138
	MOVF        _snakes+1, 0 
	XORWF       _food+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L_Update_Snake138
L__Update_Snake175:
;snake18F45K50.c,193 :: 		if (snake_length < MAX_SNAKE_LENGTH) {
	MOVLW       100
	SUBWF       _snake_length+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_Update_Snake139
;snake18F45K50.c,194 :: 		snake_length++;
	INCF        _snake_length+0, 1 
;snake18F45K50.c,195 :: 		score += 10;
	MOVLW       10
	ADDWF       _score+0, 1 
	MOVLW       0
	ADDWFC      _score+1, 1 
;snake18F45K50.c,196 :: 		}
L_Update_Snake139:
;snake18F45K50.c,197 :: 		Generate_Food();
	CALL        _Generate_Food+0, 0
;snake18F45K50.c,198 :: 		}
L_Update_Snake138:
;snake18F45K50.c,201 :: 		if (Check_Self_Collision()) {
	CALL        _Check_Self_Collision+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_Update_Snake140
;snake18F45K50.c,202 :: 		game_over = 1;
	MOVLW       1
	MOVWF       _game_over+0 
;snake18F45K50.c,203 :: 		}
L_Update_Snake140:
;snake18F45K50.c,204 :: 		}
L_end_Update_Snake:
	RETURN      0
; end of _Update_Snake

_Draw_Snake:

;snake18F45K50.c,207 :: 		void Draw_Snake() {
;snake18F45K50.c,210 :: 		for (i = 0; i < snake_length; i++) {
	CLRF        Draw_Snake_i_L0+0 
L_Draw_Snake141:
	MOVF        _snake_length+0, 0 
	SUBWF       Draw_Snake_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_Draw_Snake142
;snake18F45K50.c,211 :: 		x = snakes[i].x * SNAKE_SIZE;
	MOVF        Draw_Snake_i_L0+0, 0 
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	MOVLW       _snakes+0
	ADDWF       R0, 0 
	MOVWF       R2 
	MOVLW       hi_addr(_snakes+0)
	ADDWFC      R1, 0 
	MOVWF       R3 
	MOVFF       R2, FSR0
	MOVFF       R3, FSR0H
	MOVF        POSTINC0+0, 0 
	MOVWF       R1 
	MOVF        R1, 0 
	MOVWF       Draw_Snake_x_L0+0 
	RLCF        Draw_Snake_x_L0+0, 1 
	BCF         Draw_Snake_x_L0+0, 0 
	RLCF        Draw_Snake_x_L0+0, 1 
	BCF         Draw_Snake_x_L0+0, 0 
;snake18F45K50.c,212 :: 		y = snakes[i].y * SNAKE_SIZE + GAME_AREA_OFFSET;
	MOVLW       1
	ADDWF       R2, 0 
	MOVWF       FSR0 
	MOVLW       0
	ADDWFC      R3, 0 
	MOVWF       FSR0H 
	MOVF        POSTINC0+0, 0 
	MOVWF       R1 
	MOVF        R1, 0 
	MOVWF       Draw_Snake_y_L0+0 
	RLCF        Draw_Snake_y_L0+0, 1 
	BCF         Draw_Snake_y_L0+0, 0 
	RLCF        Draw_Snake_y_L0+0, 1 
	BCF         Draw_Snake_y_L0+0, 0 
	MOVLW       8
	ADDWF       Draw_Snake_y_L0+0, 1 
;snake18F45K50.c,215 :: 		if (i == 0) {
	MOVF        Draw_Snake_i_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_Draw_Snake144
;snake18F45K50.c,217 :: 		ssd1306_fill_rect(x, y, SNAKE_SIZE, SNAKE_SIZE);
	MOVF        Draw_Snake_x_L0+0, 0 
	MOVWF       FARG_ssd1306_fill_rect_x+0 
	MOVF        Draw_Snake_y_L0+0, 0 
	MOVWF       FARG_ssd1306_fill_rect_y+0 
	MOVLW       4
	MOVWF       FARG_ssd1306_fill_rect_w+0 
	MOVLW       4
	MOVWF       FARG_ssd1306_fill_rect_h+0 
	CALL        _ssd1306_fill_rect+0, 0
;snake18F45K50.c,218 :: 		} else {
	GOTO        L_Draw_Snake145
L_Draw_Snake144:
;snake18F45K50.c,220 :: 		ssd1306_fill_rect(x + 1, y + 1, SNAKE_SIZE - 2, SNAKE_SIZE - 2);
	MOVF        Draw_Snake_x_L0+0, 0 
	ADDLW       1
	MOVWF       FARG_ssd1306_fill_rect_x+0 
	MOVF        Draw_Snake_y_L0+0, 0 
	ADDLW       1
	MOVWF       FARG_ssd1306_fill_rect_y+0 
	MOVLW       2
	MOVWF       FARG_ssd1306_fill_rect_w+0 
	MOVLW       2
	MOVWF       FARG_ssd1306_fill_rect_h+0 
	CALL        _ssd1306_fill_rect+0, 0
;snake18F45K50.c,221 :: 		}
L_Draw_Snake145:
;snake18F45K50.c,210 :: 		for (i = 0; i < snake_length; i++) {
	INCF        Draw_Snake_i_L0+0, 1 
;snake18F45K50.c,222 :: 		}
	GOTO        L_Draw_Snake141
L_Draw_Snake142:
;snake18F45K50.c,223 :: 		}
L_end_Draw_Snake:
	RETURN      0
; end of _Draw_Snake

_Draw_Food:

;snake18F45K50.c,226 :: 		void Draw_Food() {
;snake18F45K50.c,228 :: 		x = food.x * SNAKE_SIZE;
	MOVF        _food+0, 0 
	MOVWF       FARG_ssd1306_fill_rect_x+0 
	RLCF        FARG_ssd1306_fill_rect_x+0, 1 
	BCF         FARG_ssd1306_fill_rect_x+0, 0 
	RLCF        FARG_ssd1306_fill_rect_x+0, 1 
	BCF         FARG_ssd1306_fill_rect_x+0, 0 
;snake18F45K50.c,229 :: 		y = food.y * SNAKE_SIZE + GAME_AREA_OFFSET;
	MOVF        _food+1, 0 
	MOVWF       FARG_ssd1306_fill_rect_y+0 
	RLCF        FARG_ssd1306_fill_rect_y+0, 1 
	BCF         FARG_ssd1306_fill_rect_y+0, 0 
	RLCF        FARG_ssd1306_fill_rect_y+0, 1 
	BCF         FARG_ssd1306_fill_rect_y+0, 0 
	MOVLW       8
	ADDWF       FARG_ssd1306_fill_rect_y+0, 1 
;snake18F45K50.c,232 :: 		ssd1306_fill_rect(x + 1, y + 1, SNAKE_SIZE - 2, SNAKE_SIZE - 2);
	INCF        FARG_ssd1306_fill_rect_x+0, 1 
	INCF        FARG_ssd1306_fill_rect_y+0, 1 
	MOVLW       2
	MOVWF       FARG_ssd1306_fill_rect_w+0 
	MOVLW       2
	MOVWF       FARG_ssd1306_fill_rect_h+0 
	CALL        _ssd1306_fill_rect+0, 0
;snake18F45K50.c,233 :: 		}
L_end_Draw_Food:
	RETURN      0
; end of _Draw_Food

_Show_Start_Screen:

;snake18F45K50.c,236 :: 		void Show_Start_Screen() {
;snake18F45K50.c,237 :: 		ssd1306_buffer_clear();
	CALL        _ssd1306_buffer_clear+0, 0
;snake18F45K50.c,239 :: 		ssd1306_show_splash(snake);
	MOVLW       _snake+0
	MOVWF       FARG_ssd1306_show_splash_bitmap+0 
	MOVLW       hi_addr(_snake+0)
	MOVWF       FARG_ssd1306_show_splash_bitmap+1 
	MOVLW       higher_addr(_snake+0)
	MOVWF       FARG_ssd1306_show_splash_bitmap+2 
	CALL        _ssd1306_show_splash+0, 0
;snake18F45K50.c,240 :: 		Delay_ms(1000);
	MOVLW       16
	MOVWF       R11, 0
	MOVLW       57
	MOVWF       R12, 0
	MOVLW       13
	MOVWF       R13, 0
L_Show_Start_Screen146:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Start_Screen146
	DECFSZ      R12, 1, 1
	BRA         L_Show_Start_Screen146
	DECFSZ      R11, 1, 1
	BRA         L_Show_Start_Screen146
	NOP
	NOP
;snake18F45K50.c,242 :: 		ssd1306_draw_string(20, 10, "SNAKE GAME");
	MOVLW       20
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       10
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_1_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_1_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_1_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,243 :: 		ssd1306_draw_string(5, 30, "Presiona el boton");
	MOVLW       5
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       30
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_2_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_2_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_2_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,244 :: 		ssd1306_draw_string(10, 45, "para iniciar!");
	MOVLW       10
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       45
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_3_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_3_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_3_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,245 :: 		ssd1306_update();
	CALL        _ssd1306_update+0, 0
;snake18F45K50.c,248 :: 		while (!readButton()) {
L_Show_Start_Screen147:
	CALL        _readButton+0, 0
	MOVF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Show_Start_Screen148
;snake18F45K50.c,249 :: 		Delay_ms(50);
	MOVLW       195
	MOVWF       R12, 0
	MOVLW       205
	MOVWF       R13, 0
L_Show_Start_Screen149:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Start_Screen149
	DECFSZ      R12, 1, 1
	BRA         L_Show_Start_Screen149
;snake18F45K50.c,250 :: 		}
	GOTO        L_Show_Start_Screen147
L_Show_Start_Screen148:
;snake18F45K50.c,252 :: 		Delay_ms(200);
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_Show_Start_Screen150:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Start_Screen150
	DECFSZ      R12, 1, 1
	BRA         L_Show_Start_Screen150
	DECFSZ      R11, 1, 1
	BRA         L_Show_Start_Screen150
	NOP
	NOP
;snake18F45K50.c,253 :: 		}
L_end_Show_Start_Screen:
	RETURN      0
; end of _Show_Start_Screen

_Show_Game_Over:

;snake18F45K50.c,256 :: 		void Show_Game_Over() {
;snake18F45K50.c,257 :: 		ssd1306_buffer_clear();
	CALL        _ssd1306_buffer_clear+0, 0
;snake18F45K50.c,258 :: 		ssd1306_draw_string(25, 10, "GAME OVER!");
	MOVLW       25
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       10
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_4_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_4_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_4_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,259 :: 		ssd1306_draw_string(30, 25, "Score:");
	MOVLW       30
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       25
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_5_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_5_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_5_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,260 :: 		ssd1306_draw_int(70, 25, score);
	MOVLW       70
	MOVWF       FARG_ssd1306_draw_int_x+0 
	MOVLW       25
	MOVWF       FARG_ssd1306_draw_int_y+0 
	MOVF        _score+0, 0 
	MOVWF       FARG_ssd1306_draw_int_num+0 
	MOVF        _score+1, 0 
	MOVWF       FARG_ssd1306_draw_int_num+1 
	CALL        _ssd1306_draw_int+0, 0
;snake18F45K50.c,261 :: 		ssd1306_draw_string(10, 40, "Presiona para");
	MOVLW       10
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       40
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_6_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_6_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_6_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,262 :: 		ssd1306_draw_string(15, 55, "para reiniciar");
	MOVLW       15
	MOVWF       FARG_ssd1306_draw_string_x+0 
	MOVLW       55
	MOVWF       FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_7_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_7_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_7_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,263 :: 		ssd1306_update();
	CALL        _ssd1306_update+0, 0
;snake18F45K50.c,264 :: 		if(score>hscore)hscore = score;
	MOVF        _score+1, 0 
	SUBWF       _hscore+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__Show_Game_Over245
	MOVF        _score+0, 0 
	SUBWF       _hscore+0, 0 
L__Show_Game_Over245:
	BTFSC       STATUS+0, 0 
	GOTO        L_Show_Game_Over151
	MOVF        _score+0, 0 
	MOVWF       _hscore+0 
	MOVF        _score+1, 0 
	MOVWF       _hscore+1 
L_Show_Game_Over151:
;snake18F45K50.c,265 :: 		Delay_ms(1000);
	MOVLW       16
	MOVWF       R11, 0
	MOVLW       57
	MOVWF       R12, 0
	MOVLW       13
	MOVWF       R13, 0
L_Show_Game_Over152:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Game_Over152
	DECFSZ      R12, 1, 1
	BRA         L_Show_Game_Over152
	DECFSZ      R11, 1, 1
	BRA         L_Show_Game_Over152
	NOP
	NOP
;snake18F45K50.c,268 :: 		while (!readButton()) {
L_Show_Game_Over153:
	CALL        _readButton+0, 0
	MOVF        R0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_Show_Game_Over154
;snake18F45K50.c,269 :: 		Delay_ms(50);
	MOVLW       195
	MOVWF       R12, 0
	MOVLW       205
	MOVWF       R13, 0
L_Show_Game_Over155:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Game_Over155
	DECFSZ      R12, 1, 1
	BRA         L_Show_Game_Over155
;snake18F45K50.c,270 :: 		}
	GOTO        L_Show_Game_Over153
L_Show_Game_Over154:
;snake18F45K50.c,272 :: 		Delay_ms(200);
	MOVLW       4
	MOVWF       R11, 0
	MOVLW       12
	MOVWF       R12, 0
	MOVLW       51
	MOVWF       R13, 0
L_Show_Game_Over156:
	DECFSZ      R13, 1, 1
	BRA         L_Show_Game_Over156
	DECFSZ      R12, 1, 1
	BRA         L_Show_Game_Over156
	DECFSZ      R11, 1, 1
	BRA         L_Show_Game_Over156
	NOP
	NOP
;snake18F45K50.c,273 :: 		}
L_end_Show_Game_Over:
	RETURN      0
; end of _Show_Game_Over

_main:

;snake18F45K50.c,276 :: 		void main() {
;snake18F45K50.c,278 :: 		ANSELB = 0;              // I2C digital
	CLRF        ANSELB+0 
;snake18F45K50.c,279 :: 		ANSELA = 0x03;           // A0, A1 analogicos
	MOVLW       3
	MOVWF       ANSELA+0 
;snake18F45K50.c,280 :: 		TRISA = 0xFF;            // Puerto A entradas
	MOVLW       255
	MOVWF       TRISA+0 
;snake18F45K50.c,281 :: 		ANSELE = 0;              // Puerto E digital
	CLRF        ANSELE+0 
;snake18F45K50.c,282 :: 		TRISE = 0x00;            // Puerto E salidas (LED)
	CLRF        TRISE+0 
;snake18F45K50.c,285 :: 		I2C1_Init(400000);
	MOVLW       7
	MOVWF       SSP1ADD+0 
	CALL        _I2C1_Init+0, 0
;snake18F45K50.c,286 :: 		ADC_Init();
	CALL        _ADC_Init+0, 0
;snake18F45K50.c,289 :: 		ssd1306_init();
	CALL        _ssd1306_init+0, 0
;snake18F45K50.c,290 :: 		Delay_ms(100);
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       134
	MOVWF       R12, 0
	MOVLW       153
	MOVWF       R13, 0
L_main157:
	DECFSZ      R13, 1, 1
	BRA         L_main157
	DECFSZ      R12, 1, 1
	BRA         L_main157
	DECFSZ      R11, 1, 1
	BRA         L_main157
;snake18F45K50.c,293 :: 		while(1) {
L_main158:
;snake18F45K50.c,294 :: 		Show_Start_Screen();
	CALL        _Show_Start_Screen+0, 0
;snake18F45K50.c,295 :: 		Init_Game();
	CALL        _Init_Game+0, 0
;snake18F45K50.c,298 :: 		while (!game_over) {
L_main160:
	MOVF        _game_over+0, 1 
	BTFSS       STATUS+0, 2 
	GOTO        L_main161
;snake18F45K50.c,299 :: 		unsigned int elapsed_time = 0;
	CLRF        main_elapsed_time_L2+0 
	CLRF        main_elapsed_time_L2+1 
;snake18F45K50.c,302 :: 		while (elapsed_time < GAME_SPEED) {
L_main162:
	MOVLW       0
	SUBWF       main_elapsed_time_L2+1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main247
	MOVLW       1
	SUBWF       main_elapsed_time_L2+0, 0 
L__main247:
	BTFSC       STATUS+0, 0 
	GOTO        L_main163
;snake18F45K50.c,303 :: 		Read_Joystick();
	CALL        _Read_Joystick+0, 0
;snake18F45K50.c,304 :: 		elapsed_time++;
	INFSNZ      main_elapsed_time_L2+0, 1 
	INCF        main_elapsed_time_L2+1, 1 
;snake18F45K50.c,305 :: 		}
	GOTO        L_main162
L_main163:
;snake18F45K50.c,307 :: 		Update_Snake();
	CALL        _Update_Snake+0, 0
;snake18F45K50.c,310 :: 		ssd1306_buffer_clear();
	CALL        _ssd1306_buffer_clear+0, 0
;snake18F45K50.c,311 :: 		Draw_Food();
	CALL        _Draw_Food+0, 0
;snake18F45K50.c,312 :: 		Draw_Snake();
	CALL        _Draw_Snake+0, 0
;snake18F45K50.c,314 :: 		ssd1306_draw_string(0, 0, "SC:");
	CLRF        FARG_ssd1306_draw_string_x+0 
	CLRF        FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_8_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_8_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_8_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,315 :: 		ssd1306_draw_int(20, 0, score);
	MOVLW       20
	MOVWF       FARG_ssd1306_draw_int_x+0 
	CLRF        FARG_ssd1306_draw_int_y+0 
	MOVF        _score+0, 0 
	MOVWF       FARG_ssd1306_draw_int_num+0 
	MOVF        _score+1, 0 
	MOVWF       FARG_ssd1306_draw_int_num+1 
	CALL        _ssd1306_draw_int+0, 0
;snake18F45K50.c,317 :: 		ssd1306_draw_string(70,0, "HS:");
	MOVLW       70
	MOVWF       FARG_ssd1306_draw_string_x+0 
	CLRF        FARG_ssd1306_draw_string_y+0 
	MOVLW       ?lstr_9_snake18F45K50+0
	MOVWF       FARG_ssd1306_draw_string_str+0 
	MOVLW       hi_addr(?lstr_9_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+1 
	MOVLW       higher_addr(?lstr_9_snake18F45K50+0)
	MOVWF       FARG_ssd1306_draw_string_str+2 
	CALL        _ssd1306_draw_string+0, 0
;snake18F45K50.c,318 :: 		ssd1306_draw_int(90, 0, hscore);
	MOVLW       90
	MOVWF       FARG_ssd1306_draw_int_x+0 
	CLRF        FARG_ssd1306_draw_int_y+0 
	MOVF        _hscore+0, 0 
	MOVWF       FARG_ssd1306_draw_int_num+0 
	MOVF        _hscore+1, 0 
	MOVWF       FARG_ssd1306_draw_int_num+1 
	CALL        _ssd1306_draw_int+0, 0
;snake18F45K50.c,320 :: 		ssd1306_draw_hline(0,8,128);
	CLRF        FARG_ssd1306_draw_hline_x+0 
	MOVLW       8
	MOVWF       FARG_ssd1306_draw_hline_y+0 
	MOVLW       128
	MOVWF       FARG_ssd1306_draw_hline_w+0 
	CALL        _ssd1306_draw_hline+0, 0
;snake18F45K50.c,322 :: 		ssd1306_update();
	CALL        _ssd1306_update+0, 0
;snake18F45K50.c,323 :: 		}
	GOTO        L_main160
L_main161:
;snake18F45K50.c,325 :: 		Show_Game_Over();
	CALL        _Show_Game_Over+0, 0
;snake18F45K50.c,326 :: 		}
	GOTO        L_main158
;snake18F45K50.c,327 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
