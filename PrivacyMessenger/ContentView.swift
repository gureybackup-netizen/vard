import SwiftUI

struct ContentView: View {
    @State private var status: String = "Loading..."
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            VStack {
                Text("Pipeline OK")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Spacer()
                
                Text(status)
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
            }
        }
        .onAppear {
            MatrixManager().testConnection()
            status = "MatrixSDK loaded"
        }
    }
}
