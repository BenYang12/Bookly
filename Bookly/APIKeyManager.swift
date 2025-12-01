import Foundation





enum APIKeyManager {
    static var googleBooksAPIKey: String {
        guard
            let url = Bundle.main.url(forResource: "Keys", withExtension: "plist"),
        
            let data = try? Data(contentsOf: url),
            
            let dict = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any], //order matters here, fixed
            
            let key = dict["GOOGLE_BOOKS_API_KEY"] as? String
        else {
            fatalError("Missing key in Keys.plist.")
        }
        return key
    }
}
