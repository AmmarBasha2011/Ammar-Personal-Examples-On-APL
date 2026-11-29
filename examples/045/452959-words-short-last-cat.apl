# مثال 452959 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452959-words-short-last-cat.apl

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
    لو طول(w) < 6:
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple lazy"), "y", "حالة 2")
تأكد_يساوي(ف("level loop eye lazy planet summer"), "lpey", "حالة 3")
تأكد_يساوي(ف("forest moon summer jumps cloud radar"), "nsdr", "حالة 4")
تأكد_يساوي(ف("fox apple winter fox apple market night river"), "xexetr", "حالة 5")
