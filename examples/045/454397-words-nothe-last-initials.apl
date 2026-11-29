# مثال 454397 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454397-words-nothe-last-initials.apl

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
تأكد_يساوي(ف("banana"), "a", "حالة 2")
تأكد_يساوي(ف("bridge jumps stone the list jumps"), "esets", "حالة 3")
تأكد_يساوي(ف("window over light star lazy summer stone"), "wrtryre", "حالة 4")
تأكد_يساوي(ف("lazy list moon light tent level"), "ytnttl", "حالة 5")
