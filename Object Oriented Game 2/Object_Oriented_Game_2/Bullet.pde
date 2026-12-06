class Bullet {
  
  PImage bullet;
  
  PVector position;
  PVector speed;

  Bullet(float x, float y) {
    position = new PVector(x, y);
    speed = new PVector(12, 0);
    
    bullet = loadImage("bullet.png");
  }

  void bulletMove() {
    position.add(speed);
  }

  void drawBullet() {
    image(bullet, position.x, position.y);
  }
}
