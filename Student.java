public class Student {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }
    
    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
    }
    
    // 判断学生是否为优秀学生的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    // 计算年级的方法（根据年龄）
    public String getGradeLevel() {
        if (age < 6) {
            return "幼儿园";
        } else if (age >= 6 && age <= 11) {
            return "小学";
        } else if (age >= 12 && age <= 14) {
            return "初中";
        } else if (age >= 15 && age <= 17) {
            return "高中";
        } else {
            return "大学";
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        Student student1 = new Student("张三", 20, "2021001", 3.8);
        
        // 显示学生信息
        student1.displayInfo();
        
        // 检查是否为优秀学生
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        
        // 获取年级
        System.out.println("年级: " + student1.getGradeLevel());
        
        // 使用toString方法
        System.out.println(student1.toString());
        
        // 创建另一个学生对象并测试setter方法
        Student student2 = new Student();
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGpa(3.2);
        
        System.out.println("\n第二个学生信息:");
        student2.displayInfo();
    }
}