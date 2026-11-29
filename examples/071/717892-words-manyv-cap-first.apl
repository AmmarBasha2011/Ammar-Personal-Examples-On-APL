# مثال 717892 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717892-words-manyv-cap-first.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent rocket market"), "Rocket", "حالة 2")
تأكد_يساوي(ف("stone window planet night the apple"), "Stone", "حالة 3")
تأكد_يساوي(ف("stone bridge eye yellow brown apple dog"), "Stone", "حالة 4")
تأكد_يساوي(ف("banana winter summer ocean list winter"), "Banana", "حالة 5")
