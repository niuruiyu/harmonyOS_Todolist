import PreferencesUtil from '../utils/PerferencesUtil';
import router from '@ohos.router';
import { TodoItem } from '../model/ToDoItem';

@Entry
@Component
struct Index {
  @State todoList: TodoItem[] = [];

  async aboutToAppear(): Promise<void> {
    await this.loadData();
  }
  async onPageShow(): Promise<void> {
    await this.loadData()
  }
  async loadData(): Promise<void> {
    const data = await PreferencesUtil.getTodoList();
    this.todoList = data;
  }

  async deleteTodo(id: number): Promise<void> {
    this.todoList = this.todoList.filter((item: TodoItem) => item.id !== id);
    await PreferencesUtil.saveTodoList(this.todoList);
  }

  async toggleComplete(id: number): Promise<void> {
    this.todoList = this.todoList.map((item: TodoItem) => {
      if (item.id === id) {
        return {
          id: item.id,
          content: item.content,
          completed: !item.completed
        };
      }
      return item;
    });
    await PreferencesUtil.saveTodoList(this.todoList);
  }

  build() {
    Column() {
      Text("待办备忘录")
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .margin(25);

      Button("+ 新增任务")
        .width('90%')
        .backgroundColor('#0088ff')
        .onClick(() => {
          router.pushUrl({ url: 'pages/AddToDo' })
            .catch(() => {
              console.error('页面跳转失败：');
            });;
        })
        .margin({ bottom: 15 });

      List({ space: 20 }) {
        ForEach(this.todoList, (item: TodoItem) => {
          ListItem() {
            Row() {
              Checkbox()
                .select(item.completed)
                .onChange(() => this.toggleComplete(item.id))
                .margin(10);

              Text(item.content)
                .fontSize(18)
                .decoration({ type: item.completed? TextDecorationType.LineThrough : TextDecorationType.None })
                .flexGrow(1);

              Button("编辑")
                .width(50)
                .backgroundColor('#555555')
                .onClick(() => {
                  router.pushUrl({
                    url: 'pages/EditToDo',
                    params: { id: item.id, content: item.content }
                  });
                });

              Button("删除")
                .width(50)
                .backgroundColor('#ff4444')
                .onClick(() => this.deleteTodo(item.id))
                .margin({ left: 10 });
            }
            .width('100%')
            .backgroundColor('#f5f5f5')
            .borderRadius(8)
            .padding(5);
          }
        })
      }
      .width('100%')
      .padding(10);
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#ffffff');
  }
}

export default Index;