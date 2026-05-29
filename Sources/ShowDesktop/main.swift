import SwiftUI
import KeyboardShortcuts
@main
struct ShowDesktopApp: App {

    init(){
        KeyboardShortcuts.onKeyDown(for: .showDesktop) {
            print("Showing Desktop...")
        }
    }


    var body: some Scene {
        MenuBarExtra(
            "Show Desktop",
            systemImage: "desktopcomputer"
        ){
            ContentView()
        }
        .menuBarExtraStyle(.window)
    }
}

struct ContentView: View {
    @State private var isHovered = false

    var body: some View {
        VStack(alignment: .leading){
            Button {
                print("test")
            } label: {
                Label("Show Desktop",systemImage: "desktopcomputer")
            }
            .buttonStyle(MenuRowButtonStyle())

            Button {
                print("test 2")
            } label: {
                Label("Restore Windows", systemImage: "arrow.up.arrow.down")
            }
            .buttonStyle(MenuRowButtonStyle())

        Divider()

            Button {
                NSApplication.shared.terminate(nil)
            } label: {
                Label("Quit", systemImage: "x.circle")
            }
            .buttonStyle(MenuRowButtonStyle())

        }
        .padding(.vertical, 8)
        .padding(.horizontal, 5)
    }
}


struct MenuRowButtonStyle: ButtonStyle {
    @State private var isHovered = false
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)        
            .foregroundStyle(isHovered ? .white : .primary)
            .background(isHovered ? Color.accentColor : .clear)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .opacity(configuration.isPressed ? 0.8 : 1.0)
            .onHover{ hovering in 
                isHovered = hovering
            
            }
    }
}

extension KeyboardShortcuts.Name {
    static let showDesktop = Self(
        "showDesktop",
        default: .init(.d, modifiers: [.command, .shift])
    )
}