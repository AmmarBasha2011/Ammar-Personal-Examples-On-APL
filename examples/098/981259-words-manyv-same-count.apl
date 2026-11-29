# مثال 981259 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981259-words-manyv-same-count.apl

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
تأكد_يساوي(ف("stone night silver"), 2, "حالة 2")
تأكد_يساوي(ف("quick forest radar planet forest"), 5, "حالة 3")
تأكد_يساوي(ف("tent quick moon light forest ocean river"), 5, "حالة 4")
تأكد_يساوي(ف("fox rocket forest orange over the orange quick eye"), 7, "حالة 5")
