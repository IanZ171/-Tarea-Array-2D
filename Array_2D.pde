float tamanio = 20;
int alt;
int ahc;
float [][] distancia;

void setup(){
size(800,600);
background(255);
   alt = int(height/tamanio);
   ahc = int(width/tamanio);

distancia = new float[ahc][alt];

}

void draw(){

for(int i= 0; i<ahc; i++){
  for(int j = 0;j<alt; j++){
 
 float x = tamanio*i;
 float y = tamanio*j;
 
 float d = dist(mouseX, mouseY, x + tamanio/2, y + tamanio/2);
      distancia[i][j] = d; 
      
      float brillo = map(distancia[i][j], 0, 300, 255, 0);
      fill(constrain(brillo, 0, 255));
 
    rect(x, y,tamanio, tamanio);
 }
}
}
