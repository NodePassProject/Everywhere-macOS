//
//  EverywhereApp.swift
//  Everywhere
//
//  Created by NodePassProject on 5/2/26.
//

import SwiftUI

enum WindowID: String {
    case main
    case configEditor = "config-editor"
    case acknowledgements = "acknowledgements"
}

@main
struct EverywhereApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        Window("Everywhere", id: WindowID.main.rawValue) {
            ContentView()
                .frame(minWidth: 800, minHeight: 600)
        }
        .windowResizability(.contentSize)
        .windowStyle(.hiddenTitleBar)
        .commands {
            CommandGroup(before: .help) {
                CommunityMenuItems()
                Divider()
                PrivacyPolicyMenuItem()
                AcknowledgementsMenuItem()
            }
        }

        WindowGroup(
            "Edit Configuration",
            id: WindowID.configEditor.rawValue,
            for: UUID.self
        ) { $configurationID in
            ConfigEditorWindow(configurationID: configurationID)
        }
        .defaultSize(width: 800, height: 600)
        .commandsRemoved()

        Window("Acknowledgements", id: WindowID.acknowledgements.rawValue) {
            AcknowledgementView()
        }
        .defaultSize(width: 600, height: 480)
        .commandsRemoved()

        Settings {
            SettingsView()
        }
    }
}

private struct CommunityMenuItems: View {
    var body: some View {
        Link(destination: URL(string: "https://core-tutorial.everywhere-proxy.com")!) {
            Label("Core Tutorial", systemImage: "book")
        }
        Link(destination: URL(string: "https://t.me/everywhere_proxy")!) {
            Label {
                Text("Join Telegram Group")
            } icon: {
                Image("TelegramSymbol")
            }
        }
    }
}

private struct PrivacyPolicyMenuItem: View {
    /// The policy page in the language the app is running in.
    private var url: URL {
        let locale = switch Bundle.main.preferredLocalizations.first {
        case "zh-Hans": "/zh"
        case "ru": "/ru"
        default: ""
        }
        return URL(string: "https://core-tutorial.everywhere-proxy.com\(locale)/everywhere/privacy/")!
    }

    var body: some View {
        Link(destination: url) {
            Label("Privacy Policy", systemImage: "hand.raised")
        }
    }
}

private struct AcknowledgementsMenuItem: View {
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Button {
            openWindow(id: WindowID.acknowledgements.rawValue)
        } label: {
            Label("Acknowledgements", systemImage: "heart")
        }
    }
}
