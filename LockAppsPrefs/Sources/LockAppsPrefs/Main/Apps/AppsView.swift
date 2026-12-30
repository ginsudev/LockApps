//
//  AppsView.swift
//  LockAppsPrefs
//

import Comet
import GSCore
import SwiftUI

struct AppsView: View {
    @EnvironmentObject var preferenceStorage: PreferenceStorage

    var body: some View {
        Form {
            appsSection
            appsPerRowSection
            verticalOffsetSection
        }
        .navigationTitle(Copy.apps)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                AlertRespringButton()
            }
        }
    }
}

private extension AppsView {
    var appsSection: some View {
        Section {
            AppPicker(
                selectedAppIdentifiers: $preferenceStorage.selectedApps,
                title: Copy.chooseApps,
                visibleApplicationGroup: .all
            )
        } footer: {
            Text(Copy.chooseAppsFooter)
        }
    }

    var appsPerRowSection: some View {
        Section {
            Picker(Copy.appsPerRow, selection: $preferenceStorage.appsPerRow) {
                ForEach(1...8, id: \.self) {
                    Text("\($0)")
                        .tag($0)
                }
            }
            .pickerStyle(.segmented)
        } header: {
            Text(Copy.appsPerRow)
        } footer: {
            Text(Copy.appsPerRowFooter)
        }
    }

    var verticalOffsetSection: some View {
        Section {
            DetailedSlider(value: $preferenceStorage.verticalOffset, range: 0...500, title: Copy.verticalOffset)
        } footer: {
            Text(Copy.verticalOffsetFooter)
        }
    }
}

struct AppsView_Previews: PreviewProvider {
    static var previews: some View {
        AppsView()
            .environmentObject(PreferenceStorage())
    }
}
