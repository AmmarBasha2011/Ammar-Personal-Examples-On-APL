# مثال 453696 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453696-words-early-last-initials.apl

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
    لو w[0] < "m":
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star dog item"), "gm", "حالة 2")
تأكد_يساوي(ف("banana banana planet bridge orange eye"), "aaee", "حالة 3")
تأكد_يساوي(ف("night summer orange eye orange"), "e", "حالة 4")
تأكد_يساوي(ف("purple eye banana over apple jumps"), "eaes", "حالة 5")
