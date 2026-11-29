# مثال 454379 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454379-words-nothe-first-distinct.apl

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
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("radar winter purple"), 3, "حالة 2")
تأكد_يساوي(ف("stone loop data list"), 3, "حالة 3")
تأكد_يساوي(ف("orange over garden data winter dog"), 4, "حالة 4")
تأكد_يساوي(ف("star planet bridge apple planet stone loop"), 5, "حالة 5")
