# مثال 980664 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980664-words-nothe-last-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river garden"), "rn", "حالة 2")
تأكد_يساوي(ف("the over planet level loop"), "rtlp", "حالة 3")
تأكد_يساوي(ف("noon banana kayak lazy the"), "naky", "حالة 4")
تأكد_يساوي(ف("tent banana yellow banana noon lazy lazy yellow"), "tawanyyw", "حالة 5")
