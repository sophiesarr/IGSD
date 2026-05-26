int iposX = 1;
int iposY = -1;

int posX = iposX;
int posY = iposY;

int dirX = 0;
int dirY = 1;
int odirX = 0;
int odirY = 1;
int WALLD = 1;

int anim = 0;
boolean animT=false;
boolean animR=false;

boolean inLab = false;


Momie mamomie;

PShape[] mouches;
PVector[] offsets; 
float[] angles;
int nbMouches = 120;

PShape compassArrow;
PImage compassBackground;

laby labyrinthe1 = new laby(41);
laby labyrinthe2 = new laby(39);
laby labyrinthe3 = new laby(37);
laby labyrinthe4 = new laby(35);
laby labyrinthe5 = new laby(33);
laby labyrinthe6 = new laby(31);
laby labyrinthe7 = new laby(29);
laby labyrinthe8 = new laby(27);
laby labyrinthe9 = new laby(25);
laby labyrinthe10 = new laby(23);
laby labyrinthe11 = new laby(21);
laby labyrinthe12 = new laby(19);
laby labyrinthe13 = new laby(17);
laby labyrinthe14 = new laby(15);
laby labyrinthe15 = new laby(13);
laby labyrinthe16 = new laby(11);
laby labyrinthe17 = new laby(9);
laby labyrinthe18 = new laby(7);
laby labyrinthe19 = new laby(5);


final float BLOCK_SIZE = 40;
PImage  texture0;
PImage  texture1;
PImage  texture2;

// labyrinthes
PShape labytest1, labytest2, labytest3, labytest4, labytest5, labytest6, labytest7, labytest8, labytest9,labytest10,labytest11, labytest12, labytest13, labytest14, labytest15, labytest16, labytest17, labytest18, labytest19;
// entrées et sorties
PShape eslabytest1, eslabytest2, eslabytest3, eslabytest4, eslabytest5, eslabytest6, eslabytest7, eslabytest8, eslabytest9,eslabytest10,eslabytest11, eslabytest12, eslabytest13, eslabytest14, eslabytest15, eslabytest16, eslabytest17, eslabytest18, eslabytest19;

// Niveau de départ
int currentLevel = 1; 
int lastLevel = currentLevel;


laby[] labyrinthes = {
  labyrinthe1, labyrinthe2, labyrinthe3, labyrinthe4, labyrinthe5,labyrinthe6, labyrinthe7, labyrinthe8, labyrinthe9,
  labyrinthe10,
  labyrinthe11, labyrinthe12, labyrinthe13, labyrinthe14, labyrinthe15,
  labyrinthe16, labyrinthe17, labyrinthe18, labyrinthe19
};

PShape[] labs = {labytest1, labytest2, labytest3, labytest4, labytest5, labytest6, labytest7, labytest8, labytest9,labytest10, labytest11, labytest12, labytest13, labytest14, labytest15, labytest16, labytest17, labytest18, labytest19};
PShape[] eslabs = {eslabytest1, eslabytest2, eslabytest3, eslabytest4, eslabytest5, eslabytest6, eslabytest7, eslabytest8, eslabytest9,eslabytest10,eslabytest11, eslabytest12, eslabytest13, eslabytest14, eslabytest15, eslabytest16, eslabytest17, eslabytest18, eslabytest19};

