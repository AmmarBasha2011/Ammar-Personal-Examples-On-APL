# مثال 190041 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190041-words-short-sortw-revorder.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over tree apple"), ["eert", "eorv"], "حالة 2")
تأكد_يساوي(ف("list moon the moon code"), ["cdeo", "mnoo", "eht", "mnoo", "ilst"], "حالة 3")
تأكد_يساوي(ف("list dog yellow loop list"), ["ilst", "loop", "dgo", "ilst"], "حالة 4")
تأكد_يساوي(ف("night quick list level data list yellow ocean level"), ["ilst", "aadt", "ilst"], "حالة 5")
