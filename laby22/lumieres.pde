void draw_lights(laby labyrinthe, int posX, int posY, float wallW, float wallH) {
  noStroke();
  int LAB_SIZE = labyrinthe.LAB_SIZE;
  int lightCount = 0;  // Compteur pour limiter le nombre de lumières à 8
  for (int j = 0; j < LAB_SIZE; j++) {
    for (int i = 0; i < LAB_SIZE; i++) {
      pushMatrix();  
      translate(i * wallW, j * wallH,0); 
      if (labyrinthe.labyrinthe[j][i] == '#') {  
        beginShape(QUADS);
        if (labyrinthe.sides[j][i][3] == 1) {  
          if (lightCount < 6) {  
            pushMatrix(); 
            translate(0, -wallH / 2, 40); 
            if (i == posX || j == posY) {
              fill(i * 25, j * 25, 255 - i * 10 + j * 10);
              sphere(5);
              spotLight(i * 25, j * 25, 255 - i * 10 + j * 10, 0, -15, 15, 0, 0, -1, PI / 4, 1);
              lightCount++; 
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix(); 
          }
        }
        if (labyrinthe.sides[j][i][0] == 1) { 
          if (lightCount < 6) {
            pushMatrix();
            translate(0, wallH / 2, 40); 
            if (i == posX || j == posY) {
              fill(i * 25, j * 25, 255 - i * 10 + j * 10);
              sphere(5);
              spotLight(i * 25, j * 25, 255 - i * 10 + j * 10, 0, 15, 15, 0, 0, -1, PI / 4, 1);
              lightCount++;
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
        }
        if (labyrinthe.sides[j][i][1] == 1) {  
          if (lightCount < 6) {
            pushMatrix();
            translate(-wallW / 2, 0, 40); 
            if (i == posX || j == posY) {
              fill(i * 25, j * 25, 255 - i * 10 + j * 10);
              sphere(5);
              spotLight(i * 25, j * 25, 255 - i * 10 + j * 10, 15, 0, 0, 0, 0, -1, PI / 4, 1);
              lightCount++;
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
        }
        if (labyrinthe.sides[j][i][2] == 1) {  
          if (lightCount < 6) {
            pushMatrix();
            translate(wallW / 2, 0, 40); 
            if (i == posX || j == posY) {
              fill(i * 25, j * 25, 255 - i * 10 + j * 10);
              sphere(5);
              spotLight(i * 25, j * 25, 255 - i * 10 + j * 10, -15, 0, 0, 0, 0, -1, PI / 4, 1);
              lightCount++;
            } else {
              fill(128);
              sphere(15);
            }
            popMatrix();
          }
        }
        endShape();
      }
      popMatrix(); 
    }
  }
}
