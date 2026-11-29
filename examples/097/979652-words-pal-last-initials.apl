# مثال 979652 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter pal, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979652-words-pal-last-initials.apl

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
    لو w == w[::-1]:
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange radar"), "r", "حالة 2")
تأكد_يساوي(ف("stone apple tent rocket rocket"), "", "حالة 3")
تأكد_يساوي(ف("dog the stone list purple banana loop cloud"), "", "حالة 4")
تأكد_يساوي(ف("bridge level data winter planet noon forest"), "ln", "حالة 5")
