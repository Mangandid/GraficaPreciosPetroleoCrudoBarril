float[] precios = {
  78, 79, 80, 81, 80, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94,
  95, 96, 97, 98, 99, 100, 101, 100, 99, 98, 97
};

String[] fechas = {
  "11-02", "12-02", "13-02", "14-02", "15-02", "16-02", "17-02", "18-02", "19-02", "20-02",
  "21-02", "22-02", "23-02", "24-02", "25-02", "26-02", "27-02", "28-02",
  "1-03", "2-03", "3-03", "4-03", "5-03", "6-03", "7-03", "8-03", "9-03", "10-03", "11-03"
};

float margenX = 70;
float margenY = 70;

float maxPrecio;
float minPrecio;

void setup() {
  size(1000, 600);
  textFont(createFont("Arial",12));
}

void draw() {

  background(255);

  calcularMinMax();
  lineasReferencia();
  grafica();
  ejeFechas();

  noLoop();
}

void calcularMinMax() {

  maxPrecio = precios[0];
  minPrecio = precios[0];

  for (int i = 0; i < precios.length; i++) {

    if (precios[i] > maxPrecio) maxPrecio = precios[i];
    if (precios[i] < minPrecio) minPrecio = precios[i];
  }
}

void grafica() {

  stroke(0,100,200);
  strokeWeight(2);

  for (int i = 0; i < precios.length-1; i++) {

    float x1 = map(i,0,precios.length-1,margenX,width-margenX);
    float x2 = map(i+1,0,precios.length-1,margenX,width-margenX);

    float y1 = map(precios[i],minPrecio,maxPrecio,height-margenY,margenY);
    float y2 = map(precios[i+1],minPrecio,maxPrecio,height-margenY,margenY);

    line(x1,y1,x2,y2);
  }

  fill(0,100,200);
  noStroke();

  for (int i = 0; i < precios.length; i++) {

    float x = map(i,0,precios.length-1,margenX,width-margenX);
    float y = map(precios[i],minPrecio,maxPrecio,height-margenY,margenY);

    circle(x,y,6);
  }
}

void lineasReferencia() {

  stroke(200);

  for (int i = 0; i < 10; i++) {

    float y = map(i,0,9,height-margenY,margenY);
    line(margenX,y,width-margenX,y);

    float valor = map(i,0,9,minPrecio,maxPrecio);

    fill(0);
    textAlign(RIGHT);
    text(nf(valor,1,1),margenX-10,y+4);
  }
}

void ejeFechas() {

  fill(0);
  textAlign(CENTER);
  textSize(10);

  for (int i = 0; i < fechas.length; i++) {

    float x = map(i,0,fechas.length-1,margenX,width-margenX);
    text(fechas[i],x,height-margenY+20);
  }
}
