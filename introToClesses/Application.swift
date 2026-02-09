import Foundation

@main
struct Application {
    static func main() {
        // Без наследования
        // let shapes = [
        //     Shape(name: "Squer", color: "red", x: 0, y: 0, sideA: 5, sideB: 5, sideC: 0, radius: 0),
        //     Shape(name: "Cyrcle", color: "blue", x: 7, y: 10, sideA: 0, sideB: 0, sideC: 0, radius: 25),
        //     Shape(name: "Triangle", color: "pink", x: 4, y: 15, sideA: 6, sideB: 6, sideC: 6, radius: 0)
        // ]
        
        let shapes = [
            Circle(color: "Red", x: 0, y: 0, radius: 10),
            Squer(color: "Blue", x: 5, y: 7, sideA: 5, sideB: 5),
            Triangle(color: "Purple", x: 7, y: 8, sideA: 5, sideB: 5, sideC: 5)
        ]
        
        for s in shapes {
            print(s.paint())
            print("--------")
        }
    }
}

class Shape {
    
    let color: String
    let x: Int
    let y: Int
    
    
    init(
        color: String,
        x: Int,
        y: Int
    ) {
        self.color = color
        self.x = x
        self.y = y
    }
    
    func name() -> String {
        return "Неизвестно"
    }
    
    func paint() -> String {
        let shapeDitais = makeShapeDitais()
        let area = makeArea()
        
        let shapeInfo =
            """
            Name: \(name())
            Color: \(color)
            Coordinates (x,y): (\(x),\(y))
            Ditails:
            \(shapeDitais)
            Area: \(area)
            """
        return shapeInfo
    }
    
    func makeShapeDitais () -> String {
        return "Неизвестно"
    }
    
    func makeArea () -> String {
        return "Неизвестно"
    }
}

class Circle: Shape {
    
    let radius: Double
    
    init(color: String, x: Int, y: Int, radius: Double) {
        self.radius = radius
        super.init(color: color, x: x, y: y)
    }
    
    override func name() -> String {
        return "Circle"
    }
    
    override func makeShapeDitais() -> String {
        return
            """
                Radius: \(radius)
            """
    }
    
    override func makeArea() -> String {
        return String(Double.pi * pow(radius, 2))
    }
}

class Squer: Shape {
    
    let sideA: Double
    let sideB: Double
    
    init (color: String, x: Int, y: Int, sideA: Double, sideB: Double){
        self.sideA = sideA
        self.sideB = sideB
        super.init(color: color, x: x, y: y)
    }
    
    override func name() -> String {
        return "Squer"
    }
    
    override func makeShapeDitais() -> String {
        return
             """
                 Side A: \(sideA)
                 Side B: \(sideB)
             """
    }
    
    override func makeArea() -> String {
        return String(sideA * sideB)
    }
    
    
    
}

class Triangle: Shape {
    
    let sideA: Double
    let sideB: Double
    let sideC: Double
    
    init (color: String, x: Int, y: Int, sideA: Double, sideB: Double, sideC: Double) {
        self.sideA = sideA
        self.sideB = sideB
        self.sideC = sideC
        super.init(color: color, x: x, y: y)
    }
    
    override func name() -> String {
        return "Triangle"
    }
    
    override func makeShapeDitais() -> String {
        return
            """
                Side A: \(sideA)
                Side B: \(sideB)
                Side C: \(sideC)
            """
    }
    
    override func makeArea() -> String {
        let p = (sideA + sideB + sideC) / 2
        let area = sqrt(p * (p - sideA) * (p - sideB) * (p - sideC))
        return String(area)
    }
}

// Без наследования
//class Shape {
//
//    let name: String
//    let color: String
//    let x: Int
//    let y: Int
//    let sideA: Double
//    let sideB: Double
//    let sideC: Double
//    let radius: Double
//
//
//    init(
//            name: String,
//            color: String,
//            x: Int,
//            y: Int,
//            sideA: Double,
//            sideB: Double,
//            sideC: Double,
//            radius: Double
//    ) {
//            self.name = name
//            self.color = color
//            self.x = x
//            self.y = y
//            self.sideA = sideA
//            self.sideB = sideB
//            self.sideC = sideC
//            self.radius = radius
//    }
//
//    func paint() -> String {
//        let shapeDitais = getShapeDitais(name)
//        let area = getArea(name)
//
//        let shapeInfo =
//            """
//            Name: \(name)
//            Color: \(color)
//            Coordinates (x,y): (\(x),\(y))
//            Ditails:
//            \(shapeDitais)
//            Area: \(area)
//            """
//        return shapeInfo
//    }
//
//    func makeDitailsForSquer() -> String {
//        return
//            """
//                Side A: \(sideA)
//                Side B: \(sideB)
//            """
//    }
//
//    func makeDitailsForCyrcle() -> String {
//        return
//            """
//                Radius: \(radius)
//            """
//    }
//
//    func makeDitailsForTriangle() -> String {
//        return
//            """
//                Side A: \(sideA)
//                Side B: \(sideB)
//                Side C: \(sideC)
//            """
//    }
//
//    func calculateSquerArea() -> Double {
//        return sideA * sideB
//    }
//
//    func calculateCyrcleArea() -> Double {
//        return Double.pi * pow(radius, 2)
//    }
//
//    func calculateTriagleArea() -> Double {
//        let p = (sideA + sideB + sideC) / 2
//        return sqrt(p * (p - sideA) * (p - sideB) * (p - sideC))
//    }
//
//    func getShapeDitais (_ name: String) -> String {
//        return switch name {
//        case "Squer":
//            makeDitailsForSquer()
//        case "Cyrcle":
//            makeDitailsForCyrcle()
//        case "Triangle":
//            makeDitailsForTriangle()
//        default:
//            "Unknown"
//        }
//    }
//
//    func getArea (_ name: String) -> String {
//        return switch name {
//        case "Squer":
//            String(calculateSquerArea())
//        case "Cyrcle":
//            String(calculateCyrcleArea())
//        case "Triangle":
//            String(calculateTriagleArea())
//        default:
//            "Unknown"
//        }
//    }
//}
