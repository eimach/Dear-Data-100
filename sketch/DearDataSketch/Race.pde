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
        fill(255,0,128);
        circle(x,y,diameterSize);
    }



    void pickShape(){
        if ((dnfCount >= 0) && (dnfCount < 3)){
            return;
            // draw circle
        }
        else if ((dnfCount >= 3) && (dnfCount < 6)){
            return;
            // draw triangle
        }
        else if ((dnfCount >=6) && (dnfCount < 9)){
            return;
            // draw square
        }
        else if ((dnfCount >= 9) && (dnfCount < 20)){ // 20 should never happen but need a constraint
            return;
            // draw cross
        }
    }
}