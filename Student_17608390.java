public class Student_17608390 {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student_17608390(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter和Setter方法
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public int getAge() {
        return age;
    }
    
    public void setAge(int age) {
        this.age = age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    public void setGpa(double gpa) {
        this.gpa = gpa;
    }
    
    // 学生方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }
    
    public void study(int hours) {
        System.out.println(name + " 学习了 " + hours + " 小时");
        if (hours > 5) {
            System.out.println("学习努力，GPA可能提升！");
        }
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        Student_17608390 student1 = new Student_17608390("张三", 20, "2021001", "计算机科学", 3.8);
        Student_17608390 student2 = new Student_17608390("李四", 19, "2021002", "数学", 3.2);
        
        student1.displayInfo();
        System.out.println("是否优秀学生: " + student1.isExcellentStudent());
        System.out.println("等级: " + student1.getGradeLevel());
        student1.study(6);
        
        System.out.println();
        
        student2.displayInfo();
        System.out.println("是否优秀学生: " + student2.isExcellentStudent());
        System.out.println("等级: " + student2.getGradeLevel());
        student2.study(3);
    }
}