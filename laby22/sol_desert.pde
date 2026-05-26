int terrainSize = 10000;      
int halfSize = terrainSize/2;
int gridSpacing = 10;        
float noiseScale = 0.005;  
float heightScale = 100;       
        
void draw_desert(float centerX, float centerY, float centerZ) {
  background(75,221,201);
  fill(230,207,40);
  noStroke();
  pushMatrix();
  translate(centerX - terrainSize / 2, centerY, centerZ - terrainSize / 2);
  for (int z = int(centerZ) - halfSize; z < centerZ + halfSize; z += gridSpacing) {
    beginShape(QUAD_STRIP);
    for (int x = int(centerX) - halfSize; x <= centerX + halfSize; x += gridSpacing) {
      float y1 = noise((x) * noiseScale, (z) * noiseScale) * heightScale;
      float y2 = noise((x) * noiseScale, (z + gridSpacing) * noiseScale) * heightScale;
      vertex(x, y1, z);
      vertex(x, y2, z + gridSpacing);
    }
    endShape();
  }
  popMatrix();
}
