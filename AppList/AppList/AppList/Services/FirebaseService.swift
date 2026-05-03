import Foundation
import FirebaseFirestore

class FirebaseService {

    private let db = Firestore.firestore()

    func listenTasks(completion: @escaping ([TaskItem]) -> Void) -> ListenerRegistration {
        return db.collection("tarefas")
            .order(by: "createdAt", descending: false)
            .addSnapshotListener { snapshot, error in

                if let error = error {
                    print("Erro ao buscar tarefas: \(error.localizedDescription)")
                    completion([])
                    return
                }

                let tasks = snapshot?.documents.map { doc in
                    let data = doc.data()

                    return TaskItem(
                        id: doc.documentID,
                        title: data["title"] as? String ?? "",
                        isDone: data["isDone"] as? Bool ?? false,
                        createdAt: (data["createdAt"] as? Timestamp)?.dateValue() ?? Date()
                    )
                } ?? []

                completion(tasks as! [TaskItem])
            }
    }

    func addTask(title: String) {
        db.collection("tarefas").addDocument(data: [
            "title": title,
            "isDone": false,
            "createdAt": Timestamp(date: Date())
        ])
    }

    func toggleTask(id: String, isDone: Bool) {
        db.collection("tarefas").document(id).updateData([
            "isDone": isDone
        ])
    }

    func deleteTask(id: String) {
        db.collection("tarefas").document(id).delete()
    }
}
