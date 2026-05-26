void createCompass() {
  //flèche de la boussole
  compassArrow = createShape();
  compassArrow.beginShape();
  compassArrow.fill(255, 0, 0);  
  compassArrow.noStroke();
  compassArrow.vertex(0, -10);   
  compassArrow.vertex(-5, 10);   
  compassArrow.vertex(0, 5);     
  compassArrow.vertex(5, 10);    
  compassArrow.endShape(CLOSE);
  
  //fond de la boussole
  compassBackground = createImage(80, 80, ARGB);
  compassBackground.loadPixels();
  for (int i = 0; i < compassBackground.pixels.length; i++) {
    int x = i % compassBackground.width;
    int y = i / compassBackground.width;
    float distanceFromCenter = dist(x, y, compassBackground.width/2, compassBackground.height/2);
    if (distanceFromCenter < 40) {
      compassBackground.pixels[i] = color(0, 50, 100, 150);  
    } else {
      compassBackground.pixels[i] = color(0, 0, 0, 0); 
    }
  }
  compassBackground.updatePixels();
}

void drawCompass() {
  hint(DISABLE_DEPTH_TEST);
  camera();
  noLights();
  ortho();
  
  imageMode(CENTER);
  image(compassBackground, width - 50, 50);
  
  // Calcule l'angle de la boussole en fonction de la direction de la caméra
  float angle = 0;
  if (inLab) {
    angle = atan2(dirY, dirX) - HALF_PI;  
  } else {
    angle = 0;
  }
  
  
  textAlign(CENTER, CENTER);
  textSize(12);
  fill(255);
  text("N", width - 50, 20);
  text("S", width - 50, 80);
  text("E", width - 20, 50);
  text("W", width - 80, 50);
  
  pushMatrix();
  translate(width - 50, 50);
  rotate(angle);
  shape(compassArrow, 0, 0);
  popMatrix();
  
  
  hint(ENABLE_DEPTH_TEST);
}
