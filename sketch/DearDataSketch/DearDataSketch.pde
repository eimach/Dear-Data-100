Table table;
ArrayList<Race> races = new ArrayList<Race>();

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
  size(1000,800);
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
  drawTitle();
}

void draw() {  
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
  }
}

void drawTitle(){
  push();
  PFont lato;
  lato = createFont("Lato-Regular.ttf",32);
  String title = "Measure of DNFs and Position Change Across 100 Races";
  int midX = (width - 15 * 2) / 2;
  int y = 50;
  textAlign(CENTER);
  fill(255,230,240);
  textSize(32);
  textFont(lato);
  text(title, midX, y);
  pop();
}