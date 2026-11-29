# مثال 981112 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981112-words-manyv-cap-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree night"), 1, "حالة 2")
تأكد_يساوي(ف("over item window noon over dog"), 5, "حالة 3")
تأكد_يساوي(ف("pencil window the winter noon lazy loop summer"), 6, "حالة 4")
تأكد_يساوي(ف("market over silver window bridge bridge ocean fox garden"), 8, "حالة 5")
