void keyPressed() {
  //p1 start movement
  if(keyCode == 'w' || keyCode == 'W') upkey = true;
  if(keyCode == 's' || keyCode == 'S') downkey = true;
  if(keyCode == 'a' || keyCode == 'A') leftkey = true;
  if(keyCode == 'd' || keyCode == 'D') rightkey = true;
  
  //p2 start movement
  if(keyCode == UP) uparrow = true;
  if(keyCode == DOWN) downarrow = true;
  if(keyCode == LEFT) leftarrow = true;
  if(keyCode == RIGHT) rightarrow = true;
  
  //spacebar
  if(keyCode == ' ') spacebar = true;
  
  //dash
  if(freezeClock < 0) {
    if(leftkey || rightkey) {
      if(keyCode == 's' && leftDash < -50 || keyCode == 'S' && leftDash < -50) leftDash = 3;
    }
    if(leftarrow || rightarrow) {
      if(keyCode == DOWN && rightDash < -50) rightDash = 3;
    }
  }
}

void keyReleased() {
  //p1 stop movement
  if(keyCode == 'w' || keyCode == 'W') upkey = false;
  if(keyCode == 's' || keyCode == 'S') downkey = false;
  if(keyCode == 'a' || keyCode == 'A') leftkey = false;
  if(keyCode == 'd' || keyCode == 'D') rightkey = false;
  
  //p2 stop movement
  if(keyCode == UP) uparrow = false;
  if(keyCode == DOWN) downarrow = false;
  if(keyCode == LEFT) leftarrow = false;
  if(keyCode == RIGHT) rightarrow = false;
  
  //spacebar
  if(keyCode == ' ') spacebar = false;
}
