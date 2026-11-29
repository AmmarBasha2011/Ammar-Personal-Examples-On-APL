# مثال 190039 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190039-words-short-sortw-distinct.apl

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
    لو طول(w) < 4:
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy"), 0, "حالة 2")
تأكد_يساوي(ف("star purple radar banana light"), 0, "حالة 3")
تأكد_يساوي(ف("brown bridge fox light bridge dog moon banana"), 2, "حالة 4")
تأكد_يساوي(ف("forest list radar eye over market lazy kayak"), 1, "حالة 5")
