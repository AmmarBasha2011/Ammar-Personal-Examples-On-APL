# مثال 190910 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190910-words-hasa-two-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the radar"), 1, "حالة 2")
تأكد_يساوي(ف("banana data winter planet"), 3, "حالة 3")
تأكد_يساوي(ف("pencil kayak kayak fox radar level purple"), 3, "حالة 4")
تأكد_يساوي(ف("code bridge level banana moon window purple list"), 1, "حالة 5")
