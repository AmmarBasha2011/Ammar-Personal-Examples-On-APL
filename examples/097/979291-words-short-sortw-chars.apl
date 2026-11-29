# مثال 979291 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق حروف الكلمة مرتبة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979291-words-short-sortw-chars.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent cloud"), 9, "حالة 2")
تأكد_يساوي(ف("stone bridge winter river rocket"), 10, "حالة 3")
تأكد_يساوي(ف("forest lazy bridge purple forest stone apple ocean"), 19, "حالة 4")
تأكد_يساوي(ف("rocket lazy winter market orange radar over kayak jumps"), 23, "حالة 5")
