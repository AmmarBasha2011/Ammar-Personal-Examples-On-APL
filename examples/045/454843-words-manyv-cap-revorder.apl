# مثال 454843 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454843-words-manyv-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange"), ["Orange"], "حالة 2")
تأكد_يساوي(ف("market forest fox radar code"), ["Code", "Radar", "Forest", "Market"], "حالة 3")
تأكد_يساوي(ف("item light radar radar eye ocean night summer"), ["Summer", "Ocean", "Eye", "Radar", "Radar", "Item"], "حالة 4")
تأكد_يساوي(ف("item lazy bridge forest radar radar night"), ["Radar", "Radar", "Forest", "Bridge", "Item"], "حالة 5")
