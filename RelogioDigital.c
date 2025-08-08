const unsigned char display7seg[10] = {
     0b00111111,
     0b00000110,
     0b01011011,
     0b01001111,
     0b01100110,
     0b01101101,
     0b01111101,
     0b00000111,
     0b01111111,
     0b01101111
};

sbit LCD_RS at RE2_bit;
sbit LCD_EN at RE1_bit;
sbit LCD_D4 at RD4_bit;
sbit LCD_D5 at RD5_bit;
sbit LCD_D6 at RD6_bit;
sbit LCD_D7 at RD7_bit;

sbit LCD_RS_Direction at TRISE2_bit;
sbit LCD_EN_Direction at TRISE1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;

char txt[8];
unsigned char horas, h;
unsigned char minutos, m;
int i, alarme, flag, pot, temp;
unsigned char milhar, centena, dezena, unidade;
unsigned char sel_min, sel_hora, sobra, falta;

void CustomChar(char pos_row, char pos_char, int index, char character[]) {
     char i;
     Lcd_Cmd(index);
     for (i = 0; i <= 7; i++)
          Lcd_Chr_CP(character[i]);
     Lcd_Cmd(_LCD_RETURN_HOME);
     Lcd_Chr(pos_row, pos_char, 0);
}

void leituraPotenciometro() {
     const unsigned char valores[] = {128, 192, 224, 240, 248, 252, 254};
     pot = ADC_Read(0);

     if (pot == 0) {
          PORTD = 0;
     } else if (pot == 1023) {
          PORTD = 255;
     } else {
          int i = (pot - 1) / 146;
          if (i > 6) i = 6;
          PORTD = valores[i];
     }
}

void buzzer() {
     int i, volume_level;
     TRISC.f1 = 0;

     leituraPotenciometro();
     volume_level = pot / 10;

     while (1) {
          for (i = 0; i < 200; i++) {
               if (i < volume_level) {
                    PORTC.f1 = 1;
                    delay_us(300);
                    PORTC.f1 = 0;
                    delay_us(300);
               } else {
                    PORTC.f1 = 0;
                    delay_us(600);
               }

               leituraPotenciometro();
               volume_level = pot / 10;

               if (Button(&PORTB, 5, 1, 0) != 0) {
                    PORTC.f1 = 0;
                    return;
               }
          }
          delay_ms(100);
          if (Button(&PORTB, 5, 1, 0) != 0) {
               PORTC.f1 = 0;
               return;
          }
     }
}

void incrementoHoraseMinutos() {
     minutos++;
     if (minutos == 60) {
          minutos = 0;
          horas = (horas + 1) % 24;
     }

     if (alarme > 0) {
          h = alarme / 100;
          m = alarme % 100;
          if (m > 0) {
               m--;
          } else if (h > 0) {
               h--;
               m = 59;
          }
          alarme = h * 100 + m;
          if (alarme == 0) flag = 1;
     }
     txt[0] = (horas / 10) + '0';
     txt[1] = (horas % 10) + '0';
     txt[2] = ':';
     txt[3] = (minutos / 10) + '0';
     txt[4] = (minutos % 10) + '0';
     txt[5] = '\0';
     Lcd_Out(1, 1, txt);

     txt[0] = ((alarme / 100) / 10) + '0';
     txt[1] = ((alarme / 100) % 10) + '0';
     txt[2] = ':';
     txt[3] = ((alarme % 100) / 10) + '0';
     txt[4] = ((alarme % 100) % 10) + '0';
     txt[5] = '\0';
     Lcd_Out(2, 1, txt);

     if (flag) {
          buzzer();
          flag = 0;
     }
}

