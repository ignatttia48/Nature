# Nature｜觀察記錄

練習用 SwiftUI 模仿一頁現有 App。這次選的是 iNaturalist 的橙帶藍尺蛾觀察記錄。兩張參考圖分別是同一頁的上半部與下半部。

## 執行與展示

用 Xcode 開啟 `Nature.xcodeproj`，選 iOS 17 以上的 iPhone 模擬器，按 ⌘R。

1. 先看觀察者、日期、照片和物種名稱。
2. 向上滑到地圖和資料品質區。上方的「觀察記錄」會留在原位。
3. 點最下方的 URL，開啟原始觀察記錄。外部網站需要網路。

## 程式怎麼排版

| 檔案 | 負責的內容 |
| --- | --- |
| Nature/NatureApp.swift | 顯示第一個畫面 `ContentView` |
| Nature/ContentView.swift | 用 `VStack` 上下排列各區，用 `HStack` 並排頭像、帳號與日期 |
| Nature/DetailsView.swift | 用 `ZStack` 將三個勾號放在綠線上，再用 `InfoRow` 顯示各筆資料 |

照片、頭像、物種縮圖和地圖取自參考截圖，放在 Assets。箭頭、星號等圖示使用 SF Symbols。頭像先用 `frame` 設定大小，再用 `clipShape(Circle())` 裁成圓形。

這是靜態頁面。地圖、工具列及分頁圖示只展示外觀，網址以 Markdown 連結實作。背景採用系統顏色，會配合淺色與深色模式。
