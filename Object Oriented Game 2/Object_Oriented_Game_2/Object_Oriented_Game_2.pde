import processing.sound.*;
SoundFile music;

void setup(){
  size(1000, 600);
  imageMode(CENTER);
  music = new SoundFile(this, "Zombie Garden.mp3");
  music.loop();
  
}
  void draw(){
  background(255);
  
  }
  
  void keyPressed(){
  
  
}

void keyReleased(){
  
}
