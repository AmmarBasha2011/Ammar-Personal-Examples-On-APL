# مثال 453874 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453874-words-hasa-last-chars.apl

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
تأكد_يساوي(ف("code garden night"), 1, "حالة 2")
تأكد_يساوي(ف("brown winter level eye brown"), 0, "حالة 3")
تأكد_يساوي(ف("kayak banana quick level light yellow lazy market"), 4, "حالة 4")
تأكد_يساوي(ف("orange noon planet yellow brown loop"), 2, "حالة 5")
