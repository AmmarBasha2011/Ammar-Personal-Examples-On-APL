# مثال 191218 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق عكس الكلمة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191218-words-exact-rev-join.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket purple"), "tekcor elprup", "حالة 2")
تأكد_يساوي(ف("cloud apple eye banana"), "ananab", "حالة 3")
تأكد_يساوي(ف("planet kayak river ocean tent over market code"), "tenalp tekram", "حالة 4")
تأكد_يساوي(ف("forest fox list kayak radar purple level"), "tserof elprup", "حالة 5")
