# مثال 980168 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980168-words-hasa-twice-count.apl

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
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange"), 1, "حالة 2")
تأكد_يساوي(ف("brown yellow quick planet apple"), 2, "حالة 3")
تأكد_يساوي(ف("banana code forest jumps ocean garden light banana"), 4, "حالة 4")
تأكد_يساوي(ف("brown kayak item code noon planet banana"), 3, "حالة 5")
