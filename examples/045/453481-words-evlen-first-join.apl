# مثال 453481 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453481-words-evlen-first-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) % 2 == 0:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree star loop"), "t s l", "حالة 2")
تأكد_يساوي(ف("planet summer star silver the fox"), "p s s s", "حالة 3")
تأكد_يساوي(ف("dog loop eye window summer"), "l w s", "حالة 4")
تأكد_يساوي(ف("kayak level over data brown summer lazy purple"), "o d s l p", "حالة 5")
