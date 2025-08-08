# ⏰ Sistema de Relógio com Alarme e Controle de Ventilador — PIC18F4550

Este projeto é o trabalho final da disciplina de **Microcontroladores** e consiste em um sistema de relógio digital com alarme e controle de ventilador baseado na temperatura ambiente. Todo o desenvolvimento foi feito em **mikroC PRO for PIC**, utilizando o microcontrolador **PIC18F4550**, com simulação no **PICSim Lab**.

## 🛠 Funcionalidades

- ⏱️ Relógio com contagem de horas e minutos.
- ⏰ Alarme configurável com tempo regressivo.
- 🔊 Buzzer com controle de volume via potenciômetro.
- 🌡️ Leitura de temperatura com sensor analógico.
- 🌬️ Acionamento automático de um cooler proporcional à temperatura.
- 📟 Interface com LCD 16x2 e display de 7 segmentos para exibição.

## 📦 Componentes utilizados

- PIC18F4550
- Display LCD 16x2
- Display de 7 segmentos (4 dígitos)
- Sensor de temperatura analógico
- Potenciômetro
- Cooler (simulado por PWM)
- Buzzer (simulado por LED ou buzzer no PICSim Lab)
- Botões para configuração

## 💻 Como executar

### 1. Instalar o [PICSim Lab](https://sourceforge.net/projects/picsimlab/)

Certifique-se de ter o PICSim Lab instalado em sua máquina para simular o circuito.

### 2. Abrir o circuito

- Abra o circuito correspondente ao projeto no PICSim Lab.
- Certifique-se de que os pinos estejam corretamente configurados conforme o código:
  - LCD: D4–D7 em RD4–RD7, RS e EN em RE2 e RE1.
  - Buzzer: RC1
  - PWM para cooler: RC2
  - Potenciômetro: AN0
  - Temperatura: AN2
  - Botões: PORTB

### 3. Compilar o código

- Abra o arquivo `.c` no **mikroC PRO for PIC**.
- Compile e gere o arquivo `.hex`.

### 4. Carregar o código no PICSim Lab

- No PICSim Lab, carregue o `.hex` compilado no microcontrolador.
- Execute a simulação.

## 🖱️ Controles

- **RB0**: Acessar/confirmar configuração do alarme.
- **RB1/RB2**: Aumentar/diminuir minutos do alarme.
- **RB3/RB4**: Aumentar/diminuir em 10 minutos.
- **RB5**: Desligar o alarme quando ativo.

## 👨‍💻 Autores

**Andressa Lopes e Hugo César**  
Disciplina de Microcontroladores — Engenharia de Computação  
IFMG — Campus Bambuí
