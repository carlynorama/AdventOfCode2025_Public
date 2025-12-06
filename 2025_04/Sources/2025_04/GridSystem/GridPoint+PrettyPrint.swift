

extension GridPoint:PrettyPrintable {
    public var pretty:String {
        "(\(x), \(y))"
    }
}



public extension Sequence<GridPoint> {
    func pp() {
        pp(sort:true)
    }
    func pp(_ prefix:String = "", sort:Bool = false) {
        if sort {
        print("-------------------")
        if !prefix.isEmpty {
            print("\(prefix)")
        }
        let tmp = Array(self).sorted()
        var lastY = 0
        for item in tmp {
            if item.y != lastY {
                lastY = item.y 
                print("")
            }
            print("\(item.pretty)", terminator: " ")
        }
        print()
        print("-------------------")
    } else {
                print("[ ", terminator: "")
        if !prefix.isEmpty {
            print("\(prefix) ", terminator: "")
        }
        self.forEach { item in
            print("(\(item.x), \(item.y))", terminator: " ")
        }
        print(" ]")
    }

    }
}