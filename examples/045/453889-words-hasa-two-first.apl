# مثال 453889 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453889-words-hasa-two-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana pencil"), "ba", "حالة 2")
تأكد_يساوي(ف("purple winter window lazy star"), "la", "حالة 3")
تأكد_يساوي(ف("the yellow planet tree over quick ocean star"), "pl", "حالة 4")
تأكد_يساوي(ف("level pencil fox radar dog fox window fox jumps"), "ra", "حالة 5")
