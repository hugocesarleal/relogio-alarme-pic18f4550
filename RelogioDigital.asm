
_CustomChar:

;RelogioDigital.c,35 :: 		void CustomChar(char pos_row, char pos_char, int index, char character[]) {
;RelogioDigital.c,37 :: 		Lcd_Cmd(index);
	MOVF        FARG_CustomChar_index+0, 0 
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RelogioDigital.c,38 :: 		for (i = 0; i <= 7; i++)
	CLRF        CustomChar_i_L0+0 
L_CustomChar0:
	MOVF        CustomChar_i_L0+0, 0 
	SUBLW       7
	BTFSS       STATUS+0, 0 
	GOTO        L_CustomChar1
;RelogioDigital.c,39 :: 		Lcd_Chr_CP(character[i]);
	MOVF        CustomChar_i_L0+0, 0 
	ADDWF       FARG_CustomChar_character+0, 0 
	MOVWF       FSR0L+0 
	MOVLW       0
	ADDWFC      FARG_CustomChar_character+1, 0 
	MOVWF       FSR0L+1 
	MOVF        POSTINC0+0, 0 
	MOVWF       FARG_Lcd_Chr_CP_out_char+0 
	CALL        _Lcd_Chr_CP+0, 0
;RelogioDigital.c,38 :: 		for (i = 0; i <= 7; i++)
	INCF        CustomChar_i_L0+0, 1 
;RelogioDigital.c,39 :: 		Lcd_Chr_CP(character[i]);
	GOTO        L_CustomChar0
L_CustomChar1:
;RelogioDigital.c,40 :: 		Lcd_Cmd(_LCD_RETURN_HOME);
	MOVLW       2
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RelogioDigital.c,41 :: 		Lcd_Chr(pos_row, pos_char, 0);
	MOVF        FARG_CustomChar_pos_row+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        FARG_CustomChar_pos_char+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;RelogioDigital.c,42 :: 		}
L_end_CustomChar:
	RETURN      0
; end of _CustomChar

_leituraPotenciometro:

