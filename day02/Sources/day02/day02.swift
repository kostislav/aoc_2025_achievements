import Foundation

@main
struct day02 {
    static func main() {
        let filename = CommandLine.arguments[1]
        let data = try! String(contentsOf: URL(fileURLWithPath: filename), encoding: .utf8)
        let ranges = data
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: ",")
            .map { 
                let parts = $0.split(separator: "-").map { Int($0)! }
                return parts[0]...parts[1]
            }
        let xex = ranges
            .lazy
            .flatMap { range in 
                range
                    .lazy
                    .filter {
                        let number = String($0)
                        let splitPoint = number.index(number.startIndex, offsetBy: number.count / 2)
                        return number.prefix(upTo: splitPoint) == number.suffix(from: splitPoint)
                    }
            }
            .reduce(0, +)
        print(xex)
    }
}
