const int trigPin = 11;
int analogPin = A0;
int valor_toque= 0;

int capSensePin = 12;
class US {
  int trigPin;
  int echoPin;
  float distSuave;
  float alpha ;//mais baixo mais suave
  int maxPasso; //maximo de centimetros que muda por update
  bool inicializado;
public:
  int distancia;

  US(int trig, int echo, float fatorSuavizacao = 0.2f, int passoMaximo = 0) {
    trigPin = trig;
    echoPin = echo;
    alpha = fatorSuavizacao;
    maxPasso = passoMaximo;
    distSuave = 0.0f;
    distancia = 0;
    inicializado = false;
    pinMode(trigPin, OUTPUT);
    pinMode(echoPin, INPUT);
  
  }

  void update() {
    digitalWrite(trigPin, LOW);
    delayMicroseconds(2);
    digitalWrite(trigPin, HIGH);
    delayMicroseconds(10);
    digitalWrite(trigPin, LOW);

    long duracao = pulseIn(echoPin, HIGH, 25000);
    if (duracao <= 0){
      return;
    }

    int leituraAtual = duracao /58;

    if (!inicializado) {
      distSuave = leituraAtual;
      distancia = leituraAtual;
      inicializado = true;
      return;
    }

    float alvo = distSuave + alpha * (leituraAtual - distSuave);

    if (maxPasso > 0) {
      float diferenca = alvo - distSuave;
      if (diferenca > maxPasso){
        alvo = distSuave + maxPasso;
      } else if (diferenca < -maxPasso){
        alvo = distSuave - maxPasso;
      }
    }
    distSuave = alvo;
    distancia = (int)round(distSuave);
  }
};

US sensor1(2, 3, 0.2f, 8);
US sensor2(4, 5, 0.2f, 8);
US sensor3(6, 7, 0.2f, 8);
US sensor4(8, 9, 0.2f, 8);

void setup() {

  Serial.begin(9600);
}






// sensor capacitivo

int readCapacitivePin(int pinToMeasure) {
  volatile uint8_t* port;
  volatile uint8_t* ddr;
  volatile uint8_t* pin;
  byte bitmask;

  if ((pinToMeasure >= 0) && (pinToMeasure <= 7)) {
    port = &PORTD;
    ddr = &DDRD;
    bitmask = 1 << pinToMeasure;
    pin = &PIND;
  }
  if ((pinToMeasure > 7) && (pinToMeasure <= 13)) {
    port = &PORTB;
    ddr = &DDRB;
    bitmask = 1 << (pinToMeasure - 8);
    pin = &PINB;
  }
  if ((pinToMeasure > 13) && (pinToMeasure <= 19)) {
    port = &PORTC;
    ddr = &DDRC;
    bitmask = 1 << (pinToMeasure - 14); // Fixed minor offset bug (A0 is pin 14)
    pin = &PINC;
  }

  // Discharge the pin first by setting it low and output
  *port &= ~(bitmask);
  *ddr  |= bitmask;
  delay(1);

  // Make the pin an input WITH the internal pull-up turned ON
  *ddr &= ~(bitmask);
  *port |= bitmask; // <-- THIS LINE FIXES IT FOR A SINGLE WIRE

  // Now see how long it takes the pin to get pulled up
  int cycles = 16000;
  for (int i = 0; i < cycles; i++) {
    if (*pin & bitmask) {
      cycles = i;
      break;
    }
  }

  // Discharge the pin again by setting it low and output
  *port &= ~(bitmask);
  *ddr  |= bitmask;

  return cycles;
}





void loop() {
  sensor1.update();
  sensor2.update();
  sensor3.update();
  sensor4.update();


  Serial.print(sensor1.distancia);
  Serial.print(",");
  Serial.print(sensor2.distancia);
  Serial.print(",");
  Serial.print(sensor3.distancia);
  Serial.print(",");
  Serial.print(sensor4.distancia);
  Serial.print(",");
  Serial.println(readCapacitivePin(capSensePin));
  
}   

//https://forum.arduino.cc/t/ultrasonic-sensor-averaging/1156144