;RelogioDigital.c,44 :: 		void leituraPotenciometro() {
;RelogioDigital.c,46 :: 		pot = ADC_Read(0);
	CLRF        FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       _pot+0 
	MOVF        R1, 0 
	MOVWF       _pot+1 
;RelogioDigital.c,48 :: 		if (pot == 0) {
	MOVLW       0
	XORWF       R1, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__leituraPotenciometro115
	MOVLW       0
	XORWF       R0, 0 
L__leituraPotenciometro115:
	BTFSS       STATUS+0, 2 
	GOTO        L_leituraPotenciometro3
;RelogioDigital.c,49 :: 		PORTD = 0;
	CLRF        PORTD+0 
;RelogioDigital.c,50 :: 		} else if (pot == 1023) {
	GOTO        L_leituraPotenciometro4
L_leituraPotenciometro3:
	MOVF        _pot+1, 0 
	XORLW       3
	BTFSS       STATUS+0, 2 
	GOTO        L__leituraPotenciometro116
	MOVLW       255
	XORWF       _pot+0, 0 
L__leituraPotenciometro116:
	BTFSS       STATUS+0, 2 
	GOTO        L_leituraPotenciometro5
;RelogioDigital.c,51 :: 		PORTD = 255;
	MOVLW       255
	MOVWF       PORTD+0 
;RelogioDigital.c,52 :: 		} else {
	GOTO        L_leituraPotenciometro6
L_leituraPotenciometro5:
;RelogioDigital.c,53 :: 		int i = (pot - 1) / 146;
	MOVLW       1
	SUBWF       _pot+0, 0 
	MOVWF       R0 
	MOVLW       0
	SUBWFB      _pot+1, 0 
	MOVWF       R1 
	MOVLW       146
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       leituraPotenciometro_i_L1+0 
	MOVF        R1, 0 
	MOVWF       leituraPotenciometro_i_L1+1 
;RelogioDigital.c,54 :: 		if (i > 6) i = 6;
	MOVLW       128
	MOVWF       R2 
	MOVLW       128
	XORWF       R1, 0 
	SUBWF       R2, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__leituraPotenciometro117
	MOVF        R0, 0 
	SUBLW       6
L__leituraPotenciometro117:
	BTFSC       STATUS+0, 0 
	GOTO        L_leituraPotenciometro7
	MOVLW       6
	MOVWF       leituraPotenciometro_i_L1+0 
	MOVLW       0
	MOVWF       leituraPotenciometro_i_L1+1 
L_leituraPotenciometro7:
;RelogioDigital.c,55 :: 		PORTD = valores[i];
	MOVLW       leituraPotenciometro_valores_L0+0
	ADDWF       leituraPotenciometro_i_L1+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(leituraPotenciometro_valores_L0+0)
	ADDWFC      leituraPotenciometro_i_L1+1, 0 
	MOVWF       TBLPTR+1 
	MOVLW       higher_addr(leituraPotenciometro_valores_L0+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	BTFSC       leituraPotenciometro_i_L1+1, 7 
	MOVLW       255
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTD+0
;RelogioDigital.c,56 :: 		}
L_leituraPotenciometro6:
L_leituraPotenciometro4:
;RelogioDigital.c,57 :: 		}
L_end_leituraPotenciometro:
	RETURN      0
; end of _leituraPotenciometro

_buzzer:

;RelogioDigital.c,59 :: 		void buzzer() {
;RelogioDigital.c,61 :: 		TRISC.f1 = 0;
	BCF         TRISC+0, 1 
;RelogioDigital.c,63 :: 		leituraPotenciometro();
	CALL        _leituraPotenciometro+0, 0
;RelogioDigital.c,64 :: 		volume_level = pot / 10;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _pot+0, 0 
	MOVWF       R0 
	MOVF        _pot+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       buzzer_volume_level_L0+0 
	MOVF        R1, 0 
	MOVWF       buzzer_volume_level_L0+1 
;RelogioDigital.c,66 :: 		while (1) {
L_buzzer8:
;RelogioDigital.c,67 :: 		for (i = 0; i < 200; i++) {
	CLRF        buzzer_i_L0+0 
	CLRF        buzzer_i_L0+1 
L_buzzer10:
	MOVLW       128
	XORWF       buzzer_i_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__buzzer119
	MOVLW       200
	SUBWF       buzzer_i_L0+0, 0 
L__buzzer119:
	BTFSC       STATUS+0, 0 
	GOTO        L_buzzer11
;RelogioDigital.c,68 :: 		if (i < volume_level) {
	MOVLW       128
	XORWF       buzzer_i_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	XORWF       buzzer_volume_level_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__buzzer120
	MOVF        buzzer_volume_level_L0+0, 0 
	SUBWF       buzzer_i_L0+0, 0 
L__buzzer120:
	BTFSC       STATUS+0, 0 
	GOTO        L_buzzer13
;RelogioDigital.c,69 :: 		PORTC.f1 = 1;
	BSF         PORTC+0, 1 
;RelogioDigital.c,70 :: 		delay_us(300);
	MOVLW       199
	MOVWF       R13, 0
L_buzzer14:
	DECFSZ      R13, 1, 1
	BRA         L_buzzer14
	NOP
	NOP
;RelogioDigital.c,71 :: 		PORTC.f1 = 0;
	BCF         PORTC+0, 1 
;RelogioDigital.c,72 :: 		delay_us(300);
	MOVLW       199
	MOVWF       R13, 0
L_buzzer15:
	DECFSZ      R13, 1, 1
	BRA         L_buzzer15
	NOP
	NOP
;RelogioDigital.c,73 :: 		} else {
	GOTO        L_buzzer16
L_buzzer13:
;RelogioDigital.c,74 :: 		PORTC.f1 = 0;
	BCF         PORTC+0, 1 
;RelogioDigital.c,75 :: 		delay_us(600);
	MOVLW       2
	MOVWF       R12, 0
	MOVLW       141
	MOVWF       R13, 0
L_buzzer17:
	DECFSZ      R13, 1, 1
	BRA         L_buzzer17
	DECFSZ      R12, 1, 1
	BRA         L_buzzer17
	NOP
	NOP
;RelogioDigital.c,76 :: 		}
L_buzzer16:
;RelogioDigital.c,78 :: 		leituraPotenciometro();
	CALL        _leituraPotenciometro+0, 0
;RelogioDigital.c,79 :: 		volume_level = pot / 10;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _pot+0, 0 
	MOVWF       R0 
	MOVF        _pot+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       buzzer_volume_level_L0+0 
	MOVF        R1, 0 
	MOVWF       buzzer_volume_level_L0+1 
;RelogioDigital.c,81 :: 		if (Button(&PORTB, 5, 1, 0) != 0) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       5
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_buzzer18
;RelogioDigital.c,82 :: 		PORTC.f1 = 0;
	BCF         PORTC+0, 1 
;RelogioDigital.c,83 :: 		return;
	GOTO        L_end_buzzer
;RelogioDigital.c,84 :: 		}
L_buzzer18:
;RelogioDigital.c,67 :: 		for (i = 0; i < 200; i++) {
	INFSNZ      buzzer_i_L0+0, 1 
	INCF        buzzer_i_L0+1, 1 
;RelogioDigital.c,85 :: 		}
	GOTO        L_buzzer10
L_buzzer11:
;RelogioDigital.c,86 :: 		delay_ms(100);
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       4
	MOVWF       R12, 0
	MOVLW       186
	MOVWF       R13, 0
L_buzzer19:
	DECFSZ      R13, 1, 1
	BRA         L_buzzer19
	DECFSZ      R12, 1, 1
	BRA         L_buzzer19
	DECFSZ      R11, 1, 1
	BRA         L_buzzer19
	NOP
;RelogioDigital.c,87 :: 		if (Button(&PORTB, 5, 1, 0) != 0) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       5
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_buzzer20
;RelogioDigital.c,88 :: 		PORTC.f1 = 0;
	BCF         PORTC+0, 1 
;RelogioDigital.c,89 :: 		return;
	GOTO        L_end_buzzer
;RelogioDigital.c,90 :: 		}
L_buzzer20:
;RelogioDigital.c,91 :: 		}
	GOTO        L_buzzer8
;RelogioDigital.c,92 :: 		}
L_end_buzzer:
	RETURN      0
; end of _buzzer

_incrementoHoraseMinutos:

