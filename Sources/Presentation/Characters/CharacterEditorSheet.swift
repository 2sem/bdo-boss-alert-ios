import Domain
import SwiftUI

public struct CharacterEditorSheet: View {
    @Environment(BossBellViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    public let location: BossLocation

    @State private var characterName: String = ""
    @State private var selectedClass: String?
    @State private var memo: String = ""

    public init(location: BossLocation) {
        self.location = location
    }

    private var existing: CharacterAssignment? {
        viewModel.character(for: location)
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section("출현 위치") {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(verbatim: location.boss.name)
                                .font(.headline)
                            Text(verbatim: "· \(location.name)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        Text(verbatim: "\(location.territory) · \(location.detailHint)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 2)
                }

                Section {
                    TextField("캐릭터 이름 (선택)", text: $characterName)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    TextField("메모 (선택, 예: 말 대기 / 정제수)", text: $memo)
                } header: {
                    Text("배치 캐릭터 정보")
                } footer: {
                    Text("이름을 비워두면 클래스명 또는 '배치된 캐릭터'로 표시됩니다.")
                }

                Section("클래스 (선택)") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 76), spacing: 8)], spacing: 8) {
                        classChip(title: "선택 안 함", value: nil)
                        ForEach(CharacterAssignment.suggestedClasses, id: \.self) { cls in
                            classChip(title: cls, value: cls)
                        }
                    }
                    .padding(.vertical, 4)
                }

                if existing != nil {
                    Section {
                        Button(role: .destructive) {
                            viewModel.removeCharacter(at: location)
                            dismiss()
                        } label: {
                            HStack {
                                Spacer()
                                Text("배치 해제")
                                Spacer()
                            }
                        }
                    }
                }
            }
            .navigationTitle("부캐 배치 설정")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("취소") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("저장") {
                        let assignment = CharacterAssignment(
                            location: location,
                            characterName: characterName,
                            characterClass: selectedClass,
                            memo: memo
                        )
                        viewModel.saveCharacter(assignment)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
            .onAppear {
                if let existing {
                    characterName = existing.characterName ?? ""
                    selectedClass = existing.characterClass
                    memo = existing.memo ?? ""
                }
            }
        }
    }

    private func classChip(title: String, value: String?) -> some View {
        let isSelected = selectedClass == value
        return Button {
            selectedClass = value
        } label: {
            Text(verbatim: title)
                .font(.caption.weight(isSelected ? .semibold : .regular))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(isSelected ? Color.accentColor.opacity(0.18) : Color(.secondarySystemFill))
                .foregroundStyle(isSelected ? Color.accentColor : .primary)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(isSelected ? Color.accentColor : .clear, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
