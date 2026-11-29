# مثال 716759 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter early, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716759-words-early-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar jumps code"), "codecode", "حالة 2")
تأكد_يساوي(ف("radar pencil loop river market code"), "codecode", "حالة 3")
تأكد_يساوي(ف("rocket silver apple radar orange pencil code"), "codecode", "حالة 4")
تأكد_يساوي(ف("window rocket radar ocean quick apple kayak"), "kayakkayak", "حالة 5")
