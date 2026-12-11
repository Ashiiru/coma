


import processing.serial.*;
import processing.sound.*;


Serial porta;
int[] dists = new int[5];

//SONS




//som void



//Som coracao

SoundFile som_sensor_cap;



//Industrial
//SoundFile som_sensor_1_i;
//SoundFile som_sensor_2_i;
//SoundFile som_sensor_3_i;
//SoundFile som_sensor_4_i;


  //TIMER


void setup() {
  
  size(1920, 1080);
  porta = new Serial(this, Serial.list()[0], 9600);
  porta.bufferUntil('\n');
  

  
  //SOM Coracao
  som_sensor_cap = new SoundFile(this, "exp_grilos.wav");
  
 // som_sensor_cap_2 = new SoundFile(this, "TUM_2.wav");
  
  
  //TODO REFERENCIAR OS SONS INDUSTRIAIS
  //SOM 1
  

  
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
  float delay_cap_sensor_mapped = map(dists[4], 1 ,17 , 1000, 1);
  float rate_cap_sensor_mapped = map(dists[4], 1 ,17 , 1, 3);
  
  if (time_play >= time_interval_play){
    time_play_start = millis();
    time_play = 0;
    som_sensor_cap.rate(rate_cap_sensor_mapped);
    som_sensor_cap.play();
    time_interval_play = delay_cap_sensor_mapped;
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
  

   som_sensor_cap.amp(1);
   //som_sensor_cap.amp(1);
  // som_sensor_cap_2.amp(5);
  
 
  
   //Func para os channels 
   //https://processing.org/reference/libraries/sound/MultiChannel_availableChannels_.html
   //print(MultiChannel.availableChannels());
  //SOM
  
  
  
}  