;RelogioDigital.c,94 :: 		void incrementoHoraseMinutos() {
;RelogioDigital.c,95 :: 		minutos++;
	INCF        _minutos+0, 1 
;RelogioDigital.c,96 :: 		if (minutos == 60) {
	MOVF        _minutos+0, 0 
	XORLW       60
	BTFSS       STATUS+0, 2 
	GOTO        L_incrementoHoraseMinutos21
;RelogioDigital.c,97 :: 		minutos = 0;
	CLRF        _minutos+0 
;RelogioDigital.c,98 :: 		horas = (horas + 1) % 24;
	MOVF        _horas+0, 0 
	ADDLW       1
	MOVWF       R0 
	CLRF        R1 
	MOVLW       0
	ADDWFC      R1, 1 
	MOVLW       24
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _horas+0 
;RelogioDigital.c,99 :: 		}
L_incrementoHoraseMinutos21:
;RelogioDigital.c,101 :: 		if (alarme > 0) {
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       _alarme+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__incrementoHoraseMinutos122
	MOVF        _alarme+0, 0 
	SUBLW       0
L__incrementoHoraseMinutos122:
	BTFSC       STATUS+0, 0 
	GOTO        L_incrementoHoraseMinutos22
;RelogioDigital.c,102 :: 		h = alarme / 100;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       _h+0 
;RelogioDigital.c,103 :: 		m = alarme % 100;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _m+0 
;RelogioDigital.c,104 :: 		if (m > 0) {
	MOVF        R0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_incrementoHoraseMinutos23
;RelogioDigital.c,105 :: 		m--;
	DECF        _m+0, 1 
;RelogioDigital.c,106 :: 		} else if (h > 0) {
	GOTO        L_incrementoHoraseMinutos24
L_incrementoHoraseMinutos23:
	MOVF        _h+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_incrementoHoraseMinutos25
;RelogioDigital.c,107 :: 		h--;
	DECF        _h+0, 1 
;RelogioDigital.c,108 :: 		m = 59;
	MOVLW       59
	MOVWF       _m+0 
;RelogioDigital.c,109 :: 		}
L_incrementoHoraseMinutos25:
L_incrementoHoraseMinutos24:
;RelogioDigital.c,110 :: 		alarme = h * 100 + m;
	MOVLW       100
	MULWF       _h+0 
	MOVF        PRODL+0, 0 
	MOVWF       R0 
	MOVF        PRODH+0, 0 
	MOVWF       R1 
	MOVF        _m+0, 0 
	ADDWF       R0, 0 
	MOVWF       R2 
	MOVLW       0
	ADDWFC      R1, 0 
	MOVWF       R3 
	MOVF        R2, 0 
	MOVWF       _alarme+0 
	MOVF        R3, 0 
	MOVWF       _alarme+1 
;RelogioDigital.c,111 :: 		if (alarme == 0) flag = 1;
	MOVLW       0
	XORWF       R3, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__incrementoHoraseMinutos123
	MOVLW       0
	XORWF       R2, 0 
L__incrementoHoraseMinutos123:
	BTFSS       STATUS+0, 2 
	GOTO        L_incrementoHoraseMinutos26
	MOVLW       1
	MOVWF       _flag+0 
	MOVLW       0
	MOVWF       _flag+1 
L_incrementoHoraseMinutos26:
;RelogioDigital.c,112 :: 		}
L_incrementoHoraseMinutos22:
;RelogioDigital.c,113 :: 		txt[0] = (horas / 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVF        _horas+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+0 
;RelogioDigital.c,114 :: 		txt[1] = (horas % 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVF        _horas+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+1 
;RelogioDigital.c,115 :: 		txt[2] = ':';
	MOVLW       58
	MOVWF       _txt+2 
;RelogioDigital.c,116 :: 		txt[3] = (minutos / 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVF        _minutos+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+3 
;RelogioDigital.c,117 :: 		txt[4] = (minutos % 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVF        _minutos+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+4 
;RelogioDigital.c,118 :: 		txt[5] = '\0';
	CLRF        _txt+5 
;RelogioDigital.c,119 :: 		Lcd_Out(1, 1, txt);
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       _txt+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RelogioDigital.c,121 :: 		txt[0] = ((alarme / 100) / 10) + '0';
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       FLOC__incrementoHoraseMinutos+0 
	MOVF        R1, 0 
	MOVWF       FLOC__incrementoHoraseMinutos+1 
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FLOC__incrementoHoraseMinutos+0, 0 
	MOVWF       R0 
	MOVF        FLOC__incrementoHoraseMinutos+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+0 
;RelogioDigital.c,122 :: 		txt[1] = ((alarme / 100) % 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FLOC__incrementoHoraseMinutos+0, 0 
	MOVWF       R0 
	MOVF        FLOC__incrementoHoraseMinutos+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+1 
;RelogioDigital.c,123 :: 		txt[2] = ':';
	MOVLW       58
	MOVWF       _txt+2 
;RelogioDigital.c,124 :: 		txt[3] = ((alarme % 100) / 10) + '0';
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       FLOC__incrementoHoraseMinutos+0 
	MOVF        R1, 0 
	MOVWF       FLOC__incrementoHoraseMinutos+1 
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FLOC__incrementoHoraseMinutos+0, 0 
	MOVWF       R0 
	MOVF        FLOC__incrementoHoraseMinutos+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+3 
;RelogioDigital.c,125 :: 		txt[4] = ((alarme % 100) % 10) + '0';
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        FLOC__incrementoHoraseMinutos+0, 0 
	MOVWF       R0 
	MOVF        FLOC__incrementoHoraseMinutos+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       _txt+4 
;RelogioDigital.c,126 :: 		txt[5] = '\0';
	CLRF        _txt+5 
;RelogioDigital.c,127 :: 		Lcd_Out(2, 1, txt);
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       _txt+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RelogioDigital.c,129 :: 		if (flag) {
	MOVF        _flag+0, 0 
	IORWF       _flag+1, 0 
	BTFSC       STATUS+0, 2 
	GOTO        L_incrementoHoraseMinutos27
;RelogioDigital.c,130 :: 		buzzer();
	CALL        _buzzer+0, 0
;RelogioDigital.c,131 :: 		flag = 0;
	CLRF        _flag+0 
	CLRF        _flag+1 
;RelogioDigital.c,132 :: 		}
L_incrementoHoraseMinutos27:
;RelogioDigital.c,133 :: 		}
L_end_incrementoHoraseMinutos:
	RETURN      0
; end of _incrementoHoraseMinutos

_configAlarme:

;RelogioDigital.c,135 :: 		void configAlarme() {
;RelogioDigital.c,136 :: 		TRISA = 0b00000001;
	MOVLW       1
	MOVWF       TRISA+0 
;RelogioDigital.c,137 :: 		TRISB = 255;
	MOVLW       255
	MOVWF       TRISB+0 
;RelogioDigital.c,138 :: 		while (1) {
L_configAlarme28:
;RelogioDigital.c,139 :: 		sel_hora = alarme / 100;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       _sel_hora+0 
;RelogioDigital.c,140 :: 		sel_min = alarme % 100;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _sel_min+0 
;RelogioDigital.c,142 :: 		if (Button(&PORTB, 1, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       1
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme30
;RelogioDigital.c,143 :: 		if (sel_hora < 23 || sel_min < 59) {
	MOVLW       23
	SUBWF       _sel_hora+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme112
	MOVLW       59
	SUBWF       _sel_min+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme112
	GOTO        L_configAlarme33
L__configAlarme112:
;RelogioDigital.c,144 :: 		sel_min++;
	INCF        _sel_min+0, 1 
;RelogioDigital.c,145 :: 		if (sel_min == 60) {
	MOVF        _sel_min+0, 0 
	XORLW       60
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme34
;RelogioDigital.c,146 :: 		sel_min = 0;
	CLRF        _sel_min+0 
;RelogioDigital.c,147 :: 		sel_hora++;
	INCF        _sel_hora+0, 1 
;RelogioDigital.c,148 :: 		}
L_configAlarme34:
;RelogioDigital.c,149 :: 		alarme = sel_hora * 100 + sel_min;
	MOVLW       100
	MULWF       _sel_hora+0 
	MOVF        PRODL+0, 0 
	MOVWF       _alarme+0 
	MOVF        PRODH+0, 0 
	MOVWF       _alarme+1 
	MOVF        _sel_min+0, 0 
	ADDWF       _alarme+0, 1 
	MOVLW       0
	ADDWFC      _alarme+1, 1 
;RelogioDigital.c,150 :: 		}
L_configAlarme33:
;RelogioDigital.c,151 :: 		while (Button(&PORTB, 1, 1, 0)) delay_ms(10);
L_configAlarme35:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       1
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme36
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_configAlarme37:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme37
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme37
	NOP
	GOTO        L_configAlarme35
L_configAlarme36:
;RelogioDigital.c,152 :: 		}
L_configAlarme30:
;RelogioDigital.c,153 :: 		if (Button(&PORTB, 2, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       2
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme38
;RelogioDigital.c,154 :: 		if (sel_hora > 0 || sel_min > 1) {
	MOVF        _sel_hora+0, 0 
	SUBLW       0
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme111
	MOVF        _sel_min+0, 0 
	SUBLW       1
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme111
	GOTO        L_configAlarme41
L__configAlarme111:
;RelogioDigital.c,155 :: 		if (sel_min > 1) {
	MOVF        _sel_min+0, 0 
	SUBLW       1
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme42
;RelogioDigital.c,156 :: 		sel_min--;
	DECF        _sel_min+0, 1 
;RelogioDigital.c,157 :: 		} else {
	GOTO        L_configAlarme43
L_configAlarme42:
;RelogioDigital.c,158 :: 		sel_min = 59;
	MOVLW       59
	MOVWF       _sel_min+0 
;RelogioDigital.c,159 :: 		if (sel_hora > 0) sel_hora--;
	MOVF        _sel_hora+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme44
	DECF        _sel_hora+0, 1 
L_configAlarme44:
;RelogioDigital.c,160 :: 		}
L_configAlarme43:
;RelogioDigital.c,161 :: 		if (sel_hora == 0 && sel_min == 0) sel_min = 1;
	MOVF        _sel_hora+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme47
	MOVF        _sel_min+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme47
L__configAlarme110:
	MOVLW       1
	MOVWF       _sel_min+0 
L_configAlarme47:
;RelogioDigital.c,162 :: 		alarme = sel_hora * 100 + sel_min;
	MOVLW       100
	MULWF       _sel_hora+0 
	MOVF        PRODL+0, 0 
	MOVWF       _alarme+0 
	MOVF        PRODH+0, 0 
	MOVWF       _alarme+1 
	MOVF        _sel_min+0, 0 
	ADDWF       _alarme+0, 1 
	MOVLW       0
	ADDWFC      _alarme+1, 1 
;RelogioDigital.c,163 :: 		}
L_configAlarme41:
;RelogioDigital.c,164 :: 		while (Button(&PORTB, 2, 1, 0)) delay_ms(10);
L_configAlarme48:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       2
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme49
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_configAlarme50:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme50
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme50
	NOP
	GOTO        L_configAlarme48
L_configAlarme49:
;RelogioDigital.c,165 :: 		}
L_configAlarme38:
;RelogioDigital.c,166 :: 		if (Button(&PORTB, 3, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       3
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme51
;RelogioDigital.c,167 :: 		if (sel_hora < 23 || sel_min < 59) {
	MOVLW       23
	SUBWF       _sel_hora+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme109
	MOVLW       59
	SUBWF       _sel_min+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme109
	GOTO        L_configAlarme54
L__configAlarme109:
;RelogioDigital.c,168 :: 		if (sel_min <= 49) {
	MOVF        _sel_min+0, 0 
	SUBLW       49
	BTFSS       STATUS+0, 0 
	GOTO        L_configAlarme55
;RelogioDigital.c,169 :: 		sel_min += 10;
	MOVLW       10
	ADDWF       _sel_min+0, 1 
;RelogioDigital.c,170 :: 		if (sel_hora == 23 && sel_min > 59) sel_min = 59;
	MOVF        _sel_hora+0, 0 
	XORLW       23
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme58
	MOVF        _sel_min+0, 0 
	SUBLW       59
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme58
L__configAlarme108:
	MOVLW       59
	MOVWF       _sel_min+0 
L_configAlarme58:
;RelogioDigital.c,171 :: 		} else {
	GOTO        L_configAlarme59
L_configAlarme55:
;RelogioDigital.c,172 :: 		sel_min = (sel_min + 10) - 60;
	MOVLW       10
	ADDWF       _sel_min+0, 1 
	MOVLW       60
	SUBWF       _sel_min+0, 1 
;RelogioDigital.c,173 :: 		if (sel_hora < 23) sel_hora++;
	MOVLW       23
	SUBWF       _sel_hora+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme60
	INCF        _sel_hora+0, 1 
	GOTO        L_configAlarme61
L_configAlarme60:
;RelogioDigital.c,174 :: 		else sel_min = 59;
	MOVLW       59
	MOVWF       _sel_min+0 
L_configAlarme61:
;RelogioDigital.c,175 :: 		}
L_configAlarme59:
;RelogioDigital.c,176 :: 		if (sel_hora > 23) sel_hora = 23;
	MOVF        _sel_hora+0, 0 
	SUBLW       23
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme62
	MOVLW       23
	MOVWF       _sel_hora+0 
L_configAlarme62:
;RelogioDigital.c,177 :: 		if (sel_hora == 23 && sel_min > 59) sel_min = 59;
	MOVF        _sel_hora+0, 0 
	XORLW       23
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme65
	MOVF        _sel_min+0, 0 
	SUBLW       59
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme65
L__configAlarme107:
	MOVLW       59
	MOVWF       _sel_min+0 
L_configAlarme65:
;RelogioDigital.c,178 :: 		alarme = sel_hora * 100 + sel_min;
	MOVLW       100
	MULWF       _sel_hora+0 
	MOVF        PRODL+0, 0 
	MOVWF       _alarme+0 
	MOVF        PRODH+0, 0 
	MOVWF       _alarme+1 
	MOVF        _sel_min+0, 0 
	ADDWF       _alarme+0, 1 
	MOVLW       0
	ADDWFC      _alarme+1, 1 
;RelogioDigital.c,179 :: 		}
L_configAlarme54:
;RelogioDigital.c,180 :: 		while (Button(&PORTB, 3, 1, 0)) delay_ms(10);
L_configAlarme66:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       3
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme67
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_configAlarme68:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme68
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme68
	NOP
	GOTO        L_configAlarme66
L_configAlarme67:
;RelogioDigital.c,181 :: 		}
L_configAlarme51:
;RelogioDigital.c,182 :: 		if (Button(&PORTB, 4, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       4
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme69
;RelogioDigital.c,183 :: 		if (sel_hora > 0 || sel_min > 1) {
	MOVF        _sel_hora+0, 0 
	SUBLW       0
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme106
	MOVF        _sel_min+0, 0 
	SUBLW       1
	BTFSS       STATUS+0, 0 
	GOTO        L__configAlarme106
	GOTO        L_configAlarme72
L__configAlarme106:
;RelogioDigital.c,184 :: 		if (sel_min >= 11) {
	MOVLW       11
	SUBWF       _sel_min+0, 0 
	BTFSS       STATUS+0, 0 
	GOTO        L_configAlarme73
;RelogioDigital.c,185 :: 		sel_min -= 10;
	MOVLW       10
	SUBWF       _sel_min+0, 1 
;RelogioDigital.c,186 :: 		} else {
	GOTO        L_configAlarme74
L_configAlarme73:
;RelogioDigital.c,187 :: 		if (sel_hora > 0) {
	MOVF        _sel_hora+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_configAlarme75
;RelogioDigital.c,188 :: 		sel_min = 60 - (10 - sel_min);
	MOVF        _sel_min+0, 0 
	SUBLW       10
	MOVWF       R0 
	MOVF        R0, 0 
	SUBLW       60
	MOVWF       _sel_min+0 
;RelogioDigital.c,189 :: 		sel_hora--;
	DECF        _sel_hora+0, 1 
;RelogioDigital.c,190 :: 		} else {
	GOTO        L_configAlarme76
L_configAlarme75:
;RelogioDigital.c,191 :: 		sel_min = 1;
	MOVLW       1
	MOVWF       _sel_min+0 
;RelogioDigital.c,192 :: 		}
L_configAlarme76:
;RelogioDigital.c,193 :: 		}
L_configAlarme74:
;RelogioDigital.c,194 :: 		if (sel_hora == 0 && sel_min == 0) sel_min = 1;
	MOVF        _sel_hora+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme79
	MOVF        _sel_min+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_configAlarme79
L__configAlarme105:
	MOVLW       1
	MOVWF       _sel_min+0 
L_configAlarme79:
;RelogioDigital.c,195 :: 		alarme = sel_hora * 100 + sel_min;
	MOVLW       100
	MULWF       _sel_hora+0 
	MOVF        PRODL+0, 0 
	MOVWF       _alarme+0 
	MOVF        PRODH+0, 0 
	MOVWF       _alarme+1 
	MOVF        _sel_min+0, 0 
	ADDWF       _alarme+0, 1 
	MOVLW       0
	ADDWFC      _alarme+1, 1 
;RelogioDigital.c,196 :: 		}
L_configAlarme72:
;RelogioDigital.c,197 :: 		while (Button(&PORTB, 4, 1, 0)) delay_ms(10);
L_configAlarme80:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	MOVLW       4
	MOVWF       FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme81
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_configAlarme82:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme82
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme82
	NOP
	GOTO        L_configAlarme80
L_configAlarme81:
;RelogioDigital.c,198 :: 		}
L_configAlarme69:
;RelogioDigital.c,199 :: 		if (Button(&PORTB, 0, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme83
;RelogioDigital.c,200 :: 		while (Button(&PORTB, 0, 1, 0)) delay_ms(10);
L_configAlarme84:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_configAlarme85
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_configAlarme86:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme86
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme86
	NOP
	GOTO        L_configAlarme84
L_configAlarme85:
;RelogioDigital.c,201 :: 		PORTA = 0b00000000;
	CLRF        PORTA+0 
;RelogioDigital.c,202 :: 		TRISA = 0b00000101;
	MOVLW       5
	MOVWF       TRISA+0 
;RelogioDigital.c,203 :: 		break;
	GOTO        L_configAlarme29
;RelogioDigital.c,204 :: 		}
L_configAlarme83:
;RelogioDigital.c,206 :: 		milhar = alarme / 1000;
	MOVLW       232
	MOVWF       R4 
	MOVLW       3
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R0, 0 
	MOVWF       FLOC__configAlarme+0 
	MOVF        R1, 0 
	MOVWF       FLOC__configAlarme+1 
	MOVF        FLOC__configAlarme+0, 0 
	MOVWF       _milhar+0 
;RelogioDigital.c,207 :: 		centena = (alarme / 100) % 10;
	MOVLW       100
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _centena+0 
;RelogioDigital.c,208 :: 		dezena = (alarme / 10) % 10;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _dezena+0 
;RelogioDigital.c,209 :: 		unidade = alarme % 10;
	MOVLW       10
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVF        _alarme+0, 0 
	MOVWF       R0 
	MOVF        _alarme+1, 0 
	MOVWF       R1 
	CALL        _Div_16x16_S+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVF        R9, 0 
	MOVWF       R1 
	MOVF        R0, 0 
	MOVWF       _unidade+0 
;RelogioDigital.c,211 :: 		PORTA = 0b00000100;
	MOVLW       4
	MOVWF       PORTA+0 
;RelogioDigital.c,212 :: 		PORTD = display7seg[milhar];
	MOVLW       _display7seg+0
	ADDWF       FLOC__configAlarme+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_display7seg+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_display7seg+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTD+0
;RelogioDigital.c,213 :: 		delay_ms(1);
	MOVLW       3
	MOVWF       R12, 0
	MOVLW       151
	MOVWF       R13, 0
L_configAlarme87:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme87
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme87
	NOP
	NOP
;RelogioDigital.c,215 :: 		PORTA = 0b00001000;
	MOVLW       8
	MOVWF       PORTA+0 
;RelogioDigital.c,216 :: 		PORTD = display7seg[centena];
	MOVLW       _display7seg+0
	ADDWF       _centena+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_display7seg+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_display7seg+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTD+0
;RelogioDigital.c,217 :: 		delay_ms(1);
	MOVLW       3
	MOVWF       R12, 0
	MOVLW       151
	MOVWF       R13, 0
L_configAlarme88:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme88
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme88
	NOP
	NOP
;RelogioDigital.c,219 :: 		PORTA = 0b00010000;
	MOVLW       16
	MOVWF       PORTA+0 
;RelogioDigital.c,220 :: 		PORTD = display7seg[dezena];
	MOVLW       _display7seg+0
	ADDWF       _dezena+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_display7seg+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_display7seg+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTD+0
;RelogioDigital.c,221 :: 		delay_ms(1);
	MOVLW       3
	MOVWF       R12, 0
	MOVLW       151
	MOVWF       R13, 0
L_configAlarme89:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme89
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme89
	NOP
	NOP
;RelogioDigital.c,223 :: 		PORTA = 0b00100000;
	MOVLW       32
	MOVWF       PORTA+0 
;RelogioDigital.c,224 :: 		PORTD = display7seg[unidade];
	MOVLW       _display7seg+0
	ADDWF       _unidade+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_display7seg+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_display7seg+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTD+0
;RelogioDigital.c,225 :: 		delay_ms(1);
	MOVLW       3
	MOVWF       R12, 0
	MOVLW       151
	MOVWF       R13, 0
L_configAlarme90:
	DECFSZ      R13, 1, 1
	BRA         L_configAlarme90
	DECFSZ      R12, 1, 1
	BRA         L_configAlarme90
	NOP
	NOP
;RelogioDigital.c,226 :: 		}
	GOTO        L_configAlarme28
L_configAlarme29:
;RelogioDigital.c,227 :: 		}
L_end_configAlarme:
	RETURN      0
; end of _configAlarme

_leituraTemperatura:

;RelogioDigital.c,229 :: 		void leituraTemperatura() {
;RelogioDigital.c,230 :: 		char graus[] = {12, 18, 18, 12, 0, 0, 0, 0};
	MOVLW       12
	MOVWF       leituraTemperatura_graus_L0+0 
	MOVLW       18
	MOVWF       leituraTemperatura_graus_L0+1 
	MOVLW       18
	MOVWF       leituraTemperatura_graus_L0+2 
	MOVLW       12
	MOVWF       leituraTemperatura_graus_L0+3 
	CLRF        leituraTemperatura_graus_L0+4 
	CLRF        leituraTemperatura_graus_L0+5 
	CLRF        leituraTemperatura_graus_L0+6 
	CLRF        leituraTemperatura_graus_L0+7 
;RelogioDigital.c,231 :: 		temp = ADC_Read(2) / 2;
	MOVLW       2
	MOVWF       FARG_ADC_Read_channel+0 
	CALL        _ADC_Read+0, 0
	MOVF        R0, 0 
	MOVWF       R2 
	MOVF        R1, 0 
	MOVWF       R3 
	RRCF        R3, 1 
	RRCF        R2, 1 
	BCF         R3, 7 
	MOVF        R2, 0 
	MOVWF       _temp+0 
	MOVF        R3, 0 
	MOVWF       _temp+1 
;RelogioDigital.c,232 :: 		WordToStr(temp, txt);
	MOVF        R2, 0 
	MOVWF       FARG_WordToStr_input+0 
	MOVF        R3, 0 
	MOVWF       FARG_WordToStr_input+1 
	MOVLW       _txt+0
	MOVWF       FARG_WordToStr_output+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_WordToStr_output+1 
	CALL        _WordToStr+0, 0
;RelogioDigital.c,233 :: 		Lcd_Out(1, 9, txt);
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       _txt+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(_txt+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RelogioDigital.c,234 :: 		CustomChar(1, 14, 64, graus);
	MOVLW       1
	MOVWF       FARG_CustomChar_pos_row+0 
	MOVLW       14
	MOVWF       FARG_CustomChar_pos_char+0 
	MOVLW       64
	MOVWF       FARG_CustomChar_index+0 
	MOVLW       0
	MOVWF       FARG_CustomChar_index+1 
	MOVLW       leituraTemperatura_graus_L0+0
	MOVWF       FARG_CustomChar_character+0 
	MOVLW       hi_addr(leituraTemperatura_graus_L0+0)
	MOVWF       FARG_CustomChar_character+1 
	CALL        _CustomChar+0, 0
;RelogioDigital.c,235 :: 		Lcd_Out(1, 15, "C");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       15
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_RelogioDigital+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_RelogioDigital+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;RelogioDigital.c,236 :: 		}
L_end_leituraTemperatura:
	RETURN      0
; end of _leituraTemperatura

_acionarCooler:

;RelogioDigital.c,238 :: 		void acionarCooler() {
;RelogioDigital.c,239 :: 		unsigned char duty = 0;
	CLRF        acionarCooler_duty_L0+0 
;RelogioDigital.c,240 :: 		if (temp >= 45)
	MOVLW       128
	XORWF       _temp+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__acionarCooler127
	MOVLW       45
	SUBWF       _temp+0, 0 
L__acionarCooler127:
	BTFSS       STATUS+0, 0 
	GOTO        L_acionarCooler91
;RelogioDigital.c,241 :: 		duty = 255;
	MOVLW       255
	MOVWF       acionarCooler_duty_L0+0 
	GOTO        L_acionarCooler92
L_acionarCooler91:
;RelogioDigital.c,242 :: 		else if (temp >= 40)
	MOVLW       128
	XORWF       _temp+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__acionarCooler128
	MOVLW       40
	SUBWF       _temp+0, 0 
L__acionarCooler128:
	BTFSS       STATUS+0, 0 
	GOTO        L_acionarCooler93
;RelogioDigital.c,243 :: 		duty = 192;
	MOVLW       192
	MOVWF       acionarCooler_duty_L0+0 
	GOTO        L_acionarCooler94
L_acionarCooler93:
;RelogioDigital.c,244 :: 		else if (temp >= 35)
	MOVLW       128
	XORWF       _temp+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__acionarCooler129
	MOVLW       35
	SUBWF       _temp+0, 0 
L__acionarCooler129:
	BTFSS       STATUS+0, 0 
	GOTO        L_acionarCooler95
;RelogioDigital.c,245 :: 		duty = 128;
	MOVLW       128
	MOVWF       acionarCooler_duty_L0+0 
	GOTO        L_acionarCooler96
L_acionarCooler95:
;RelogioDigital.c,246 :: 		else if (temp >= 30)
	MOVLW       128
	XORWF       _temp+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__acionarCooler130
	MOVLW       30
	SUBWF       _temp+0, 0 
L__acionarCooler130:
	BTFSS       STATUS+0, 0 
	GOTO        L_acionarCooler97
;RelogioDigital.c,247 :: 		duty = 64;
	MOVLW       64
	MOVWF       acionarCooler_duty_L0+0 
L_acionarCooler97:
L_acionarCooler96:
L_acionarCooler94:
L_acionarCooler92:
;RelogioDigital.c,248 :: 		PWM1_Set_Duty(duty);
	MOVF        acionarCooler_duty_L0+0, 0 
	MOVWF       FARG_PWM1_Set_Duty_new_duty+0 
	CALL        _PWM1_Set_Duty+0, 0
;RelogioDigital.c,249 :: 		}
L_end_acionarCooler:
	RETURN      0
; end of _acionarCooler

_main:

;RelogioDigital.c,251 :: 		void main() {
;RelogioDigital.c,252 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;RelogioDigital.c,253 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RelogioDigital.c,254 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;RelogioDigital.c,255 :: 		PWM1_Init(5000);
	BSF         T2CON+0, 0, 0
	BCF         T2CON+0, 1, 0
	MOVLW       99
	MOVWF       PR2+0, 0
	CALL        _PWM1_Init+0, 0
;RelogioDigital.c,257 :: 		TRISA = 0b00000101;
	MOVLW       5
	MOVWF       TRISA+0 
;RelogioDigital.c,258 :: 		TRISD = 0;
	CLRF        TRISD+0 
;RelogioDigital.c,259 :: 		TRISC = 0;
	CLRF        TRISC+0 
;RelogioDigital.c,260 :: 		TRISB = 255;
	MOVLW       255
	MOVWF       TRISB+0 
;RelogioDigital.c,261 :: 		PORTA = 0b00000000;
	CLRF        PORTA+0 
;RelogioDigital.c,262 :: 		horas = 23;
	MOVLW       23
	MOVWF       _horas+0 
;RelogioDigital.c,263 :: 		minutos = 59;
	MOVLW       59
	MOVWF       _minutos+0 
;RelogioDigital.c,264 :: 		alarme = 0;
	CLRF        _alarme+0 
	CLRF        _alarme+1 
;RelogioDigital.c,265 :: 		ADCON1 = 0b00001100;
	MOVLW       12
	MOVWF       ADCON1+0 
;RelogioDigital.c,266 :: 		PORTC = 0b00100000;
	MOVLW       32
	MOVWF       PORTC+0 
;RelogioDigital.c,268 :: 		T0CON = 0b10000110;
	MOVLW       134
	MOVWF       T0CON+0 
;RelogioDigital.c,269 :: 		intcon.tmr0if = 0;
	BCF         INTCON+0, 2 
;RelogioDigital.c,271 :: 		TMR0H = 0xC2;
	MOVLW       194
	MOVWF       TMR0H+0 
;RelogioDigital.c,272 :: 		TMR0L = 0xF7;
	MOVLW       247
	MOVWF       TMR0L+0 
;RelogioDigital.c,274 :: 		PWM1_Start();
	CALL        _PWM1_Start+0, 0
;RelogioDigital.c,275 :: 		PWM1_Set_Duty(0);
	CLRF        FARG_PWM1_Set_Duty_new_duty+0 
	CALL        _PWM1_Set_Duty+0, 0
;RelogioDigital.c,277 :: 		while (1) {
L_main98:
;RelogioDigital.c,278 :: 		if (intcon.tmr0if == 1) {
	BTFSS       INTCON+0, 2 
	GOTO        L_main100
;RelogioDigital.c,279 :: 		incrementoHoraseMinutos();
	CALL        _incrementoHoraseMinutos+0, 0
;RelogioDigital.c,281 :: 		intcon.tmr0if = 0;
	BCF         INTCON+0, 2 
;RelogioDigital.c,283 :: 		TMR0H = 0xC2;
	MOVLW       194
	MOVWF       TMR0H+0 
;RelogioDigital.c,284 :: 		TMR0L = 0xF7;
	MOVLW       247
	MOVWF       TMR0L+0 
;RelogioDigital.c,285 :: 		}
L_main100:
;RelogioDigital.c,287 :: 		if (Button(&PORTB, 0, 1, 0)) {
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main101
;RelogioDigital.c,288 :: 		while (Button(&PORTB, 0, 1, 0)) {
L_main102:
	MOVLW       PORTB+0
	MOVWF       FARG_Button_port+0 
	MOVLW       hi_addr(PORTB+0)
	MOVWF       FARG_Button_port+1 
	CLRF        FARG_Button_pin+0 
	MOVLW       1
	MOVWF       FARG_Button_time_ms+0 
	CLRF        FARG_Button_active_state+0 
	CALL        _Button+0, 0
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main103
;RelogioDigital.c,289 :: 		delay_ms(10);
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_main104:
	DECFSZ      R13, 1, 1
	BRA         L_main104
	DECFSZ      R12, 1, 1
	BRA         L_main104
	NOP
;RelogioDigital.c,290 :: 		}
	GOTO        L_main102
L_main103:
;RelogioDigital.c,291 :: 		configAlarme();
	CALL        _configAlarme+0, 0
;RelogioDigital.c,292 :: 		}
L_main101:
;RelogioDigital.c,294 :: 		leituraTemperatura();
	CALL        _leituraTemperatura+0, 0
;RelogioDigital.c,296 :: 		acionarCooler();
	CALL        _acionarCooler+0, 0
;RelogioDigital.c,298 :: 		leituraPotenciometro();
	CALL        _leituraPotenciometro+0, 0
;RelogioDigital.c,299 :: 		}
	GOTO        L_main98
;RelogioDigital.c,300 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
