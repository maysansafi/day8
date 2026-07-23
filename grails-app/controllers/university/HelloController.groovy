package university

class HelloController {

    def index() { 
        render "Hello from UBS Intern Training"
        render (view : "index")
    }
    def showMessage( String name){
        render "Hello $name"
    }
}
