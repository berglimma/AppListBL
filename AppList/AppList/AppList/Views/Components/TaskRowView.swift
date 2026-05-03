import SwiftUI

struct TaskRowView: View {

    let number: Int
    let task: TaskItem
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {

            Text("\(number).")
                .font(.headline)
                .foregroundColor(.secondary)
                .frame(width: 35, alignment: .leading)

            Button {
                onToggle()
            } label: {
                Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(task.isDone ? Color("greendark") : .gray)
                    .scaleEffect(task.isDone ? 1.1 : 1.0)
                    .animation(.spring(), value: task.isDone)
            }
            .buttonStyle(.plain)

            Text(task.title)
                .font(.body)
                .foregroundColor(task.isDone ? .secondary : .primary)
                .strikethrough(task.isDone, color: .secondary)

            Spacer()
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 4)
        .padding(.vertical, 4)
    }
}
