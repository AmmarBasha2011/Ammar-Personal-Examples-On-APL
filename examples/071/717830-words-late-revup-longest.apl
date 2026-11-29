# مثال 717830 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter late, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717830-words-late-revup-longest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market data lazy"), "TEKRAM", "حالة 2")
تأكد_يساوي(ف("planet bridge data winter forest night"), "TENALP", "حالة 3")
تأكد_يساوي(ف("bridge window star fox apple stone summer"), "WODNIW", "حالة 4")
تأكد_يساوي(ف("window yellow level apple winter pencil tent data"), "WODNIW", "حالة 5")
