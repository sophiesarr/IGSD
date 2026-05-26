class Momie {
  PShape shape;
  int posX; 
  int posY; 
  int direction;
  int prevX;  
  int prevY;
  
  Momie() {
    shape = creemomie();
    posX = 1; 
    posY = 1;
    prevX = posX;
    prevY = posY;
    direction = 1;
    
    mouches = new PShape[nbMouches];
    offsets = new PVector[nbMouches];
    angles = new float[nbMouches];
  
    for (int i = 0; i < nbMouches; i++) {
      mouches[i] = creeMouche();
      float r = random(60, 140);
      float theta = random(TWO_PI);
      float y = random(-100, 150);
      offsets[i] = new PVector(cos(theta)*r, sin(theta)*r, y);
      angles[i] = random(TWO_PI);
  
      shape.addChild(mouches[i]);
    }
  }
  
  void bougeMomie ( laby labyrin ){  
    if (posX > prevX) direction = 1;      
    else if (posX < prevX) direction = 3;
    else if (posY > prevY) direction = 2; 
    else if (posY < prevY) direction = 0; 
    
    
    prevX = posX;
    prevY = posY;
    pushMatrix();
    translate(posX * BLOCK_SIZE, posY * BLOCK_SIZE, -20);
    if (direction == 0) {      
      rotateZ(PI); 
    } else if (direction == 1) { 
      rotateZ(-PI/2);
    } else if (direction == 2) { 
      rotateZ(0);
    } else if (direction == 3) { 
      rotateZ(PI/2); 
    }
    scale(0.15);
    shape(shape);
    popMatrix();
    
    if (frameCount % 30 == 0) { 
      bougeAleatoirement(labyrin);
    }
  }

void bougeAleatoirement(laby labyrin) {
    int[][] directions = {{0, -1}, {1, 0}, {0, 1}, {-1, 0}};
    
    for (int i = 0; i < 4; i++) {
          int j = floor(random(4));
          int[] temp = directions[i];
          directions[i] = directions[j];
          directions[j] = temp;
     }
        
      for (int i = 0; i < 4; i++) {
        int newX = posX + directions[i][0];
        int newY = posY + directions[i][1];
      if (newX >= 0 && newX < labyrin.LAB_SIZE && 
          newY >= 0 && newY < labyrin.LAB_SIZE && 
          labyrin.labyrinthe[newY][newX] == ' ') {
        
        posX = newX;
        posY = newY;
        break; 
      }
    }
  }
}

  

  
PShape creemomie() {
  PShape momie = createShape(GROUP);  
  PShape corps = creercorps(30, 50, 30, 2.2, 0.5, 90);
  momie.addChild(corps);
  PShape tete = creercorps(2, 30, 7, 1.1, 0.5, 30);
  tete.translate(0, 0, 240); 
  momie.addChild(tete);
  PShape tete2 = creercorps(7, 16, 2, 0.8, 0.5, 15);
  tete2.translate(0, 0, 280); 
  momie.addChild(tete2);
  // OEIL GAUCHE 
  PShape oeilGauche = createShape(SPHERE, 7);
  oeilGauche.setFill(color(255));
  oeilGauche.setStroke(false);
  oeilGauche.translate(-10, 25, 215);
  oeilGauche.scale(1.6, 1.2, 1.2); 
  momie.addChild(oeilGauche);
  
  // Pupille GAUCHE
  PShape pupilleGauche = createShape(SPHERE, 2.5);
  pupilleGauche.setFill(color(0));
  pupilleGauche.setStroke(false);
  pupilleGauche.translate(-13, 40, 260);
  pupilleGauche.scale(1.2, 1, 1);  
  momie.addChild(pupilleGauche);
  
  // OEIL DROIT
  PShape oeilDroit = createShape(SPHERE, 7);
  oeilDroit.setFill(color(255));
  oeilDroit.setStroke(false);
  oeilDroit.translate(10, 25, 215);
  oeilDroit.scale(1.6, 1.2, 1.2);
  momie.addChild(oeilDroit);
  
  // Pupille DROITE
  PShape pupilleDroit = createShape(SPHERE, 2.5);
  pupilleDroit.setFill(color(0));
  pupilleDroit.setStroke(false);
  pupilleDroit.translate(13, 40, 260);
  pupilleDroit.scale(1.2, 1, 1);
  momie.addChild(pupilleDroit);
  
  momie.addChild(creeBras(1));  // bras droit
  momie.addChild(creeBras(-1)); // bras gauche
  
  // Main gauche
  PShape mainG = loadShape("hand1.obj");
  mainG.scale(4);
  mainG.rotateX(-HALF_PI); 
  mainG.rotateZ(TWO_PI); 
  mainG.rotateY(-TWO_PI); 
  mainG.translate(-28, 60, 183);
  mainG.setFill(color(120, 110, 0));
  momie.addChild(mainG);

  // Main droite
  PShape mainD = loadShape("hand2.obj");
  mainD.scale(4);
  mainD.rotateX(-HALF_PI);
  mainD.rotateZ(TWO_PI);
  mainD.rotateY(TWO_PI);
  mainD.translate(28, 60, 183); 
  mainD.setFill(color(120, 110, 0));
  momie.addChild(mainD);
  
  return momie;
}

