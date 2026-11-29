# مثال 716906 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716906-words-hasa-last-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("brown planet stone"), 1, "حالة 2")
تأكد_يساوي(ف("level pencil garden the"), 1, "حالة 3")
تأكد_يساوي(ف("data bridge light ocean brown noon jumps moon"), 2, "حالة 4")
تأكد_يساوي(ف("apple tree loop garden kayak rocket orange river jumps"), 4, "حالة 5")
