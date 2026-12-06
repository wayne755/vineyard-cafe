// 메뉴와 가격 — 손님 화면(index.html)과 바리스타 화면(barista.html)이 함께 씁니다.
// 가격이나 메뉴를 바꾸려면 이 파일만 고치면 양쪽 화면에 동시에 반영됩니다.
//
// temps: 고를 수 있는 온도. 하나만 적으면 손님 화면에서 선택 없이 그 온도로 고정됩니다.
window.MENU = [
  // Coffee & Matcha
  { id: "americano", name: "Americano", price: 2, temps: ["HOT", "ICE"] },
  { id: "cafe-latte", name: "Cafe Latte", price: 3, temps: ["HOT", "ICE"] },
  { id: "vanilla-latte", name: "Vanilla Latte", price: 3, temps: ["ICE"] },
  { id: "matcha", name: "Matcha", price: 3, temps: ["ICE"] },

  // Teas
  { id: "mango-green-tea", name: "Mango Green Tea", price: 3, temps: ["ICE"] },
  { id: "strawberry-green-tea", name: "Strawberry Green Tea", price: 3, temps: ["ICE"] },
  { id: "tea", name: "Assorted Teas", price: 1, temps: ["HOT"] },

  // Kid's Drinks
  { id: "boba-milk", name: "Brown Sugar Boba Milk", price: 3, temps: ["ICE"] },
  { id: "choco-milk", name: "Chocolate Milk", price: 3, temps: ["ICE"] },
];
