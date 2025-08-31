import Foundation
import SwiftUI

struct EndlessEntryScreen: View {
    @StateObject private var loader: EndlessWebLoader

    init(loader: EndlessWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            EndlessWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                EndlessProgressIndicator(value: percent)
            case .failure(let err):
                EndlessErrorIndicator(err: err)
            case .noConnection:
                EndlessOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct EndlessProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            EndlessLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct EndlessErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct EndlessOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
