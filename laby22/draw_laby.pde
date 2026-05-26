PShape draw_teleporteur() {
  PShape t = createShape(SPHERE, 25);
  t.setFill(color(255, 0, 0));  // rouge
  t.setStroke(false);
  return t;
}


PShape draw_laby(laby labyrinthe){
  
  PShape laby_int;   // murs intérieurs
  PShape laby_ext;   // murs extérieurs
  PShape ceiling0;
  PShape ceiling1;
  PShape all = createShape(GROUP);

  texture0 = loadImage("stones.jpg");
  texture1 = loadImage("sol22.jpg");
  texture2 = loadImage("stones2.jpg");
  
  int LAB_SIZE = labyrinthe.LAB_SIZE;
  float wallW = BLOCK_SIZE;
  float wallH = BLOCK_SIZE;
  
  ceiling0 = createShape();
  ceiling1 = createShape();
  ceiling0.beginShape(QUADS);
  ceiling1.beginShape(QUADS);

  laby_int = createShape();
  laby_int.beginShape(QUADS);
  laby_int.texture(texture0);
  laby_int.noStroke();

  laby_ext = createShape();
  laby_ext.beginShape(QUADS);
  laby_ext.texture(texture2);
  laby_ext.noStroke();

  // Grand carré pour le plafond (texture2)
  PShape largeCeiling = createShape();
  largeCeiling.beginShape(QUADS);
  largeCeiling.texture(texture2);
  largeCeiling.noStroke();
  largeCeiling.vertex(-wallW * 0.5, -wallH * 0.5, 50, 0, 0);
  largeCeiling.vertex(wallW * LAB_SIZE - wallW * 0.5, -wallH * 0.5, 50, texture2.width, 0);
  largeCeiling.vertex(wallW * LAB_SIZE - wallW * 0.5, wallH * LAB_SIZE - wallH * 0.5, 50, texture2.width, texture2.height);
  largeCeiling.vertex(-wallW * 0.5, wallH * LAB_SIZE - wallH * 0.5, 50, 0, texture2.height);
  largeCeiling.endShape(CLOSE);
  
  // Sol
  PShape tiledFloor = createShape();
  tiledFloor.beginShape(QUADS);
  tiledFloor.texture(texture1);
  tiledFloor.noStroke();
  for (int j = 0; j < LAB_SIZE; j++) {
    for (int i = 0; i < LAB_SIZE; i++) {
      float x = i * wallW - wallW * 0.5;
      float y = j * wallH - wallH * 0.5;
      tiledFloor.vertex(x, y, -50, 0, 0);
      tiledFloor.vertex(x + wallW, y, -50, texture1.width, 0);
      tiledFloor.vertex(x + wallW, y + wallH, -50, texture1.width, texture1.height);
      tiledFloor.vertex(x, y + wallH, -50, 0, texture1.height);
    }
  }
  tiledFloor.endShape(CLOSE);

  for (int j = 0; j < LAB_SIZE; j++) {
    for (int i = 0; i < LAB_SIZE; i++) {
      if (labyrinthe.labyrinthe[j][i] == '#') {
        PShape target;
        // MUR HAUT
        if (j == 0 || labyrinthe.labyrinthe[j - 1][i] == ' ') {
          target = (j == 0) ? laby_ext : laby_int;
          target.normal(0, -1, 0);
          for (int k = 0; k < WALLD; k++)
            for (int l = -WALLD; l < WALLD; l++) {
              target.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH - wallH / 2, (l + 0) * 50 / WALLD, k / (float)WALLD * texture0.width, (0.5 + l / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH - wallH / 2, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + l / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH - wallH / 2, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH - wallH / 2, (l + 1) * 50 / WALLD, k / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
            }
        }

        // MUR BAS
        if (j == LAB_SIZE - 1 || labyrinthe.labyrinthe[j + 1][i] == ' ') {
          target = (j == LAB_SIZE - 1) ? laby_ext : laby_int;
          target.normal(0, 1, 0);
          for (int k = 0; k < WALLD; k++)
            for (int l = -WALLD; l < WALLD; l++) {
              target.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH + wallH / 2, (l + 1) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH + wallH / 2, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH + wallH / 2, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH + wallH / 2, (l + 0) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
            }
        }

        // MUR GAUCHE
        if (i == 0 || labyrinthe.labyrinthe[j][i - 1] == ' ') {
          target = (i == 0) ? laby_ext : laby_int;
          target.normal(-1, 0, 0);
          for (int k = 0; k < WALLD; k++)
            for (int l = -WALLD; l < WALLD; l++) {
              target.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
            }
        }

        // MUR DROIT
        if (i == LAB_SIZE - 1 || labyrinthe.labyrinthe[j][i + 1] == ' ') {
          target = (i == LAB_SIZE - 1) ? laby_ext : laby_int;
          target.normal(1, 0, 0);
          for (int k = 0; k < WALLD; k++)
            for (int l = -WALLD; l < WALLD; l++) {
              target.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 0) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
              target.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 0) / (float)WALLD * texture0.width, (0.5 + (l + 1) / 2.0 / WALLD) * texture0.height);
            }
        }
      }
    }
  }



 

  laby_int.endShape();
  laby_ext.endShape();
  ceiling0.endShape();
  ceiling1.endShape();

  all.addChild(laby_int);
  all.addChild(laby_ext);
  all.addChild(ceiling0);
  all.addChild(ceiling1);
  all.addChild(largeCeiling);  
  //all.addChild(largeFloor); 
  all.addChild(tiledFloor);
  
  return all;
}

