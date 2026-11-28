//
//  AppRouter.swift
//  Everywhere
//
//  Created by NodePassProject on 11/27/26.
//

import AppKit
import SwiftUI

final class AppRouter {
    static let shared = AppRouter()

    private var openWindow: OpenWindowAction?
    private var pendingEditorID: UUID?

    private init() {}

    func attach(_ action: OpenWindowAction) {
        openWindow = action
        if let id = pendingEditorID {
            pendingEditorID = nil
            showEditor(for: id)
        }
    }

    func open(_ configuration: Configuration) {
        guard openWindow != nil else {
            pendingEditorID = configuration.id
            return
        }
        showEditor(for: configuration.id)
    }

    private func showEditor(for id: UUID) {
        NSApp.activate()
        openWindow?(id: WindowID.configEditor.rawValue, value: id)
    }
}
