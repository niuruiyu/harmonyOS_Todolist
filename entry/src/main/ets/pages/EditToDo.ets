import PreferencesUtil from '../utils/PerferencesUtil';
import router from '@ohos.router';
import { TodoItem } from '../model/ToDoItem';

interface EditParams {
  id: number;
  content: string;
}
@Entry
@Component
struct EditTodo {
  @State content: string = '';
  private itemId: number = 0;

  aboutToAppear(): void {
    const params = router.getParams() as EditParams;
    this.itemId = params.id;
    this.content = params.content;
  }

  async saveEdit(): Promise<void> {
    const list: TodoItem[] = await PreferencesUtil.getTodoList();

    const newList = list.map((item: TodoItem) => {
      if (item.id === this.itemId) {
        return {
          id: item.id,
          content: this.content,
          completed: item.completed
        };
      }
      return item;
    });

    await PreferencesUtil.saveTodoList(newList);
    router.back();
  }

  build() {
    Column() {
      Text("编辑任务")
        .fontSize(26)
        .margin(20);

      TextInput({ text: this.content })
        .width('90%')
        .height(40)
        .border({ width: 1 })
        .margin(10)
        .onChange((v: string) => this.content = v);

      Row({ space: 20 }) {
        Button("取消").onClick(() => router.back());
        Button("保存")
          .backgroundColor('#0088ff')
          .onClick(() => this.saveEdit());
      }
      .margin(20);
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fff');
  }
}

export default EditTodo;