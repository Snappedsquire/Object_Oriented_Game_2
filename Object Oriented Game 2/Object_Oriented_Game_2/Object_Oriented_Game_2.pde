//zombie and player art from https://kenney.nl/assets/platformer-characters
//gun art from https://opengameart.org/content/2d-pixel-weapons-0
//gunshot sound effect from https://opengameart.org/content/light-machine-gun
//music from https://opengameart.org/content/zombie-garden
//zombie arrival sound effect from https://pixabay.com/sound-effects/horror-zombie-voice-growl-477834/
//zombie death sound effect from https://opengameart.org/content/6-zombie-sounds
//bullet art from https://opengameart.org/content/gun-and-bullet
//game over and try again sound effects from https://opengameart.org/content/announcer-voice-pack-general-phrases-female

//importing sound library
import processing.sound.*;

//adding all sounds
SoundFile music;
SoundFile gunshot;
SoundFile zombie_arrival;
SoundFile zombie_death;
SoundFile game_end;
SoundFile try_again;

//declaring the player class
Player player;

//declaring the zombie arraylist
ArrayList<Zombie> zombies;

//creating various timer floats
float zombieTimer = 0;
float zombieTimerLength = 120;
float zombieHordeTimer = 0;
float zombieHordeTimerLength = 600;
float tryAgainTimer = 0;
float tryAgainTimerLength = 120;

//creating booleans for sound effects
boolean endGame = false;
boolean gameEndSoundPlayed = false;
boolean tryAgainPlayed = false;

void setup(){
  // setting size and image mode
  size(1000, 600);
  imageMode(CENTER);
  
  //declaring music and sound effects
  music = new SoundFile(this, "Zombie Garden.mp3");
  gunshot = new SoundFile(this, "lmg_fire01.mp3");
  zombie_arrival = new SoundFile(this, "Roar2.wav");
  zombie_death = new SoundFile(this, "zombie_death.mp3");
  game_end = new SoundFile(this, "game_over.wav");
  try_again = new SoundFile(this, "try_again.wav");
  //playing music on a loop
  music.loop();
  
  //declaring player class and zombie arraylist
  player = new Player();
  zombies = new ArrayList<Zombie>();
}
  void draw(){
  background(255);
  
  //setting end game state
  if (endGame == true){
    background(0);
    //clearing zombie arraylist
    zombies.clear();
    //clearing zombie arraylist
    bullets.clear();
    //stopping music
    music.stop();   
    //making game over text
    textSize(200);
    text("GAME OVER", 0, height/2);
    //making try again text
    textSize(50);
    text("TRY AGAIN", width/2 - 100, height/2 +100);
    //setting end game sound to be played
    if (gameEndSoundPlayed == false){
      game_end.play();
      gameEndSoundPlayed = true;
    }    
    //setting try again sound to be played
    tryAgainTimer +=1;
    if (tryAgainTimer > tryAgainTimerLength){
      if (tryAgainPlayed == false){
        try_again.play();
        tryAgainPlayed = true;
      }
        tryAgainTimer = 0;
    }
    //setting game reset 
    if (mousePressed){
      endGame = false;
      gameEndSoundPlayed = false;
      tryAgainPlayed = false;
      music.loop();
    }
  }
  //when end game state is inactive
  else{   
  //drawing player and bullets
  player.drawPlayer();
  player.playerMovement();
  player.shootBullets();
  
  //setting zombie spawn timer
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
  
  //setting zombie horde spawn timer
  zombieHordeTimer +=1;
  if (zombieHordeTimer > zombieHordeTimerLength){
    for (int i = 0; i < 3; i++) {
    zombies.add(new Zombie());
    zombieHordeTimer = 0;
  }  
  //setting zombie horde arrival sound to play
  for (int i = zombies.size()-1; i >= 0; i--) {
  zombie_arrival.play();
  }
  }
  
  //setting zombies to trigger end game state
  for (int i = 0; i < zombies.size(); i++) {
    Zombie z = zombies.get(i);
  if (z.zombiePosition.x < 100) {
    endGame = true;
  }
  }
  
  //calling function to check collisions
  checkCollisions();
  }
  }
  
  //constructing the check collisions function
  void checkCollisions(){
    for (int i = zombies.size()-1; i >= 0; i--) {
    Zombie z = zombies.get(i);

    for (int j = bullets.size()-1; j >= 0; j--) {
      Bullet b = bullets.get(j);
      
      //setting dist function to detect distance
      if (dist(b.bulletPosition.x, b.bulletPosition.y, z.zombiePosition.x, z.zombiePosition.y) <= 50) {
        zombies.remove(i);
        bullets.remove(j);
        //setting zombie death sound to play
        zombie_death.play();       
      }
    }
  }
}
  void keyPressed(){
  //calling player movement keys
  if (endGame == false){
  player.playerKeyPresses();  
  }
}

void keyReleased(){
  //calling player movement key releases
  if(endGame == false){
  player.playerKeyReleases();
  }
}
