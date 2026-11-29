# مثال 192005 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192005-words-manyv-same-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick apple"), "quickapple", "حالة 2")
تأكد_يساوي(ف("stone noon purple quick data stone"), "stonenoonpurplequickdatastone", "حالة 3")
تأكد_يساوي(ف("star garden garden planet bridge garden"), "gardengardenplanetbridgegarden", "حالة 4")
تأكد_يساوي(ف("stone market dog the garden code loop kayak loop"), "stonemarketgardencodeloopkayakloop", "حالة 5")
