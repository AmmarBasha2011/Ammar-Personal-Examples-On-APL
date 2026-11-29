# مثال 190916 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190916-words-hasa-two-revorder.apl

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
      r.أضف(w[:2])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon loop"), [], "حالة 2")
تأكد_يساوي(ف("ocean market kayak eye"), ["ka", "ma", "oc"], "حالة 3")
تأكد_يساوي(ف("purple garden level over yellow pencil rocket banana"), ["ba", "ga"], "حالة 4")
تأكد_يساوي(ف("loop star moon night bridge star"), ["st", "st"], "حالة 5")
