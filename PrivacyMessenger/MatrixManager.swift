import Foundation
import MatrixSDK

class MatrixManager {
    func testConnection() {
        guard let url = URL(string: "https://matrix.org") else {
            print("MatrixSDK ERROR: invalid URL")
            return
        }
        
        let client = MXRestClient(homeserverURL: url, unrecognizedCertificateHandler: nil)
        print("MatrixSDK loaded")
    }
}
