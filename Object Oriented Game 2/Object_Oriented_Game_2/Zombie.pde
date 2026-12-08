//creatubg zombie class
class Zombie {
  //creating zombie image array
  PImage[] zombieHorde;
  //creating zombie PVectors
  PVector zombiePosition;
  PVector zombieSpeed;
  PVector zombieAcceleration;
  //setting integer for zombie animation
  int zombieFrame;
  //creating zombie constructor
  Zombie(){
   //loading zombie image array
    zombieHorde = new PImage[2];
    zombieHorde[0] = loadImage("zombie_walk1.png");
    zombieHorde[1] = loadImage("zombie_walk2.png");
    //setting zombie position, speed, and acceleration
    zombiePosition = new PVector(1200, random(height));
    zombieSpeed = new PVector(random(-5, -1), 0);
    zombieAcceleration = new PVector(-0.005, 0);
  }
  //drawing zombie
  void drawZombie(){
    //setting zombie animation
    if (frameCount % 10 == 0) {
    zombieFrame = (zombieFrame + 1) % zombieHorde.length;
  }
    //flipping zombie image
    pushMatrix();
    translate(zombiePosition.x, zombiePosition.y);
    scale(-1, 1);
    image(zombieHorde[zombieFrame], 0, 0);
    popMatrix();
    
  }
  //setting zombie to move
  void zombieMove(){
    zombieSpeed.add(zombieAcceleration);
    zombiePosition.add(zombieSpeed);
  }
}
