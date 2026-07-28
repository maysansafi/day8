package university

class Student {

    String name
    String email
    String studentNumber

    static constraints = {
        name blank: false
        email blank: false, email: true, unique: true
        studentNumber blank: false
    }
     static hasMany = [
        enrollments: Enrollment
    ]

}