import Foundation


//helper function i need for some reason
extension String {
    var asSecureURLString: String {
        self.replacingOccurrences(of: "http://", with: "https://")
    }
}
