public class shape {
    
    int x;
    int y;
    float c;
    public shape(int a, int b) {
        this.x = a;
        this.y = b;
       
    }

    public shape(float c) {
        System.out.println("Shape Constructor");

    }

    void area() {
        System.out.println("Area of shape: " + (x * y));
    }

    public static void main(String[] args) {
        shape s = new shape(10, 20);
        s.area();
    }
}