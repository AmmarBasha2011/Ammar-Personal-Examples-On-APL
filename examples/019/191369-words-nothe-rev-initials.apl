# مثال 191369 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191369-words-nothe-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow planet tree"), "wte", "حالة 2")
تأكد_يساوي(ف("market radar night yellow jumps garden"), "trtwsn", "حالة 3")
تأكد_يساوي(ف("orange star orange radar eye data over"), "ererear", "حالة 4")
تأكد_يساوي(ف("star brown lazy apple garden code"), "rnyene", "حالة 5")
