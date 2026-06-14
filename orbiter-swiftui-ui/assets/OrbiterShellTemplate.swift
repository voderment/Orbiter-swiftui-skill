import SwiftUI

struct OrbiterWorkspaceShell<Sidebar: View, Content: View, Inspector: View>: View {
    private let sidebar: Sidebar
    private let content: Content
    private let inspector: Inspector

    init(
        @ViewBuilder sidebar: () -> Sidebar,
        @ViewBuilder content: () -> Content,
        @ViewBuilder inspector: () -> Inspector
    ) {
        self.sidebar = sidebar()
        self.content = content()
        self.inspector = inspector()
    }

    var body: some View {
        NavigationSplitView {
            sidebar
                .background(OrbiterColor.sidebar.ignoresSafeArea())
                .navigationSplitViewColumnWidth(min: 220, ideal: 260)
        } detail: {
            HSplitView {
                content
                    .frame(minWidth: 620)
                    .background(OrbiterColor.canvas)

                inspector
                    .frame(minWidth: 320, idealWidth: 360, maxWidth: 420)
                    .background(OrbiterColor.sidebar)
            }
        }
    }
}

struct OrbiterAppHeader<Tabs: View, Actions: View>: View {
    var title: String
    var subtitle: String
    @ViewBuilder var tabs: Tabs
    @ViewBuilder var actions: Actions

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.title3.weight(.semibold))
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(OrbiterColor.textMuted)
                        .lineLimit(1)
                }

                Spacer()
                actions
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)

            HStack {
                tabs
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)

            OrbiterDivider()
        }
        .background(OrbiterColor.panel)
    }
}

struct OrbiterHeaderTabBar<Selection: Hashable>: View {
    @Binding var selection: Selection
    var items: [OrbiterSegmentedTextControl<Selection>.Item]

    var body: some View {
        OrbiterSegmentedTextControl(selection: $selection, items: items)
            .frame(maxWidth: 420)
    }
}
