//
//  main.swift
//  Protocols
//
//  Created by Amir on 24.11.26.
//

class Bird {
    
    var isFemale = true
    
    func layEgg(){
        if isFemale{
            print("the bird laid an egg")
        }
    }
    
    func fly() ->  {
        print("the bird flaps its wings and lifts off into the sky.")
    }
}

class Eagle: Bird{
    
}

let myEagle = Eagle()
myEagle.fly()
myEagle.layEgg()
