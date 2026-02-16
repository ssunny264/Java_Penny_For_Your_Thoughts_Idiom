void cry() {
  //image of tear drop falling from girls face
  
  image(imgTear, x, y);
  float yspeed = 2;

  y += yspeed;

  if (y+30 >= height) {    
    yspeed =- yspeed;
    y = 405;
  }
}
