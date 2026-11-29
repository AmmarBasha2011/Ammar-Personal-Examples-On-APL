# مثال 979741 — جملة: ناخد الكلمات طولها زوجي، نطبّق عكس الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map rev, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979741-words-evlen-rev-chars.apl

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
      r.أضف(w[::-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil"), 6, "حالة 2")
تأكد_يساوي(ف("kayak orange rocket forest quick bridge"), 24, "حالة 3")
تأكد_يساوي(ف("rocket tent kayak brown brown tent kayak"), 14, "حالة 4")
تأكد_يساوي(ف("purple light cloud ocean item stone garden noon"), 20, "حالة 5")
