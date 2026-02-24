const int pinBoton = 2;  // Entrada (botón)
const int pinLED = 13;   // Salida (LED integrado en Arduino Uno)

void setup() {
  pinMode(pinBoton, INPUT_PULLUP);  // Habilita pull-up interno
  pinMode(pinLED, OUTPUT);          // Configura LED como salida
}

void loop() {
  // 1) Entrada
  bool lectura = digitalRead(pinBoton);

  // 2) Lógica (con INPUT_PULLUP: LOW = presionado)
  if (lectura == LOW) {
    // 3) Salida
    digitalWrite(pinLED, HIGH);  // Enciende LED
  } else {
    digitalWrite(pinLED, LOW);   // Apaga LED
  }
}
