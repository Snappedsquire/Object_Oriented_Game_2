import processing.sound.*;
SoundFile music;
SoundFile gunshot;
SoundFile zombie_arrival;

Player player;
ArrayList<Zombie> zombies;
float zombieTimer = 0;
float zombieTimerLength = 120;
float zombieHordeTimer = 0;
float zombieHordeTimerLength = 600;

void setup(){
  size(1000, 600);
  imageMode(CENTER);
  
  music = new SoundFile(this, "Zombie Garden.mp3");
  music.loop();
  gunshot = new SoundFile(this, "lmg_fire01.mp3");
  zombie_arrival = new SoundFile(this, "Roar2.wav");
  
  player = new Player();
  zombies = new ArrayList<Zombie>();
}
  void draw(){
  background(255);
  player.drawPlayer();
  player.playerMovement();
  player.shootBullets();
  
  zombieTimer +=1;
  if (zombieTimer > zombieTimerLength){ 
    zombies.add(new Zombie());
    zombieTimer = 0;
  }
  for (int i = zombies.size()-1; i >= 0; i--) {
  Zombie a = zombies.get(i);
  a.drawZombie();
  a.zombieMove();
  }
  zombieHordeTimer +=1;
  if (zombieHordeTimer > zombieHordeTimerLength){
    for (int i = 0; i < 3; i++) {
    zombies.add(new Zombie());
    zombieHordeTimer = 0;
  }
  for (int i = zombies.size()-1; i >= 0; i--) {
  Zombie a = zombies.get(i);
  a.drawZombie();
  a.zombieMove();
  zombie_arrival.play();
  }
  }
  }
  void keyPressed(){
  player.playerKeyPresses();
  
}

void keyReleased(){
  player.playerKeyReleases();
}
