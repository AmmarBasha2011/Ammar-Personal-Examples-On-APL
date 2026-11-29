# مثال 454984 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454984-words-manyv-same-cat.apl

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
تأكد_يساوي(ف("kayak orange"), "kayakorange", "حالة 2")
تأكد_يساوي(ف("banana forest winter tree"), "bananaforestwintertree", "حالة 3")
تأكد_يساوي(ف("market summer brown loop light jumps kayak data"), "marketsummerloopkayakdata", "حالة 4")
تأكد_يساوي(ف("brown orange orange noon yellow planet lazy summer"), "orangeorangenoonyellowplanetsummer", "حالة 5")
