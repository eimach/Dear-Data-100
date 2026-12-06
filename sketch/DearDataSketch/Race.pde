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
        noFill();
        strokeWeight(4);

        if (dnfCount >= 9){
            push();
            scaler = shapeSize * 0.865;
            float w = scaler / 2;
            line(x-w,y-w, x+w, y+w);
            line(x+w, y-w, x-w, y+w);
            pop();
            // draw cross
        }
        else if (dnfCount >=6){
            push();
            rectMode(CENTER);
            scaler = shapeSize * 0.8;
            square(x, y, scaler);
            pop();
            // draw square
        }
         else if (dnfCount >= 3){
            scaler = shapeSize * 0.72;
            float q = scaler / 2;
            triangle(x-q, y+q, x,y-q,x+q,y+q);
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