public class Student {

    int age;
    Student(){
        System.out.println("Student Constructor");
    }
    Student(int val){
        age=val;
    }

    void name(){
        System.out.println("Student Name:Manvi");
    }
    void ages(){
        System.out.println("Student Age: "+age);
    }
    void rollno(){
        System.out.println("Student Rollno:10761");
    }

    public static void main(String[] args) {
        Student s1=new Student();
        Student s2=new Student(20);
        s1.name();
        s2.ages();
        s1.rollno();
    }
}
