class particle {
  
  float x;
  float y;
  float r;
  color c;
  int opp = 255;
  
  particle(String player) {
    if(player == "p1") {
      x = leftplayer.getX();
      y = leftplayer.getY();
      r = leftplayer.getRotation();
      c = red;
    } else {
      x = rightplayer.getX();
      y = rightplayer.getY();
      r = rightplayer.getRotation();
      c = blue;
    }
  }
  
  void show() {
    noStroke();
    fill(c, opp);
    rectMode(CENTER);
    pushMatrix();
    translate(x,y);
    rotate(r);
    square(0,0, 100);
    popMatrix();
  }
  
  void act() {
    opp -= 20;
  }
}
