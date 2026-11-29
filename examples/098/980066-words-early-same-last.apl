# مثال 980066 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter early, map same, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980066-words-early-same-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the star"), "", "حالة 2")
تأكد_يساوي(ف("summer moon moon eye tree over"), "eye", "حالة 3")
تأكد_يساوي(ف("dog bridge planet bridge forest radar radar"), "forest", "حالة 4")
تأكد_يساوي(ف("code apple window tree apple pencil list apple"), "apple", "حالة 5")
