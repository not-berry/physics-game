void keyPressed() {
  //p1 start movement
  if(keyCode == 'w' || keyCode == 'W') upkey = true;
  if(keyCode == 'a' || keyCode == 'A') leftkey = true;
  if(keyCode == 'd' || keyCode == 'D') rightkey = true;
  
  //p2 start movement
  if(keyCode == UP) uparrow = true;
  if(keyCode == LEFT) leftarrow = true;
  if(keyCode == RIGHT) rightarrow = true;
  
  //spacebar
  if(keyCode == ' ') spacebar = true;
  
  //dash
  if(freezeClock < 0) {
    if(rightkey && !leftkey || leftkey && !rightkey) {
      if(keyCode == 's' && leftDash < -50 || keyCode == 'S' && leftDash < -50) {
        leftDash = 3;
        particles.add(new particle("p1"));
      }
    }
    if(rightarrow && !leftarrow || leftarrow && !rightarrow) {
      if(keyCode == DOWN && rightDash < -50) {
        rightDash = 3;
        particles.add(new particle("p2"));
      }
    }
  }
}

void keyReleased() {
  //p1 stop movement
  if(keyCode == 'w' || keyCode == 'W') upkey = false;
  if(keyCode == 'a' || keyCode == 'A') leftkey = false;
  if(keyCode == 'd' || keyCode == 'D') rightkey = false;
  
  //p2 stop movement
  if(keyCode == UP) uparrow = false;
  if(keyCode == LEFT) leftarrow = false;
  if(keyCode == RIGHT) rightarrow = false;
  
  //spacebar
  if(keyCode == ' ') spacebar = false;
}
