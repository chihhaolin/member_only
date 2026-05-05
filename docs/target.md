# Project: Members Only!（會員專屬俱樂部）

來源：[The Odin Project — Members Only](https://www.theodinproject.com/lessons/ruby-on-rails-members-only)

## 專案目標
建立一個 Ruby on Rails 應用程式，實作完整的使用者驗證系統，讓使用者只能存取被授權的區域。最終做出一個「專屬會員俱樂部」網站，會員可以在站內發表匿名貼文。

- 已登入的會員：可以看到每篇貼文的內容，**也可以看到作者是誰**。
- 未登入的訪客：可以看到貼文內容，**但看不到作者**，只能猜誰寫的。

## 介紹
這是一個練習身份驗證（Authentication）與授權（Authorization）的專案。重點不是貼文功能本身，而是練習：
- 使用 Devise 建立使用者註冊／登入系統
- 用 `before_action` 控制 controller 動作的存取權限
- 在 view 中根據登入狀態決定要顯示哪些資訊
- 建立 User 與 Post 之間的關聯（一個 User 有多篇 Post）

## 功能需求

### 基礎建置（Basic setup）
- [ ] 規劃資料模型（Data Models）
  - `User`：name、email、password 等基本欄位
  - `Post`：與 User 有關聯（`user_id` 為外鍵）
- [ ] 建立新的 Rails app 並建立 GitHub repo
- [ ] 更新 README
- [ ] 在 Gemfile 加入 **Devise**，並依官方 README 完成安裝設定

### 驗證與貼文（Authentication and Posts）
- [ ] 建立 `Post` model 與 `PostsController`
- [ ] 在 routes 中只允許 `:new`、`:create`、`:index` 三個動作
- [ ] 在 `PostsController` 最上方使用 `before_action`，限制 `#new` 與 `#create` 只有登入使用者可使用
- [ ] 實作 `#new` 動作，並在 `app/views/posts/new.html.erb` 撰寫建立 Post 的表單
- [ ] 實作 `#create` 動作：
  - 根據當前登入的使用者自動設定貼文的 `user_id`
  - 成功後 redirect 至 index 頁
- [ ] 實作 `#index` 動作與對應的 view，列出所有貼文
- [ ] 在 index view 加入邏輯：**只有在使用者登入時，才顯示作者姓名**

### 驗收測試
- [ ] 登入後新增幾篇祕密貼文
- [ ] 登出後到 index 頁，應該只看到貼文內容、看不到作者名字
- [ ] 重新登入後，作者名字應該要出現

## 加分項目（Extra credit）
- 加入個人風格的 UI／樣式設計
- 不照建議步驟，自己從零規劃並完成

## 不在本專案範圍
- 編輯（edit）與刪除（destroy）貼文功能不需要實作

## 補充資源
- Railscasts #250 — Authentication from Scratch
- Railscasts #274 — Remember Me & Reset Password
- A Twitter Clone Lets Build with Ruby on Rails（Part 1 & Part 2）

## 技術棧建議
- Ruby on Rails
- Devise（驗證）
- SQLite / PostgreSQL（依個人偏好）
- ERB views（或可改用其他模板）