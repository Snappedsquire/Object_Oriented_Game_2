import processing.sound.*;
SoundFile music;
SoundFile gunshot;
Player player;
void setup(){
  size(1000, 600);
  imageMode(CENTER);
  music = new SoundFile(this, "Zombie Garden.mp3");
  music.loop();
  gunshot = new SoundFile (this, "lmg_fire01.mp3");
  player = new Player();
}
  void draw(){
  background(255);
  player.drawPlayer();
  player.playerMovement();
  player.shootBullets();
  }
  
  void keyPressed(){
  player.playerKeyPresses();
  
}

void keyReleased(){
  player.playerKeyReleases();
}
