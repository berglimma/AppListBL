import Foundation
import FirebaseFirestore
import SwiftUI
import Combine

class TaskViewModel: ObservableObject {

    @Published var tasks: [TaskItem] = []

    private let service = FirebaseService()
    private var listener: ListenerRegistration?

    deinit {
        listener?.remove()
    }

    func startListening() {
        listener?.remove()

        listener = service.listenTasks { [weak self] tasks in
            DispatchQueue.main.async {
                withAnimation(.easeInOut) {
                    self?.tasks = tasks.sorted { $0.createdAt < $1.createdAt }
                }
            }
        }
    }

    func addTask(title: String) {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanTitle.isEmpty else { return }

        service.addTask(title: cleanTitle)
    }

    func toggle(task: TaskItem) {
        withAnimation(.spring()) {
            service.toggleTask(id: task.id, isDone: !task.isDone)
        }
    }

    func delete(at offsets: IndexSet) {
        offsets.forEach { index in
            let task = tasks[index]
            service.deleteTask(id: task.id)
        }
    }
}

