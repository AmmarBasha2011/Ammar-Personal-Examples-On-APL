# مثال 453825 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453825-words-hasa-cap-distinct.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("yellow kayak rocket"), 1, "حالة 2")
تأكد_يساوي(ف("bridge stone code bridge summer winter"), 0, "حالة 3")
تأكد_يساوي(ف("banana ocean quick noon silver"), 2, "حالة 4")
تأكد_يساوي(ف("planet cloud quick night stone yellow silver orange eye"), 2, "حالة 5")
