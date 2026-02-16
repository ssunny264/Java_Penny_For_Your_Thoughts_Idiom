/*
Sara Sunny
 
 Project 4 - Idiom: A Penny for your thoughts
 
 Color Scheme: green (22,119,60), navy (32,41,107), light blue (152,206,255), 
 grey (215,215,215)
 
 Description: Image of a girl crying. A thought bubble coming from girl that changes 
 images when hovered over. When thought bubble is pressed a penny falls
 (while flipping to simulate a coin toss) and girl stops crying. Restarts if thought 
 bubble is pressed repeatedly.
 
 */

PImage imgGirl;
PImage imgCloud1;
PImage imgCloud2;
PImage imgPenny;
PImage imgTear;

float x=280;
float y=405;
float i=width/2;
float j=height/2;
float theta = 0.0;
boolean drop = false;

int num = 0;

void setup() {
  size (750, 600, P3D);
  background(215, 215, 215);

  imgGirl = loadImage("girl.png");
  imgCloud1 = loadImage("cloud1.png");
  imgCloud2 = loadImage("cloud2.png");
  imgTear = loadImage("tear.png");
  imgPenny = loadImage("penny.png");
}

void draw() {
  background(215, 215, 215);
  image(imgGirl, 70, 225);

  switch(num) {          //girl crying case
    case 0:
      image(imgGirl, 70, 225);
      cry();
      thought();
      break;
    case 1:              //stops crying - penny for thought
      image(imgGirl, 70, 225);
      thought();
      push();            //flips penny to simulate coin toss
        translate(i, j);
        rotateX(theta);
        imageMode(CENTER);
        image(imgPenny, 520, 0);
        penny();
        theta += TWO_PI/100;
      pop();
      break;
    default:            //restarts switch
      num = 0;
      break;
  }
}