// Corps de la momie
PShape creercorps(float rayonBas, float rayonMilieu, float rayonHaut, float etirement, float tCenter, float s){
  PShape corps = createShape();
  corps.beginShape(QUAD_STRIP);
  corps.noStroke();

  for (float i = -s; i <=s; i += 8) {
    float t = (i + 100) / 200.0; 
    float rayon;

    if (t < tCenter) {
      float tNorm = t / tCenter;
      rayon = lerp(rayonBas, rayonMilieu, tNorm);
    } else {
      float tNorm = (t - tCenter) / (1 - tCenter);
      rayon = lerp(rayonMilieu, rayonHaut, tNorm);
    }

    for (int j = -50; j <= 50; j++) {
      float angle = j / 50.0 * 2 * PI;

      // Calcul de la couleur avec noise()
      float noiseVal = noise(i * 0.1, j * 0.1); 
      float r = map(noiseVal, 0, 1, 70, 120); 
      float g = map(noiseVal, 0, 1, 70, 120);  
      float b = 0;  

      corps.fill(r, g, b);  

      
      float rayonNoise = rayon + noise(i * 0.1, j * 0.1) * 10;  

      float x1 = rayonNoise * cos(angle);
      float y1 = rayonNoise * sin(angle);
      corps.vertex(x1, y1, i * etirement);

      float iNext = i + 8;
      float tNext = (iNext + 100) / 200.0;
      float rayonNext;

      if (tNext < tCenter) {
        float tNormNext = tNext / tCenter;
        rayonNext = lerp(rayonBas, rayonMilieu, tNormNext);
      } else {
        float tNormNext = (tNext - tCenter) / (1 - tCenter);
        rayonNext = lerp(rayonMilieu, rayonHaut, tNormNext);
      }

      float rayonNoiseNext = rayonNext + noise(iNext * 0.1, j * 0.1) * 10;

      float x2 = rayonNoiseNext * cos(angle);
      float y2 = rayonNoiseNext * sin(angle);
      corps.vertex(x2, y2, iNext * etirement);
    }
  }

  corps.endShape();
  return corps;
}
 

PShape creeBras(float direction) {
  PShape bras = createShape(GROUP);
  PShape bras1 = creercorps(15, 15, 15, 1.8, 0.4, 7.5);
  PShape bras11 = creercorps(10, 15, 10, 1.8, 0.4, 7.5);
  PShape bras2 = creercorps(10, 10, 10, 1.8, 0.4, 15);
  PShape bras3 = creercorps(10, 16, 7, 1.8, 0.4, 7.5);
  PShape bras33 = creercorps(15, 16, 15, 1.8, 0.4, 7.5);
  PShape bras4 = creercorps(7, 7, 7, 1.8, 0.4, 8.5);
  bras1.rotateX( -HALF_PI);
  bras11.rotateX( -HALF_PI);
  bras2.rotateX( -HALF_PI);
  bras3.rotateX( -HALF_PI);
  bras33.rotateX( -HALF_PI);
  bras4.rotateX( -HALF_PI);
  bras1.translate(direction * -40, 5, 170); 
  bras11.translate(direction * -40, 5, 170); 
  bras2.translate(direction * -40, 30, 170); 
  bras3.translate(direction * -40, 55, 170); 
  bras33.translate(direction * -40, 55, 170); 
  bras4.translate(direction * -40, 70, 170); 
  bras.addChild(bras1);
  bras.addChild(bras11);
  bras.addChild(bras2);
  bras.addChild(bras3);
  bras.addChild(bras33);
  bras.addChild(bras4);
  return bras;
}

PShape creeMouche() {
  PShape mouche = createShape();
  mouche.beginShape(QUADS);
  mouche.noStroke();
  mouche.fill(0);
  float s = 4;
  mouche.vertex(-s, -s, 0);
  mouche.vertex( s, -s, 0);
  mouche.vertex( s,  s, 0);
  mouche.vertex(-s,  s, 0);
  mouche.endShape();
  return mouche;
}
