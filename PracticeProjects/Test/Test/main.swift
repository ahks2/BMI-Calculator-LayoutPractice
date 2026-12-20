import Foundation


extension Double{
    func round(to places: Int)->Double {
        let precisionNumber = pow(10,Double(places))
        var n = self
        n = Darwin.round( n * precisionNumber)/precisionNumber
        return n
    }
}


var myDouble = 3.14159



print(myDouble.round(to: 2))



