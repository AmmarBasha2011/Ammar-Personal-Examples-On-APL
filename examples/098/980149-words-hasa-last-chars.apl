# مثال 980149 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980149-words-hasa-last-chars.apl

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
    لو "a" في w:
      r.أضف(w[-1])
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox pencil light"), 0, "حالة 2")
تأكد_يساوي(ف("kayak banana kayak level star level"), 4, "حالة 3")
تأكد_يساوي(ف("star orange level apple list"), 3, "حالة 4")
تأكد_يساوي(ف("banana purple tent market rocket river silver"), 2, "حالة 5")
