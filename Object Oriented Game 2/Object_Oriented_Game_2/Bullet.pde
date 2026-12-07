class Bullet {
  
  PImage bullet;
  
  PVector bulletPosition;
  PVector bulletSpeed;

  Bullet(float x, float y) {
    bulletPosition = new PVector(x, y);
    bulletSpeed = new PVector(15, 0);
    
    bullet = loadImage("bullet.png");
  }

  void bulletMove() {
    bulletPosition.add(bulletSpeed);
  }

  void drawBullet() {
    image(bullet, bulletPosition.x, bulletPosition.y);
  }
}
