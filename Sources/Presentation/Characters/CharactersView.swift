import Domain
import SwiftUI

public struct CharactersView: View {
    @Environment(BossBellViewModel.self) private var viewModel

    @State private var editingLocation: BossLocation?

    public init() {}

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("배치된 우두머리 위치")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text(verbatim: "\(viewModel.assignedCharacterCount) / \(BossLocation.allCases.count)곳")
                                .font(.title2.bold())
                        }
                        Spacer()
                        Image(systemName: "person.2.badge.gearshape")
                            .font(.title2)
                            .foregroundStyle(Color.accentColor)
                    }
                    .padding(.vertical, 4)
                }

                Section("우두머리 위치별 부캐") {
                    ForEach(BossLocation.allCases) { location in
                        Button {
                            editingLocation = location
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: BossStyle.symbolName(for: location.boss))
                                    .foregroundStyle(BossStyle.color(for: location.boss))
                                    .frame(width: 32, height: 32)
                                    .background(
                                        BossStyle.color(for: location.boss).opacity(0.14),
                                        in: RoundedRectangle(cornerRadius: 8)
                                    )

                                VStack(alignment: .leading, spacing: 2) {
                                    HStack(spacing: 6) {
                                        Text(verbatim: location.boss.name)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                        Text(verbatim: location.name)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                    Text(verbatim: location.territory)
                                        .font(.caption)
                                        .foregroundStyle(.tertiary)
                                }

                                Spacer()

                                if let assigned = viewModel.character(for: location) {
                                    VStack(alignment: .trailing, spacing: 2) {
                                        Text(verbatim: assigned.displayLabel)
                                            .font(.caption.weight(.semibold))
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.accentColor.opacity(0.14), in: Capsule())
                                            .foregroundStyle(Color.accentColor)
                                        if let memo = assigned.memo {
                                            Text(verbatim: memo)
                                                .font(.caption2)
                                                .foregroundStyle(.secondary)
                                                .lineLimit(1)
                                        }
                                    }
                                } else {
                                    Text("미배치")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .padding(.vertical, 2)
                        }
                    }
                }
            }
            .navigationTitle("부캐 배치")
            .sheet(item: $editingLocation) { location in
                CharacterEditorSheet(location: location)
                    .environment(viewModel)
            }
        }
    }
}
