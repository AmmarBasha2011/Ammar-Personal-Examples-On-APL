# مثال 717331 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717331-words-exact-same-cat.apl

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
    لو طول(w) == 3:
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown kayak garden"), "", "حالة 2")
تأكد_يساوي(ف("night pencil data quick bridge"), "", "حالة 3")
تأكد_يساوي(ف("market data purple radar tent dog fox"), "dogfox", "حالة 4")
تأكد_يساوي(ف("winter eye winter dog orange cloud star fox jumps"), "eyedogfox", "حالة 5")
