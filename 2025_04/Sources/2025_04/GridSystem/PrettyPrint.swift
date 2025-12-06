
public protocol PrettyPrintable {
    var pretty:String {get}
    func pp()
}

public extension PrettyPrintable {
    func pp() {
        print(pretty)
    }
}

// public extension Sequence where Element:PrettyPrintable {
//     func pp() {
//         pp("")
//     }

//     func pp(_ prefix:String = "") {
//         print("[ ", terminator: "")
//         if !prefix.isEmpty {
//             print("\(prefix) ", terminator: "")
//         }
//         self.forEach { item in
//             print(item.pretty, terminator: " ")
//         }
//         print(" ]")
//     }
// }


public extension Sequence where Element:Comparable {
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
        for item in tmp {
            print(item, terminator: " ")
        }
        print()
        print("-------------------")
    } else {
                print("[ ", terminator: "")
        if !prefix.isEmpty {
            print("\(prefix) ", terminator: "")
        }
        self.forEach { item in
            print(item, terminator: " ")
        }
        print(" ]")
    }

    }
}