Table table;
ArrayList<Race> races = new ArrayList<Race>();
boolean showLegend = true;
boolean showRaceInfo = false;
int selectedRace = -1;

// notes on design: shape is determined by dnfCount, colour is determined by overall position change, races where DNF is true will become something unique (filled in?)

// write a method that lets you "sort" or highlight races by tracks. probably go with highlight. keyPressed

// checks if the row is empty based on empty string in the columns "race final position" or "no of dnfs"
boolean isRaceEmpty(TableRow row){
  if ((row.getString("Race Final Position").isEmpty()) || (row.getString("No. of DNFs").isEmpty())){
    return true;
  }
  return false;
}

void setup() {
  noLoop();
  size(1200,800);
  background(32); // maybe have on keyPressed, cycle through the tracks (either a picture of the track map or a birds eye picture)
  // frameRate(60); irrelevant for now
  textAlign(CENTER);
  table = loadTable("data.csv", "header");

  for (TableRow row: table.rows()){
    if (isRaceEmpty(row)){
      continue;
    }
    Race a = new Race(row);
    races.add(a);
  }
}

void draw() {  
  background(32);
  drawTitle();
  int margin = 25;
  int gridStartX = margin; // start point of grid from left
  int gridStartY = 75; // start point of grid from top
  int gridWidth = width - (margin * 2);
  int gridHeight = height - gridStartY - margin;
  int noOfColumns = ceil(sqrt(races.size()));
  int noOfRows = ceil(races.size() / float(noOfColumns));
  float cellWidth = gridWidth / float(noOfColumns);
  float cellHeight = gridHeight / float(noOfRows);

  for (int i = 0; i < races.size(); i++){
    Race currentRace = races.get(i);
    int row = i / noOfColumns;
    int column = i % noOfColumns;
    float raceX = gridStartX + (column * cellWidth) + (cellWidth / 2);
    float raceY = gridStartY + (row * cellHeight) + (cellHeight / 2);
    currentRace.display(raceX, raceY, (0.6 * min(cellWidth, cellHeight)));
    if (i == selectedRace){
      push();
      noFill();
      stroke(255);
      strokeWeight(2);
      circle(raceX, raceY, (0.95 * min(cellWidth, cellHeight)));
      pop();
    }
  }
  
  if (showLegend){
    drawLegend();
  };
  if (selectedRace >= 0 && showRaceInfo){
    drawRaceInfo(races.get(selectedRace));
  }
}

void drawTitle(){
  push();
  PFont lato;
  lato = createFont("Lato-Regular.ttf",32);
  String title = "Measure of DNFs and Position Change Across 100 Races";
  int midX = (width) / 2;
  int y = 50;
  textAlign(CENTER);
  fill(255,230,240);
  textSize(32);
  textFont(lato);
  text(title, midX, y);
  pop();
}

void drawLegend(){
  // rectangle
  int x = 15;
  int y = (height / 2) + 30;
  push();
  fill(250,220);
  rectMode(CORNER);
  rect(x,y,200,330);
  pop();

  // shapes text
  push();
  PFont lato;
  lato = createFont("Lato-Regular.ttf",32);
  fill(0);
  textFont(lato);
  textSize(16);
  text("0-2 DNFs = ", x+45, y+30);
  text("3-5 DNFs = ", x+45, y+60);
  text("6-8 DNFs = ", x+45, y+90);
  text("9+ DNFs = ", x+42, y+120);
  pop();

  // shapes
  push();
  noFill();
  stroke(0);
  strokeWeight(2);
  circle(x+100,y+24, 16);
  triangle(x+92, y+61, x+100,y+45,x+108,y+61);
  rectMode(CENTER);
  square(x+100, y+83, 16);
  line(x+92,y+105, x+108, y+121);
  line(x+108, y+105, x+92, y+121);
  pop();
  push();
  stroke(0);
  strokeWeight(2);
  fill(0,70);
  rectMode(CENTER);
  square(x+170, y+215,16);
  pop();

  // colour bar
  int barX = x+20;
  int barY = y+160;

  push();
  textFont(lato);
  textSize(10);
  fill(0);
  text("-4", barX, barY-5);
  text("0", barX+80, barY-5);
  text("+13", barX+160, barY-5);
  textSize(14);
  text("Position Change", barX+80, barY+30);
  pop();
  

  push();
  noFill();
  strokeWeight(4);
  rect(barX,barY, 160,15);
  pop();

  for (int i = 0; i < 40; i++){
    push();
    noStroke();
    float a = map(i, 0, 39, 0, 1);
    color purpleGrad = lerpColor(color(140, 85, 173), color(220, 204, 230), a);
    fill(purpleGrad);
    rect(barX+(2*i), barY,2, 15);
    pop();
  }
  for (int i = 0; i < 40; i++){
    push();
    noStroke();
    float b = map(i, 0, 39, 0, 1);
    color greenGrad = lerpColor(color(211, 233, 209),color(67, 196, 59), b);
    fill(greenGrad);
    rect((barX+80)+(2*i), barY,2,15);
    pop();
  }

  push();
  textFont(lato);
  // textAlign(CENTER);
  textAlign(LEFT);
  textSize(14);
  fill(0);
  text("Filled in Shape = I DNF'd:", x+5, y+220);
  // text("Filled in Shape = I DNF'd", barX+80, y+220);
  textSize(12);
  text("Press SPACE to toggle Key", x+5,y+250);
  // text("Press SPACE to toggle Key", barX+80,y+250);
  textSize(12);
  text("LEFT/RIGHT arrows to browse races", x+5, y+280);
  // text("LEFT/RIGHT arrows to browse races", barX+80, y+280);
  textSize(12);
  text("DOWN arrow to toggle race info", x+5, y+310);
  // text("DOWN arrow to toggle race info",barX+80, y+310);
  pop();



}

void keyPressed(){
  if (key == ' '){
    showLegend = !showLegend;
  }
  else if (key == CODED){
    if (keyCode == RIGHT){
      selectedRace = (selectedRace + 1) % races.size();
    }
    else if (keyCode == LEFT){
      selectedRace = selectedRace - 1;
      if (selectedRace < 0) {
        selectedRace = races.size() - 1;
      }
    }
    else if (keyCode == DOWN){
      showRaceInfo = !showRaceInfo;
    }
  }
  redraw();
}

void drawRaceInfo(Race r){
  int w = 230;
  int h = 172;
  int x = width - w - 15;
  int y = height - h - 15;
  String sign = (r.positionChange > 0) ? "+" : "";
  String dnfText = r.isDNF ? "Yes" : "No";

  push();
  fill(250,220);
  rect(x,y,w,h);
  fill(0);
  textAlign(LEFT);
  textSize(16);
  text("Race " + r.raceNumber, x+15, y+28);
  textSize(13);
  text("Track: " + r.trackName, x+15, y+55);
  text("Start: P" + r.startPosition + "   Finish: P" + r.finalPosition, x+15, y+80);
  text("Position change: " + sign + r.positionChange, x+15, y+105);
  text("DNFs in race: " + r.dnfCount, x+15, y+130);
  text("I DNF'd: " + dnfText, x+15, y+155);
  pop();
}