void setup() {
  pixelDensity(2);
  randomSeed(2);
  size(1000, 1000, P3D);
  
  // labyrinthes
  labytest1 = draw_laby(labyrinthe1);
  labytest2 = draw_laby(labyrinthe2);
  labytest3 = draw_laby(labyrinthe3);
  labytest4 = draw_laby(labyrinthe4);
  labytest5 = draw_laby(labyrinthe5);
  labytest6 = draw_laby(labyrinthe6);
  labytest7 = draw_laby(labyrinthe7);  
  labytest8 = draw_laby(labyrinthe8);
  labytest9 = draw_laby(labyrinthe9);
  labytest10 = draw_laby(labyrinthe10);
  labytest11 = draw_laby(labyrinthe11);
  labytest12= draw_laby(labyrinthe12);
  labytest13 = draw_laby(labyrinthe13);
  labytest14 = draw_laby(labyrinthe14);
  labytest15 = draw_laby(labyrinthe15);
  labytest16 = draw_laby(labyrinthe16);  
  labytest17 = draw_laby(labyrinthe17);
  labytest18 = draw_laby(labyrinthe18);
  labytest19 = draw_laby(labyrinthe19);
  
  labs[0] = labytest1;
  labs[1] = labytest2;
  labs[2] = labytest3;
  labs[3] = labytest4;
  labs[4] = labytest5;
  labs[5] = labytest6;
  labs[6] = labytest7;
  labs[7] = labytest8;
  labs[8] = labytest9;
  labs[9] = labytest10;
  labs[10] = labytest11;
  labs[11] = labytest12;
  labs[12] = labytest13;
  labs[13] = labytest14;
  labs[14] = labytest15;
  labs[15] = labytest16;
  labs[16] = labytest17;
  labs[17] = labytest18;
  labs[18] = labytest19;
  
  // entrees sorties
  eslabytest1 = draw_entree_sorties(labyrinthe1);
  eslabytest2 = draw_entree_sorties(labyrinthe2);
  eslabytest3 = draw_entree_sorties(labyrinthe3);
  eslabytest4 = draw_entree_sorties(labyrinthe4);
  eslabytest5 = draw_entree_sorties(labyrinthe5);
  eslabytest6 = draw_entree_sorties(labyrinthe6);
  eslabytest7 =draw_entree_sorties(labyrinthe7);  
  eslabytest8 = draw_entree_sorties(labyrinthe8);
  eslabytest9 = draw_entree_sorties(labyrinthe9);
  eslabytest10 = draw_entree_sorties(labyrinthe10);
  eslabytest11 = draw_entree_sorties(labyrinthe11);
  eslabytest12= draw_entree_sorties(labyrinthe12);
  eslabytest13 = draw_entree_sorties(labyrinthe13);
  eslabytest14 = draw_entree_sorties(labyrinthe14);
  eslabytest15 = draw_entree_sorties(labyrinthe15);
  eslabytest16 =draw_entree_sorties(labyrinthe16);  
  eslabytest17 = draw_entree_sorties(labyrinthe17);
  eslabytest18 = draw_entree_sorties(labyrinthe18);
  eslabytest19 =draw_entree_sorties(labyrinthe19);
  
  eslabs[0] = eslabytest1;
  eslabs[1] = eslabytest2;
  eslabs[2] = eslabytest3;
  eslabs[3] = eslabytest4;
  eslabs[4] = eslabytest5;
  eslabs[5] = eslabytest6;
  eslabs[6] = eslabytest7;
  eslabs[7] = eslabytest8;
  eslabs[8] = eslabytest9;
  eslabs[9] = eslabytest10;
  eslabs[10] = eslabytest11;
  eslabs[11] = eslabytest12;
  eslabs[12] = eslabytest13;
  eslabs[13] = eslabytest14;
  eslabs[14] = eslabytest15;
  eslabs[15] = eslabytest16;
  eslabs[16] = eslabytest17;
  eslabs[17] = eslabytest18;
  eslabs[18] = eslabytest19;
  
  mamomie = new Momie();
  createCompass();
}

