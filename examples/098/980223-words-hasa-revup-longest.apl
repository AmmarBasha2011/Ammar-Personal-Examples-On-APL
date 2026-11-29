# مثال 980223 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980223-words-hasa-revup-longest.apl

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
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "NEDRAG", "حالة 2")
تأكد_يساوي(ف("radar code kayak purple level"), "RADAR", "حالة 3")
تأكد_يساوي(ف("lazy market radar night pencil eye data"), "TEKRAM", "حالة 4")
تأكد_يساوي(ف("the the code purple market code noon"), "TEKRAM", "حالة 5")
