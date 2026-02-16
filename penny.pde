  void penny() {
    //drops penny from top of screen to bottom of screen (wanted it to bounce but not sure what's wrong)
    
    float speed = 1;
    j += speed;

    if (j+90 >= height) {
      speed =- speed; 
      j = height - 90;
    } else if (j <= 0) {
      speed =- speed; 
      j = 0;
    }
  
}
