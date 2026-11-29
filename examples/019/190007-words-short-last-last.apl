# مثال 190007 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق آخر حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter short, map last, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190007-words-short-last-last.apl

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
    لو طول(w) < 5:
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market quick apple"), "", "حالة 2")
تأكد_يساوي(ف("orange stone moon eye"), "e", "حالة 3")
تأكد_يساوي(ف("level night eye night silver market stone forest"), "e", "حالة 4")
تأكد_يساوي(ف("stone summer summer quick list market garden garden"), "t", "حالة 5")
