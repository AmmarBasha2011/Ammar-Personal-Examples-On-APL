# مثال 979707 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979707-words-evlen-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("light"), "", "حالة 2")
تأكد_يساوي(ف("window quick bridge banana light"), "WINDOW BRIDGE BANANA", "حالة 3")
تأكد_يساوي(ف("jumps silver list lazy window ocean"), "SILVER LIST LAZY WINDOW", "حالة 4")
تأكد_يساوي(ف("bridge market star quick light yellow"), "BRIDGE MARKET STAR YELLOW", "حالة 5")
