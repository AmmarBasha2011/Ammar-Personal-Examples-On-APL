# مثال 716275 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق آخر حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vend, map last, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716275-words-vend-last-initials.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop noon"), "", "حالة 2")
تأكد_يساوي(ف("star the orange banana market banana"), "eeaa", "حالة 3")
تأكد_يساوي(ف("over level quick over moon silver window kayak"), "", "حالة 4")
تأكد_يساوي(ف("item rocket night light the silver"), "e", "حالة 5")
