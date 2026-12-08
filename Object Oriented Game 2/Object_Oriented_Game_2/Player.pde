//declaring bullet array list
ArrayList<Bullet> bullets;
//creating player class
class Player {
  //calling player and gun images
  PImage player;
  PImage gun;
//creating player PVectors  
  PVector playerPosition;
  PVector playerSpeed;
  //setting booleans for movement
  boolean goUp = false;
  boolean goDown = false;
  //creating player constructor
  Player() {
    //calling bullet array list
    bullets = new ArrayList<Bullet>();
    //setting player position and speed
    playerPosition = new PVector(100, height/2);
    playerSpeed = new PVector(0,10);
    //loading player and gun image
    player = loadImage ("adventurer_hold1.png");
    gun = loadImage ("tabanca.png");    
  }
  //drawing the player and gun
  void drawPlayer(){
    image(player, playerPosition.x, playerPosition.y);
    //flipping gun image
    pushMatrix();
    translate(playerPosition.x, playerPosition.y);
    scale(-1,1);
    image(gun, -40, 10, gun.width/2.5, gun.height/2.5);
    popMatrix();    
}
  //setting gun to fire bullets
  void shootBullets() {
    for (int i = bullets.size()-1; i >= 0; i--) {
      Bullet a = bullets.get(i);
      a.bulletMove();
      a.drawBullet();
    }
}
  //setting when player moves
  void playerMovement(){
    if (goUp == true){
      playerPosition.sub(playerSpeed);
}
    if (goDown == true){
    playerPosition.add(playerSpeed);
}
}
  //setting player movement and gun controls
  void playerKeyPresses(){
   if (key == 'w'){
     goUp = true;
 }
   if (key == 's'){
     goDown = true;
 }
    if (key == ' '){
      bullets.add(new Bullet(playerPosition.x + 60, playerPosition.y + 5));
      //playing gunshot sound effect
      gunshot.play();
  }
}
  //setting player movement releases
  void playerKeyReleases() {
    if (key == 'w') {  
      goUp = false;  
  } 
    if (key == 's') {  
      goDown = false;  
  } 
}
}
