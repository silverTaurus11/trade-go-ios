import Foundation

extension Array where Element: Hashable {
    func unique() -> [Element] {
        var seen = Set<Element>()
        return self.filter { seen.insert($0).inserted }
    }

    mutating func removeDuplicates() {
        self = self.unique()
    }
}
