import java.util.*;
import java.io.*;

class Student
{
    int id;
    String name;
    double marks;

    Student(int id,String name,double marks)
    {
        this.id=id;
        this.name=name;
        this.marks=marks;
    }

    public String toString()
    {
        return id+" "+ name + " "+marks;
    }
} 

class StudentManager
{
    Scanner sc=new Scanner(System.in);

    void writeStudent()
    {
        try
        {
           FileWriter f=new FileWriter("students.txt");

           System.out.println("id is");
           int id= sc.nextInt();
           sc.nextLine();

           System.out.println("name is");
           String name= sc.nextLine();

           System.out.println("marks are");
           double marks= sc.nextDouble();
           
           Student s =new Student(id,name,marks);

           f.write(s.toString());
           f.close();

        }
        catch(IOException e){
            System.out.println("read/write error");
        }
        catch(InputMismatchException im)
        {
            System.out.println("wrong input");
            sc.nextLine();
        }
    }

    void readStudents()
    {
        try 
        {
            File file = new File("students.txt");
            if(!file.exists()) 
            {
                System.out.println("not exist");
                return;
            }
            Scanner ss = new Scanner(file);
            while(ss.hasNextLine()) 
            {
                System.out.println(ss.nextLine());
            }
            ss.close();
        } 
        catch(IOException e) 
        {
            System.out.println("File reading error");
        }
    }

}
public class Studentfile{
    public static void main(String[] args) 
    {
        Scanner sc = new Scanner(System.in);
        StudentManager sm = new StudentManager();

        System.out.print("Enter what to run ");
        int run = sc.nextInt();

        if(run==1) 
        {
            sm.writeStudent();
        }
        else if(run==2) 
        {
            sm.readStudents();
        }
        else 
        {
            System.out.println("Invalid");
        }
        sc.close();
    }
}
