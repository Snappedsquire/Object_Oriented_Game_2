ArrayList<Bullet> bullets;
  
class Player {
  PImage player;
  PImage gun;
  

  
  PVector playerPosition;
  PVector playerSpeed;
  
  boolean goUp = false;
  boolean goDown = false;
  
  Player() {
    bullets = new ArrayList<Bullet>();
    playerPosition = new PVector(100, height/2);
    playerSpeed = new PVector(0,10);
    
    player = loadImage ("adventurer_hold1.png");
    gun = loadImage ("tabanca.png");
    
    
  }
  
  void drawPlayer(){
    image(player, playerPosition.x, playerPosition.y);
    pushMatrix();
    translate(playerPosition.x, playerPosition.y);
    scale(-1,1);
    image(gun, -40, 10, gun.width/2.5, gun.height/2.5);
    popMatrix();
    
}

void shootBullets() {
  for (int i = bullets.size()-1; i >= 0; i--) {
    Bullet a = bullets.get(i);
    a.bulletMove();
    a.drawBullet();
  }
}

void playerMovement(){
  if (goUp == true){
    playerPosition.sub(playerSpeed);
}
  if (goDown == true){
  playerPosition.add(playerSpeed);
}
}
void playerKeyPresses(){
 if (key == 'w'){
   goUp = true;
 }
 if (key == 's'){
   goDown = true;
 }
  if (key == ' '){
    bullets.add(new Bullet(playerPosition.x + 60, playerPosition.y + 5));
    gunshot.play();
  }
}
void playerKeyReleases() {
  if (key == 'w') {  
    goUp = false;  
  } 
  if (key == 's') {  
    goDown = false;  
  } 
}
}
