class Race 
{
    boolean isDNF;
    int dnfCount;
    int positionChange;
    // int startPosition;       for later use
    // int finalPosition;        for later use

    Race(TableRow row){
        dnfCount = row.getInt("No. of DNFs");
        positionChange = row.getInt("Overall Position Change");
        if (row.getString("DNF?").equals("Yes")){
            isDNF = true;
        }
    }
    
    void display(float x, float y, float diameterSize){
        fill(255,0,128); // replace with pickColour()
        pickShape(x, y, diameterSize);
    }

    void pickShape(float x, float y , float shapeSize){
        float scaler;

        if (dnfCount >= 9){
            scaler = shapeSize * 0.9;
            circle(x, y, scaler);
            // draw cross
        }
        else if (dnfCount >=6){
            scaler = shapeSize * 0.8;
            circle(x, y, scaler);
            // draw square
        }
         else if (dnfCount >= 3){
            scaler = shapeSize * 0.65;
            circle(x, y, scaler);
            // draw triangle
        }
        else {
            scaler = shapeSize * 0.55;
            circle(x, y, scaler);
            // draw circle
        }
       
    }

    void pickColour(){
        // if positionChange >= x, colour = y etc etc.
    }
}