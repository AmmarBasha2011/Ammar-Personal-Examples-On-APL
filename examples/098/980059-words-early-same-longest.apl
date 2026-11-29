# مثال 980059 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter early, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980059-words-early-same-longest.apl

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
    لو w[0] < "m":
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick item cloud"), "cloud", "حالة 2")
تأكد_يساوي(ف("item cloud fox orange market window"), "cloud", "حالة 3")
تأكد_يساوي(ف("orange moon market garden bridge planet ocean data"), "garden", "حالة 4")
تأكد_يساوي(ف("garden rocket eye tent dog moon lazy pencil cloud"), "garden", "حالة 5")