PShape draw_entree_sorties(laby labyrinthe){
  PShape laby_ext; 
  texture2 = loadImage("stones2.jpg");
  
  int LAB_SIZE = labyrinthe.LAB_SIZE;
  float wallW = BLOCK_SIZE;
  float wallH = BLOCK_SIZE;
  
  laby_ext = createShape();
  laby_ext.beginShape(QUADS);
  laby_ext.texture(texture2);
  laby_ext.noStroke();

  ArrayList<PVector> entreesSorties = new ArrayList<PVector>();
  
  for (int i = 0; i < LAB_SIZE; i++) {
    if (labyrinthe.labyrinthe[0][i] == ' ') entreesSorties.add(new PVector(i, 0));
    if (labyrinthe.labyrinthe[LAB_SIZE - 1][i] == ' ') entreesSorties.add(new PVector(i, LAB_SIZE - 1));
    if (labyrinthe.labyrinthe[i][0] == ' ') entreesSorties.add(new PVector(0, i));
    if (labyrinthe.labyrinthe[i][LAB_SIZE - 1] == ' ') entreesSorties.add(new PVector(LAB_SIZE - 1, i));
  }

  for (PVector pos : entreesSorties) {
    int i = (int)pos.x;
    int j = (int)pos.y;
    if (j == 0) { 
      laby_ext.normal(0, -1, 0);
      for (int k = 0; k < WALLD; k++) {
        for (int l = -WALLD; l < WALLD; l++) {
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH - wallH / 2, (l + 0) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH - wallH / 2, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH - wallH / 2, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH - wallH / 2, (l + 1) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
        }
      }
    } else if (j == LAB_SIZE - 1) { 
      laby_ext.normal(0, 1, 0);
      for (int k = 0; k < WALLD; k++) {
        for (int l = -WALLD; l < WALLD; l++) {
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH + wallH / 2, (l + 1) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH + wallH / 2, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 1) * wallW / WALLD, j * wallH + wallH / 2, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2 + (k + 0) * wallW / WALLD, j * wallH + wallH / 2, (l + 0) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
        }
      }
    } else if (i == 0) { 
      laby_ext.normal(-1, 0, 0);
      for (int k = 0; k < WALLD; k++) {
        for (int l = -WALLD; l < WALLD; l++) {
          laby_ext.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 1) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW - wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 0) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
        }
      }
    } else if (i == LAB_SIZE - 1) {
      laby_ext.normal(1, 0, 0);
      for (int k = 0; k < WALLD; k++) {
        for (int l = -WALLD; l < WALLD; l++) {
          laby_ext.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 0) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 0) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + l / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 1) * wallW / WALLD, (l + 1) * 50 / WALLD, (k + 1) / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
          laby_ext.vertex(i * wallW + wallW / 2, j * wallH - wallH / 2 + (k + 0) * wallW / WALLD, (l + 1) * 50 / WALLD, k / (float)WALLD * texture2.width, (0.5f + (l + 1) / 2.0f / WALLD) * texture2.height);
        }
      }
    }
  }
  laby_ext.endShape();
  return laby_ext;

}
