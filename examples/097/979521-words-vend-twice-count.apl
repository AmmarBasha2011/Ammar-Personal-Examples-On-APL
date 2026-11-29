# مثال 979521 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979521-words-vend-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window light over"), 0, "حالة 2")
تأكد_يساوي(ف("loop over kayak banana lazy list"), 1, "حالة 3")
تأكد_يساوي(ف("item code summer jumps lazy tent ocean"), 1, "حالة 4")
تأكد_يساوي(ف("item stone tree winter banana brown cloud"), 3, "حالة 5")
