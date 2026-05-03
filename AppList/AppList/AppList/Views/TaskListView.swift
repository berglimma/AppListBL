import Foundation
import FirebaseFirestore
import SwiftUI
import Combine

struct TaskListView: View {

    @StateObject private var vm = TaskViewModel()
    @State private var newTask = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                HStack {
                    Text("Minhas Tarefas")
                        .font(.largeTitle)
                        .bold()

                    Spacer()

                    NavigationLink {
                        DashboardView(tasks: vm.tasks)
                    } label: {
                        Image(systemName: "chart.bar.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(14)
                    }
                }
                .padding(.horizontal)

                HStack(spacing: 10) {
                    TextField("Digite uma nova tarefa", text: $newTask)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(14)

                    Button {
                        withAnimation(.spring()) {
                            vm.addTask(title: newTask)
                            newTask = ""
                        }
                    } label: {
                        Image(systemName: "plus")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(14)
                    }
                }
                .padding(.horizontal)

                if vm.tasks.isEmpty {
                    Spacer()

                    VStack(spacing: 12) {
                        Image(systemName: "checklist")
                            .font(.system(size: 60))
                            .foregroundColor(.secondary)

                        Text("Nenhuma tarefa cadastrada")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }

                    Spacer()
                } else {
                    List {
                        ForEach(Array(vm.tasks.enumerated()), id: \.element.id) { index, task in
                            TaskRowView(
                                number: index + 1,
                                task: task
                            ) {
                                vm.toggle(task: task)
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        .onDelete(perform: vm.delete)
                    }
                    .listStyle(.plain)
                    .animation(.easeInOut, value: vm.tasks.count)
                }
            }
            .background(Color(.systemBackground))
            .onAppear {
                vm.startListening()
            }
        }
    }
}
