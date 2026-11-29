# مثال 192004 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192004-words-manyv-same-count.apl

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
      r.أضف(w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("fox banana"), 1, "حالة 2")
تأكد_يساوي(ف("banana tent code data moon"), 4, "حالة 3")
تأكد_يساوي(ف("dog the river radar rocket item planet"), 5, "حالة 4")
تأكد_يساوي(ف("list market light lazy silver river winter apple loop"), 6, "حالة 5")
