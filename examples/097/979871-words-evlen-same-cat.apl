# مثال 979871 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979871-words-evlen-same-cat.apl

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
      r.أضف(w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil planet window"), "pencilplanetwindow", "حالة 2")
تأكد_يساوي(ف("quick tent noon moon jumps"), "tentnoonmoon", "حالة 3")
تأكد_يساوي(ف("silver apple yellow market silver data summer"), "silveryellowmarketsilverdatasummer", "حالة 4")
تأكد_يساوي(ف("market window summer tree level purple garden yellow"), "marketwindowsummertreepurplegardenyellow", "حالة 5")
