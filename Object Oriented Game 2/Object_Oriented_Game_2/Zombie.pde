class Zombie {
 
  PImage[] zombieHorde;
 
  PVector zombiePosition;
  PVector zombieSpeed;
  PVector zombieAcceleration;
  int zombieFrame;
  
  Zombie(){
   
    zombieHorde = new PImage[2];
    zombieHorde[0] = loadImage("zombie_walk1.png");
    zombieHorde[1] = loadImage("zombie_walk2.png");
    
    zombiePosition = new PVector(1200, random(height));
    zombieSpeed = new PVector(random(-5, -1), 0);
    zombieAcceleration = new PVector(-0.005, 0);
  }
  
  void drawZombie(){
    if (frameCount % 10 == 0) {
    zombieFrame = (zombieFrame + 1) % zombieHorde.length;
  }
    pushMatrix();
    translate(zombiePosition.x, zombiePosition.y);
    scale(-1, 1);
    image(zombieHorde[zombieFrame], 0, 0);
    popMatrix();
    
  }
  
  void zombieMove(){
    zombieSpeed.add(zombieAcceleration);
    zombiePosition.add(zombieSpeed);
  }
}
