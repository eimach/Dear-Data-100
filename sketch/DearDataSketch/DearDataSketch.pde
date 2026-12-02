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
  background(200);
  // frameRate(60); irrelevant for now
  textAlign(CENTER);
  table = loadTable("data.csv", "header");

  // println(table.getRowCount());

  // for (TableRow row : table.rows()){
  //     println(row.getString("Game") + " " + row.getString("Track")+ " " + row.getString("Date")+ " " + row.getString("No. of DNFs")+ " " + row.getString("Overall Position Change"));
  //   }

  for (TableRow row: table.rows()){
    if (isRaceEmpty(row)){
      continue;
    }
    Race a = new Race(row);
    races.add(a);
    // println("Race No: " + row.getString("Race No.") + " DNF Count: " + a.dnfCount + " Position Change: " + a.positionChange + " Did I DNF: " + a.isDNF);

    // println(row.getString("Race No."));
  }

}


void draw() {
  // for (Race race : races){
  //   race.display(width/2, height/2, 50);
  // }
  // Race b = races.get(0);
  // Race c = races.get(races.size() - 1);
  // b.display(25, height/2, 25);
  // c.display(50, height/2, 25);
  
  int margin = 25;
  int gridStartX = margin; // start point of grid from left
  int gridStartY = 100; // start point of grid from top
  int gridWidth = width - (margin * 2);
  int gridHeight = height - gridStartY - margin;
  int noOfColumns = ceil(sqrt(races.size()));
  int noOfRows = ceil(races.size() / float(noOfColumns));
  float cellWidth = gridWidth / float(noOfColumns);
  float cellHeight = gridHeight / float(noOfRows);

  println(noOfColumns + " " + noOfRows + " " + cellWidth + " " + cellHeight);
}
