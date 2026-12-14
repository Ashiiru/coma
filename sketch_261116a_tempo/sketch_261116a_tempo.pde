


import processing.serial.*;
import processing.sound.*;


Serial porta;
int[] dists = new int[5];

//SONS
SoundFile som_sensor_1;
SoundFile som_sensor_2;
SoundFile som_sensor_3;
SoundFile som_sensor_4;



//som void
SoundFile som_void;


//Som coracao

SoundFile som_sensor_cap;

SoundFile som_sensor_cap_2;

//Industrial
//SoundFile som_sensor_1_i;
//SoundFile som_sensor_2_i;
//SoundFile som_sensor_3_i;
//SoundFile som_sensor_4_i;

float new_rate = 1;

  //TIMER
   float time_interval_play_2 = 2000;
   float time_play_2 = 0;
   float time_play_start_2 = 0;
   

void setup() {
  Sound.list();
  size(1920, 1080);
  porta = new Serial(this, Serial.list()[0], 9600);
  porta.bufferUntil('\n');
  
  //SOM 1
  MultiChannel.activeChannel(2);
  som_sensor_1 = new SoundFile(this, "exp_agua.wav");
  som_sensor_1.loop();
  
  //SOM 2
  MultiChannel.activeChannel(2);
  som_sensor_2 = new SoundFile(this, "exp_grilos.wav");
  som_sensor_2.loop();
  
  //SOM 3
  MultiChannel.activeChannel(2);
  som_sensor_3 = new SoundFile(this, "exp_passaros.wav");
  som_sensor_3.loop();
  
  //SOM 4
  MultiChannel.activeChannel(2);
  som_sensor_4 = new SoundFile(this, "exp_vento.wav");
  som_sensor_4.loop();
  
  //SOM Coracao
  som_sensor_cap = new SoundFile(this, "exp_batimento_cardiaco_11_12.wav");
  
 // som_sensor_cap_2 = new SoundFile(this, "TUM_2.wav");
  
  
  //TODO REFERENCIAR OS SONS INDUSTRIAIS
  //SOM 1
  
  som_void = new SoundFile (this, "void_v2.wav");
  som_void.loop();
  
  //som_sensor_1_i = new SoundFile(this,  "exp_luz.wav");
  //som_sensor_1_i.loop();
  
//  som_sensor_2_i = new SoundFile(this,  "exp_serra.wav");
  //som_sensor_2_i.loop();
  
 // som_sensor_3_i = new SoundFile(this,  "exp_martelo.wav");
  //som_sensor_3_i.loop();
  
  //som_sensor_4_i = new SoundFile(this,  "exp_maquina.wav");
  //som_sensor_4_i.loop();
  
  
 
  
}

void serialEvent(Serial p) {
  String linha = p.readStringUntil('\n').trim();
  String[] parts = split(linha, ',');
  if (parts.length == 5) {
    for (int i = 0; i < 5; i++) {
      dists[i] = int(parts[i]);

     
    }
    println("Distâncias: " + dists[0] + ", " + dists[1] + ", " + dists[2] + ", " + dists[3] + dists[4]);
    
 
  }
}


float time_interval_play = 2000;
float time_play = 0;
float time_play_start = 0;

void draw() {
  
  time_play = millis() - time_play_start;
  float delay_cap_sensor_constrained = constrain(dists[4], 15, 40);
  float delay_cap_sensor_mapped = map(delay_cap_sensor_constrained, 15 ,20 , 1200, 800);
  float rate_cap_sensor_mapped = map(delay_cap_sensor_constrained, 15 ,40 , 1, 3);
  
  boolean constrained_greater_than_15 = false;
  
  if (delay_cap_sensor_constrained > 15){
  constrained_greater_than_15 = true;
  time_interval_play = 400;
  new_rate = 1.9;
  
  }
  if(delay_cap_sensor_constrained <= 15){
  constrained_greater_than_15 = false;
  time_interval_play = 1200;
  new_rate = 1;
  }
  
  if (time_play >= time_interval_play){
    time_play_start = millis();
    time_play = 0;
    som_sensor_cap.rate(new_rate);
    MultiChannel.activeChannel(1);
    som_sensor_cap.play();
    print("toquei");
  }
   
  //float delay_cap_sensor_mapped_2 = map(dists[4], 1 ,17 , 300, 1);

  
// time_play_2 = millis() - time_play_start_2;
  //if (time_play_2 >= time_interval_play_2){
  //  time_play_start_2 = millis();
    //time_play_2 = 0;
    //som_sensor_cap_2.play();
    //time_interval_play_2 = delay_cap_sensor_mapped_2;
    //print("toquei");
  //}

  
  background(0);
  fill(255);
  textSize(24);
  text("Sensor 1: " + dists[0] + " cm", 50, 100);
  text("Sensor 2: " + dists[1] + " cm", 50, 150);
  text("Sensor 3: " + dists[2] + " cm", 50, 200);
  text("Sensor 4: " + dists[3] + " cm", 50, 250);
  text("Sensor Capacitivo: " + dists[4], 50, 300);
  text("Sensor Capacitivo Mapped delay: " + time_interval_play, 50, 350);
  text("Sensor Capacitivo Constrained: " + delay_cap_sensor_constrained, 50, 400);
  
  
  //VOLUME NATUREZA 
  float volume_som_1 = map(dists[0], 200, 1, 1.0, 0.001);
  float volume_som_2 = map(dists[1], 200, 1, 1.0, 0.001);
  float volume_som_3 = map(dists[2], 200, 1, 1.0, 0.001);
  float volume_som_4 = map(dists[3], 200, 1, 1.0, 0.001);
  
  
  //VOLUME INDUSTRIAL
  float volume_som_void = map(dists[0], 1 , 200, 1.0, 0.001);
  float volume_som_void_1 = map(dists[1], 1 , 200, 1.0, 0.001);
  float volume_som_void_2 = map(dists[2], 1 , 200, 1.0, 0.001);
  float volume_som_void_3 = map(dists[3], 1 , 200, 1.0, 0.001);
  
  //CONSTRAIN PORQUE O SOM TEM DE SER UM VALOR DE 0 a 1
   volume_som_1 = constrain(volume_som_1, 0, 1); //AGUA
   volume_som_2 = constrain(volume_som_2, 0, 1); //GRILOS 
   volume_som_3 = constrain(volume_som_3, 0, 1); //LIMPAR PASSAROS RUIDO
   volume_som_4 = constrain(volume_som_4, 0, 1); //BAIXAR VOLUME DA AGUA 
   
   volume_som_void = constrain(volume_som_void, 0, 1);
   volume_som_void_1 = constrain(volume_som_void, 0, 1);
   volume_som_void_2 = constrain(volume_som_void, 0, 1);
   volume_som_void_3 = constrain(volume_som_void, 0, 1);
   
   
   som_sensor_1.amp(volume_som_1);
   som_sensor_2.amp(volume_som_2);
   som_sensor_3.amp(volume_som_3);
   som_sensor_4.amp(volume_som_4);
   
   
   som_void.amp(volume_som_void);
   som_void.amp(volume_som_void_1);
   som_void.amp(volume_som_void_2);
   som_void.amp(volume_som_void_3);
   
   som_sensor_cap.amp(1);
  // som_sensor_cap_2.amp(5);
  
 
  
   //Func para os channels 
   //https://processing.org/reference/libraries/sound/MultiChannel_availableChannels_.html
   //print(MultiChannel.availableChannels());
  //SOM
  
  
  
}  
