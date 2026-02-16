void thought() {
  //displays thought bubble image and image when hovered over. Includes mousePressed function.
  
  if (mouseX>280 && mouseX<460 && mouseY<220 && mouseY>80) {
    image(imgCloud2, 270, 80);
    drop = true;
  } else {
    image(imgCloud1, 270, 80);
    drop = false;
  }
}

void mousePressed() {
   if (drop == true) {
      num++;
      j = 0;
   }
}