void configAlarme() {
     TRISA = 0b00000001;
     TRISB = 255;
     while (1) {
          sel_hora = alarme / 100;
          sel_min = alarme % 100;

          if (Button(&PORTB, 1, 1, 0)) {
               if (sel_hora < 23 || sel_min < 59) {
                    sel_min++;
                    if (sel_min == 60) {
                         sel_min = 0;
                         sel_hora++;
                    }
                    alarme = sel_hora * 100 + sel_min;
               }
               while (Button(&PORTB, 1, 1, 0)) delay_ms(10);
          }
          if (Button(&PORTB, 2, 1, 0)) {
               if (sel_hora > 0 || sel_min > 1) {
                    if (sel_min > 1) {
                         sel_min--;
                    } else {
                         sel_min = 59;
                         if (sel_hora > 0) sel_hora--;
                    }
                    if (sel_hora == 0 && sel_min == 0) sel_min = 1;
                    alarme = sel_hora * 100 + sel_min;
               }
               while (Button(&PORTB, 2, 1, 0)) delay_ms(10);
          }
          if (Button(&PORTB, 3, 1, 0)) {
               if (sel_hora < 23 || sel_min < 59) {
                    if (sel_min <= 49) {
                         sel_min += 10;
                         if (sel_hora == 23 && sel_min > 59) sel_min = 59;
                    } else {
                         sel_min = (sel_min + 10) - 60;
                         if (sel_hora < 23) sel_hora++;
                         else sel_min = 59;
                    }
                    if (sel_hora > 23) sel_hora = 23;
                    if (sel_hora == 23 && sel_min > 59) sel_min = 59;
                    alarme = sel_hora * 100 + sel_min;
               }
               while (Button(&PORTB, 3, 1, 0)) delay_ms(10);
          }
          if (Button(&PORTB, 4, 1, 0)) {
               if (sel_hora > 0 || sel_min > 1) {
                    if (sel_min >= 11) {
                         sel_min -= 10;
                    } else {
                         if (sel_hora > 0) {
                              sel_min = 60 - (10 - sel_min);
                              sel_hora--;
                         } else {
                              sel_min = 1;
                         }
                    }
                    if (sel_hora == 0 && sel_min == 0) sel_min = 1;
                    alarme = sel_hora * 100 + sel_min;
               }
               while (Button(&PORTB, 4, 1, 0)) delay_ms(10);
          }
          if (Button(&PORTB, 0, 1, 0)) {
               while (Button(&PORTB, 0, 1, 0)) delay_ms(10);
               PORTA = 0b00000000;
               TRISA = 0b00000101;
               break;
          }

          milhar = alarme / 1000;
          centena = (alarme / 100) % 10;
          dezena = (alarme / 10) % 10;
          unidade = alarme % 10;

          PORTA = 0b00000100;
          PORTD = display7seg[milhar];
          delay_ms(1);

          PORTA = 0b00001000;
          PORTD = display7seg[centena];
          delay_ms(1);

          PORTA = 0b00010000;
          PORTD = display7seg[dezena];
          delay_ms(1);

          PORTA = 0b00100000;
          PORTD = display7seg[unidade];
          delay_ms(1);
     }
}

void leituraTemperatura() {
     char graus[] = {12, 18, 18, 12, 0, 0, 0, 0};
     temp = ADC_Read(2) / 2;
     WordToStr(temp, txt);
     Lcd_Out(1, 9, txt);
     CustomChar(1, 14, 64, graus);
     Lcd_Out(1, 15, "C");
}

void acionarCooler() {
     unsigned char duty = 0;
     if (temp >= 45)
          duty = 255;
     else if (temp >= 40)
          duty = 192;
     else if (temp >= 35)
          duty = 128;
     else if (temp >= 30)
          duty = 64;
     PWM1_Set_Duty(duty);
}

void main() {
     Lcd_Init();
     Lcd_Cmd(_LCD_CLEAR);
     Lcd_Cmd(_LCD_CURSOR_OFF);
     PWM1_Init(5000);

     TRISA = 0b00000101;
     TRISD = 0;
     TRISC = 0;
     TRISB = 255;
     PORTA = 0b00000000;
     horas = 23;
     minutos = 59;
     alarme = 0;
     ADCON1 = 0b00001100;
     PORTC = 0b00100000;

     T0CON = 0b10000110;
     intcon.tmr0if = 0;

     TMR0H = 0xC2;
     TMR0L = 0xF7;

     PWM1_Start();
     PWM1_Set_Duty(0);

     while (1) {
          if (intcon.tmr0if == 1) {
               incrementoHoraseMinutos();

               intcon.tmr0if = 0;

               TMR0H = 0xC2;
               TMR0L = 0xF7;
          }

          if (Button(&PORTB, 0, 1, 0)) {
               while (Button(&PORTB, 0, 1, 0)) {
                    delay_ms(10);
               }
               configAlarme();
          }

          leituraTemperatura();

          acionarCooler();

          leituraPotenciometro();
     }
}