# مثال 716984 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716984-words-hasa-revup-longest.apl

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
تأكد_يساوي(ف("tree summer"), "", "حالة 2")
تأكد_يساوي(ف("apple bridge kayak dog"), "ELPPA", "حالة 3")
تأكد_يساوي(ف("tree orange list garden orange cloud market level"), "EGNARO", "حالة 4")
تأكد_يساوي(ف("item light yellow jumps eye radar data winter loop"), "RADAR", "حالة 5")
