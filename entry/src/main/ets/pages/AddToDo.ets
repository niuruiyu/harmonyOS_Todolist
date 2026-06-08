import PreferencesUtil from '../utils/PerferencesUtil';
import router from '@ohos.router';
import { TodoItem } from '../model/ToDoItem';

@Entry
@Component
struct AddTodo {
  @State content: string = '';

  async addTodo(): Promise<void> {
    if (!this.content.trim()) return;

    const list: TodoItem[] = await PreferencesUtil.getTodoList();

    const newItem: TodoItem = {
      id: Date.now(),
      content: this.content,
      completed: false
    };

    list.push(newItem);
    await PreferencesUtil.saveTodoList(list);
    router.back();
  }

  build() {
    Column() {
      Text("新增任务")
        .fontSize(26)
        .margin(20);

      TextInput({ placeholder: "请输入任务内容" })
        .width('90%')
        .height(40)
        .border({ width: 1 })
        .margin(10)
        .onChange((v: string) => this.content = v);

      Row({ space: 20 }) {
        Button("取消").onClick(() => router.back());
        Button("保存")
          .backgroundColor('#0088ff')
          .onClick(() => this.addTodo());
      }
      .margin(20);
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fff');
  }
}

export default AddTodo;