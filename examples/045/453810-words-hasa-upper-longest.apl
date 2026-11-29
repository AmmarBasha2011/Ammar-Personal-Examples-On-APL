# مثال 453810 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453810-words-hasa-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer"), "", "حالة 2")
تأكد_يساوي(ف("night over over list pencil"), "", "حالة 3")
تأكد_يساوي(ف("silver list apple jumps fox yellow yellow loop"), "APPLE", "حالة 4")
تأكد_يساوي(ف("light tree light kayak over noon over forest cloud"), "KAYAK", "حالة 5")
