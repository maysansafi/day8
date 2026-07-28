package university
class Course {
String title 
String code
int creditHours
    static constraints = {
         title (blank: false)
        code (blank: false, unique: true)
        creditHours( range: 1..6)
    }
    static hasMany = [
    enrollments: Enrollment
]
}
