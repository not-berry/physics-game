void makeLeftBottomPlatform() {
  leftPlatform = new FPoly();

  //plot the vertices of this platform
  leftPlatform.vertex(0, height);
  leftPlatform.vertex(width/2, height);
  leftPlatform.vertex(width/2, height-150);
  leftPlatform.vertex(0, height-100);

  // define properties
  leftPlatform.setStatic(true);
  leftPlatform.setFillColor(red);
  leftPlatform.setNoStroke();
  leftPlatform.setFriction(0);
  leftPlatform.setGrabbable(false);

  //put it in the world
  world.add(leftPlatform);
}

void makeRightBottomPlatform() {
  rightPlatform = new FPoly();

  //plot the vertices of this platform
  rightPlatform.vertex(width, height);
  rightPlatform.vertex(width/2, height);
  rightPlatform.vertex(width/2, height-150);
  rightPlatform.vertex(width, height-100);

  // define properties
  rightPlatform.setStatic(true);
  rightPlatform.setFillColor(blue);
  rightPlatform.setNoStroke();
  rightPlatform.setFriction(0);
  rightPlatform.setGrabbable(false);

  //put it in the world
  world.add(rightPlatform);
}
