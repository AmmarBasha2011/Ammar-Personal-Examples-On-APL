# مثال 453501 — جملة: ناخد الكلمات طولها زوجي، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453501-words-evlen-last-chars.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("kayak brown bridge"), 1, "حالة 2")
تأكد_يساوي(ف("kayak market star noon"), 3, "حالة 3")
تأكد_يساوي(ف("rocket lazy quick garden purple moon noon"), 6, "حالة 4")
تأكد_يساوي(ف("stone apple noon quick winter noon night fox"), 3, "حالة 5")
