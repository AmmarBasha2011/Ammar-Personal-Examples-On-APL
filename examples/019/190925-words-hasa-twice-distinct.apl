# مثال 190925 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190925-words-hasa-twice-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer the star"), 1, "حالة 2")
تأكد_يساوي(ف("light ocean silver night stone"), 1, "حالة 3")
تأكد_يساوي(ف("pencil item eye market yellow dog"), 1, "حالة 4")
تأكد_يساوي(ف("star rocket item quick brown eye data banana apple"), 4, "حالة 5")
