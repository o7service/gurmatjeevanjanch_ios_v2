
import Combine
import Foundation

class Loader: ObservableObject {
    static let shared = Loader()
    
    @Published var isLoading: Bool = false
    
    private init() {}
    
    func show() {
        print("🔄 Loader show triggered")
        DispatchQueue.main.async
        {
            self.isLoading = true
        }
    }
    
    func hide() {
        print("✅ Loader hide triggered")
        DispatchQueue.main.async {
            self.isLoading = false
        }
    }
}
