# مثال 717789 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter late, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717789-words-late-tail-longest.apl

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
    لو w[0] >= "m":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest night"), "ight", "حالة 2")
تأكد_يساوي(ف("apple list tree night item level"), "ight", "حالة 3")
تأكد_يساوي(ف("moon winter apple purple lazy brown loop apple"), "inter", "حالة 4")
تأكد_يساوي(ف("data code noon banana market banana eye rocket night"), "arket", "حالة 5")