void draw() {
  background(0);
  sphereDetail(6); 
  
  if (anim > 0) anim--;
 
  float wallW = BLOCK_SIZE;
  float wallH = BLOCK_SIZE;
  
  // map en haut à gauche
  draw_map(labyrinthes[currentLevel-1]);
  
  // Contrôle de la caméra (intérieur ou extérieur)
  if (inLab) {
    perspective(2 * PI / 3, float(width) / float(height), 1, 1000);
    if (animT)
      camera((posX - dirX * anim / 20.0) * wallW, (posY - dirY * anim / 20.0) * wallH, -15 + 2 * sin(anim * PI / 5.0), 
             (posX - dirX * anim / 20.0 + dirX) * wallW, (posY - dirY * anim / 20.0 + dirY) * wallH, -15 + 4 * sin(anim * PI / 5.0), 0, 0, -1);
    else if (animR)
      camera(posX * wallW, posY * wallH, -15, 
             (posX + (odirX * anim + dirX * (20 - anim)) / 20.0) * wallW, (posY + (odirY * anim + dirY * (20 - anim)) / 20.0) * wallH, -15 - 5 * sin(anim * PI / 20.0), 0, 0, -1);
    else {
      camera(posX * wallW, posY * wallH, -15, 
             (posX + dirX) * wallW, (posY + dirY) * wallH, -15, 0, 0, -1);
    }
    // lumières
    lightFalloff(0.0, 0.01, 0.0001);
    pointLight(255, 255, 255, posX * wallW, posY * wallH, 15);
  } else {
    // lumière à l'extérieur
    lights();
    camera(width +3000 , height +6000, -200, 1700.0, 100.0, 0.0, 0.0, 0.0, 1.0);
    // sol
    pushMatrix();
    translate(2000, 975, 200);
    rotateX(PI / 2); 
    draw_desert(2000, -200, 300);
    popMatrix();
    // labyrinthes qui forment la piramide, entrées-sorties
    noStroke();
    translate(-300,1500,100); 
    for (int i = 0; i < 19; i++) { 
      float z = -i * 100;
      float xy = i * 50 ;
      pushMatrix(); 
      translate(xy, xy, z);
      shape(labs[i], 0, 0);  
      shape(eslabs[i]);
      popMatrix(); 
    }
    // piramide du haut
    translate(975 ,975,-1850);
    rotateX(PI/2);
    draw_pira(175,200);
    
  }
  // labyrinthe intérieur et lumières intérieures
  noStroke();
  if(inLab){
    int L = labyrinthes[currentLevel - 1].LAB_SIZE;
    draw_lights(labyrinthes[currentLevel - 1], posX, posY, wallW, wallH);
    shape(labs[currentLevel-1],0,0);
    pushMatrix();
    // téléporteurs
    if(currentLevel != 1){
      translate(40,-30,-20);
      shape(draw_teleporteur(),0,0);
    }
    translate((L-1) * BLOCK_SIZE -40 , (L-2) * BLOCK_SIZE + 30, 0);
    shape(draw_teleporteur(),0,0);
    popMatrix();
    
    // Animation des mouches
    for (int i = 0; i < mouches.length; i++) {
      float r = offsets[i].mag();
      float baseY = offsets[i].z;
      
      float angle = angles[i];
      float x = cos(angle) * r;
      float z = sin(angle) * r;
      float y = baseY + sin(angle * 2.0) * 20;
      
      angles[i] += 0.03;
  
      mouches[i].resetMatrix();
      mouches[i].translate(x, y, z);
      mouches[i].rotateY(frameCount * 0.05);
    }
    if (currentLevel != lastLevel) {
      mamomie.posX = 1;
      mamomie.posY = 1;
      lastLevel = currentLevel;
    }
    mamomie.bougeMomie(labyrinthes[currentLevel - 1]);
  }
  
  drawCompass();
}

void keyPressed() {
  int LAB_SIZE = labyrinthes[currentLevel - 1].LAB_SIZE;
  
  if (key == 'l') inLab = !inLab;

  // Changer de niveau lorsqu'on appuie sur 'e'
  if (key == 'e') {
    if(posX == LAB_SIZE - 1 && posY == LAB_SIZE - 2){
      currentLevel++;
      if (currentLevel > 19) { 
        println("Vous avez fini tout les niveaux. Félicitations");
        currentLevel = 1;
        inLab = false;
      }
      posX = 1; 
      posY = -1;
      dirX = 0;
      dirY = 1;
    }else{
      println("Vous devez atteindre la sortie avant de changer de niveau !");
    }
  }
  if (anim == 0) {
    if (keyCode == 38) {
      if (inLab) {
        if (posX + dirX >= 0 && posX + dirX < LAB_SIZE && posY + dirY >= 0 && posY + dirY < LAB_SIZE &&
            labyrinthes[currentLevel - 1].labyrinthe[posY + dirY][posX + dirX] != '#') {
          posX += dirX;
          posY += dirY;
          anim = 20;
          animT = true;
          animR = false;
        }
      } else {
        posX += dirX;
        posY += dirY;
        anim = 20;
        animT = true;
        animR = false;
      }
    }

    if (keyCode == 40) {
      if (inLab) {
        if (posX - dirX >= 0 && posX - dirX < LAB_SIZE && posY - dirY >= 0 && posY - dirY < LAB_SIZE &&
            labyrinthes[currentLevel - 1].labyrinthe[posY - dirY][posX - dirX] != '#') {
          posX -= dirX;
          posY -= dirY;
        }
      } else {
        posX -= dirX;
        posY -= dirY;
      }
    }

    if (keyCode == 37) {
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      int tmp = dirX;
      dirX = dirY;
      dirY = -tmp;
      animT = false;
      animR = true;
    }

    if (keyCode == 39) {
      odirX = dirX;
      odirY = dirY;
      anim = 20;
      animT = false;
      animR = true;
      int tmp = dirX;
      dirX = -dirY;
      dirY = tmp;
    }
  }
}
