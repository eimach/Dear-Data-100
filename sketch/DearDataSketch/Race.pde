class Race 
{
    boolean isDNF;
    int dnfCount;
    int positionChange;
    int startPosition;       
    int finalPosition;       
    int raceNumber;
    String trackName; 

    Race(TableRow row){
        dnfCount = row.getInt("No. of DNFs");
        positionChange = row.getInt("Overall Position Change");
        if (row.getString("DNF?").equals("Yes")){
            isDNF = true;
        }
        trackName = row.getString("Track");
        startPosition = row.getInt("Lap 1 Start Position");
        finalPosition = row.getInt("Race Final Position");
        raceNumber = row.getInt("Race No.");
    }
    
    void display(float x, float y, float diameterSize){
        // fill(255,0,128); // replace with pickColour()
        push();
        pickColour();
        pickShape(x, y, diameterSize);
        pop();
    }

    void pickShape(float x, float y , float shapeSize){
        float scaler;
        if (isDNF){
            fill(pickColour(), 70);
        } else {
        noFill();
       }
        strokeWeight(4);

        if (dnfCount >= 9){
            push();
            scaler = shapeSize * 0.825;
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
            scaler = shapeSize * 0.65;
            circle(x, y, scaler);
            // draw circle
        }
       
    }

    color pickColour(){
        // using a diverging purple-white-green colour pallete, purple = negative, white = 0, green = positive
        // if positionChange >= x, colour = y etc etc.
        if (positionChange < 0){
            // purple
            float a = map(positionChange, -4, 0, 0, 1);
            // color from = color(175,141,195);
            color from = color(140, 85, 173);
            color to = color (220, 204, 230);
            color negColour = lerpColor(from, to, a);
            stroke(negColour);
            return negColour;
        }
        else if (positionChange == 0){
            color zeroColour = color(255,255,255);
            stroke(zeroColour);
            return zeroColour;
            // white
        }
        else if (positionChange > 0){
            float b = map(positionChange, 0, 13, 0, 1);
            color from = color(211, 233, 209);
            color to = color(67, 196, 59);
            color posiColour = lerpColor(from, to, b);
            stroke(posiColour);
            return posiColour;
            // green
        }
        return color(255,255,255);
    }
}