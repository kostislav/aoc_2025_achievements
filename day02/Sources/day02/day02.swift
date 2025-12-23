import Foundation

@main
struct day02 {
    static func main() {
        let ranges = readData(filename: CommandLine.arguments[1])
        print("part1: \(part1(ranges: ranges))")
        print("part2: \(part2(ranges: ranges))")
    }

    static func readData(filename: String) -> [ClosedRange<Int>] {
        let data = try! String(contentsOf: URL(fileURLWithPath: filename), encoding: .utf8)
        return data
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: ",")
            .map { 
                let parts = $0.split(separator: "-").map { Int($0)! }
                return parts[0]...parts[1]
            }
    }

    static func part1(ranges: [ClosedRange<Int>]) -> Int {
        return ranges
            .lazy
            .flatMap { range in 
                range
                    .lazy
                    .filter { 
                        let number = String($0)
                        return isRepeating(number: number, numRepeats: 2)
                    }
            }
            .reduce(0, +)
    }

    static func part2(ranges: [ClosedRange<Int>]) -> Int {
        return ranges
            .lazy
            .flatMap { range in 
                range
                    .lazy
                    .filter {
                        let number = String($0)
                        return number.count > 1 && (2...number.count).contains { isRepeating(number: number, numRepeats: $0) }
                    }
            }
            .reduce(0, +)
    }

    static func isRepeating(number: String, numRepeats: Int) -> Bool {
        let prefix = String(number.prefix(upTo: number.index(number.startIndex, offsetBy: number.count / numRepeats)))
        return String(repeating: prefix, count: numRepeats) == number
    }
}
