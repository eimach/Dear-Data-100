Table table;
ArrayList<Race> races = new ArrayList<Race>();
// notes on design: shape is determined by dnfCount, colour is determined by overall position change, races where DNF is true will become something unique (filled in?)




// checks if the row is empty based on empty string in the columns "race final position" or "no of dnfs"
boolean isRaceEmpty(TableRow row){
  if ((row.getString("Race Final Position").isEmpty()) || (row.getString("No. of DNFs").isEmpty())){
    return true;
  }
  return false;
}

void setup() {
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
    println("Race No: " + row.getString("Race No.") + " DNF Count: " + a.dnfCount + " Position Change: " + a.positionChange + " Did I DNF: " + a.isDNF);

    // println(row.getString("Race No."));
  }

}


void draw() {
  for (Race race : races){
    race.display();
  }
}
