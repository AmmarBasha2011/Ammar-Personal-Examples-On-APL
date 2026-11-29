# مثال 717431 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717431-words-nothe-last-first.apl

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
    لو w != "the":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy orange"), "y", "حالة 2")
تأكد_يساوي(ف("light forest orange purple planet"), "t", "حالة 3")
تأكد_يساوي(ف("forest silver jumps purple list"), "t", "حالة 4")
تأكد_يساوي(ف("quick radar fox stone pencil silver planet radar"), "k", "حالة 5")
