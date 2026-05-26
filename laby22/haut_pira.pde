void draw_pira(float taille_base, float height) {
  float half = taille_base / 2;
  //Base
  beginShape(QUADS);
  fill(88,64,16);
  vertex(-half, 0, -half);
  vertex(half, 0, -half);
  vertex(half, 0, half);
  vertex(-half, 0, half);
  endShape();
  // Sommets des faces latérales
  PVector top = new PVector(0, -height, 0);
  // Faces triangulaires
  fill(215,197,100);
  beginShape(TRIANGLES);
  // Face avant
  vertex(-half, 0, -half);
  vertex(half, 0, -half);
  vertex(top.x, top.y, top.z);
  // Face droite
  vertex(half, 0, -half);
  vertex(half, 0, half);
  vertex(top.x, top.y, top.z);
  // Face arrière
  vertex(half, 0, half);
  vertex(-half, 0, half);
  vertex(top.x, top.y, top.z);
  // Face gauche
  vertex(-half, 0, half);
  vertex(-half, 0, -half);
  vertex(top.x, top.y, top.z);
  endShape();
}
