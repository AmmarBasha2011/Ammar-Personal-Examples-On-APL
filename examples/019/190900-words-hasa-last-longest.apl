# مثال 190900 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190900-words-hasa-last-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange apple star"), "e", "حالة 2")
تأكد_يساوي(ف("fox window summer kayak loop bridge"), "k", "حالة 3")
تأكد_يساوي(ف("loop quick code garden purple the ocean quick"), "n", "حالة 4")
تأكد_يساوي(ف("river pencil garden brown dog winter light quick star"), "n", "حالة 5")
