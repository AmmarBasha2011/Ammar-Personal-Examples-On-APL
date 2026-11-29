# مثال 453894 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453894-words-hasa-twice-count.apl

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
تأكد_يساوي(ف("pencil"), 0, "حالة 2")
تأكد_يساوي(ف("window star rocket summer night moon"), 1, "حالة 3")
تأكد_يساوي(ف("the stone window market data star eye market"), 4, "حالة 4")
تأكد_يساوي(ف("lazy yellow tree fox garden list winter window"), 2, "حالة 5")
