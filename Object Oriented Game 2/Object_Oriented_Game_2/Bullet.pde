//creating bullet class
class Bullet {
  //calling bullet image
  PImage bullet;
  //creating bullet PVectors
  PVector bulletPosition;
  PVector bulletSpeed;

//creating bullet constructor
  Bullet(float x, float y) {
    //setting PVector values
    bulletPosition = new PVector(x, y);
    bulletSpeed = new PVector(15, 0);
    //loading bullet image
    bullet = loadImage("bullet.png");
  }
//setting bullet movements and speed
  void bulletMove() {
    bulletPosition.add(bulletSpeed);
  }
//drawing bullet
  void drawBullet() {
    image(bullet, bulletPosition.x, bulletPosition.y);
  }
}
