import net.beadsproject.beads.analysis.*;
import net.beadsproject.beads.analysis.featureextractors.*;
import net.beadsproject.beads.analysis.segmenters.*;
import net.beadsproject.beads.core.*;
import net.beadsproject.beads.core.io.*;
import net.beadsproject.beads.data.audiofile.*;
import net.beadsproject.beads.data.*;
import net.beadsproject.beads.data.buffers.*;
import net.beadsproject.beads.events.*;
import net.beadsproject.beads.ugens.*;
import org.jaudiolibs.beads.*;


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


//Industrial
//SoundFile som_sensor_1_i;
//SoundFile som_sensor_2_i;
//SoundFile som_sensor_3_i;
//SoundFile som_sensor_4_i;

void setup() {
  
  size(400, 300);
  porta = new Serial(this, Serial.list()[0], 9600);
  porta.bufferUntil('\n');
  
  //SOM 1
  som_sensor_1 = new SoundFile(this, "exp_agua.wav");
  som_sensor_1.loop();
  
  //SOM 2
  som_sensor_2 = new SoundFile(this, "exp_grilos.wav");
  som_sensor_2.loop();
  
  //SOM 3
  som_sensor_3 = new SoundFile(this, "exp_passaros.wav");
  som_sensor_3.loop();
  
  //SOM 4
  som_sensor_4 = new SoundFile(this, "exp_vento.wav");
  som_sensor_4.loop();
  
  //SOM Coracao
  som_sensor_cap = new SoundFile(this, "TUM.wav");
  som_sensor_cap.loop();
  
  //TODO REFERENCIAR OS SONS INDUSTRIAIS
  //SOM 1
  
  som_void = new SoundFile (this, "void.wav");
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

void draw() {
  
  
  background(0);
  fill(255);
  textSize(24);
  text("Sensor 1: " + dists[0] + " cm", 50, 100);
  text("Sensor 2: " + dists[1] + " cm", 50, 150);
  text("Sensor 3: " + dists[2] + " cm", 50, 200);
  text("Sensor 4: " + dists[3] + " cm", 50, 250);
  text("Sensor Capacitivo: " + dists[4], 50, 300);

  
  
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
   volume_som_1 = constrain(volume_som_1, 0.0, 1);
   volume_som_2 = constrain(volume_som_2, 0.0, 1);
   volume_som_3 = constrain(volume_som_3, 0.0, 1);
   volume_som_4 = constrain(volume_som_4, 0.0, 1);
   
   volume_som_void = constrain(volume_som_void, 1, 0);
   volume_som_void_1 = constrain(volume_som_void, 1, 0);
   volume_som_void_2 = constrain(volume_som_void, 1, 0);
   volume_som_void_3 = constrain(volume_som_void, 1, 0);
   
   
   som_sensor_1.amp(volume_som_1);
   som_sensor_2.amp(volume_som_2);
   som_sensor_3.amp(volume_som_3);
   som_sensor_4.amp(volume_som_4);
   
   
   som_void.amp(volume_som_void);
   som_void.amp(volume_som_void_1);
   som_void.amp(volume_som_void_2);
   som_void.amp(volume_som_void_3);
   
   som_sensor_cap.amp(5);
   
   float cap_sensor_rate = map(dists[4], 1, 17, 1, 4);
   
   
   
   som_sensor_cap.rate(cap_sensor_rate);
   //som_sensor_cap.rate(cap_sensor_rate);
 
   
   //Func para os channels 
   //https://processing.org/reference/libraries/sound/MultiChannel_availableChannels_.html
   //print(MultiChannel.availableChannels());
  //SOM
  
  
  
}  
