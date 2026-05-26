class laby{
  int LAB_SIZE;
  char labyrinthe [][];
  char sides [][][];
  laby(int s){
    this.LAB_SIZE = s;
    labyrinthe = new char[LAB_SIZE][LAB_SIZE];
    sides = new char[LAB_SIZE][LAB_SIZE][4];
    int todig = 0;
    for (int j=0; j<LAB_SIZE; j++) {
      for (int i=0; i<LAB_SIZE; i++) {
        sides[j][i][0] = 0;
        sides[j][i][1] = 0;
        sides[j][i][2] = 0;
        sides[j][i][3] = 0;
        if (j%2==1 && i%2==1) {
          labyrinthe[j][i] = '.';
          todig = todig + 1;
        } else{
          labyrinthe[j][i] = '#';
        }
      }
    }
    int gx = 1;
    int gy = 1;
    while (todig>0 ) {
      int oldgx = gx;
      int oldgy = gy;
      int alea = floor(random(0, 4)); 
      if      (alea==0 && gx>1)          gx -= 2; 
      else if (alea==1 && gy>1)          gy -= 2; 
      else if (alea==2 && gx<LAB_SIZE-2) gx += 2; 
      else if (alea==3 && gy<LAB_SIZE-2) gy += 2; 
  
      if (labyrinthe[gy][gx] == '.') {
        todig--;
        labyrinthe[gy][gx] = ' ';
        labyrinthe[(gy+oldgy)/2][(gx+oldgx)/2] = ' ';
      }
    }
  
    labyrinthe[0][1]                   = ' '; // entree
    labyrinthe[LAB_SIZE-2][LAB_SIZE-1] = ' '; // sortie
  
    for (int j=1; j<LAB_SIZE-1; j++) {
      for (int i=1; i<LAB_SIZE-1; i++) {
        if (labyrinthe[j][i]==' ') {
          if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]==' ' &&
            labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
            sides[j-1][i][0] = 1; 
          if (labyrinthe[j-1][i]==' ' && labyrinthe[j+1][i]=='#' &&
            labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
            sides[j+1][i][3] = 1; 
          if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
            labyrinthe[j][i-1]==' ' && labyrinthe[j][i+1]=='#')
            sides[j][i+1][1] = 1;
          if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
            labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]==' ')
            sides[j][i-1][2] = 1;
        }
      }
    }
  }
  void affichage(){
      for (int j=0; j<LAB_SIZE; j++) {
        for (int i=0; i<LAB_SIZE; i++) {
          print(labyrinthe[j][i]);
        }
        println("");
      } 
  }
}
