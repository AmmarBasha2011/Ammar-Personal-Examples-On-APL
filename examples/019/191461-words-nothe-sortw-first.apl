# مثال 191461 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191461-words-nothe-sortw-first.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown light"), "bnorw", "حالة 2")
تأكد_يساوي(ف("window cloud cloud garden garden forest"), "dinoww", "حالة 3")
تأكد_يساوي(ف("light radar level planet moon lazy over"), "ghilt", "حالة 4")
تأكد_يساوي(ف("lazy star bridge yellow item banana"), "alyz", "حالة 5")
