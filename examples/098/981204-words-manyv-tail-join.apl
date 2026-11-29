# مثال 981204 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981204-words-manyv-tail-join.apl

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
      r.أضف(w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest apple"), "orest pple", "حالة 2")
تأكد_يساوي(ف("purple lazy code garden code"), "urple ode arden ode", "حالة 3")
تأكد_يساوي(ف("light lazy silver silver eye river garden planet"), "ilver ilver ye iver arden lanet", "حالة 4")
تأكد_يساوي(ف("moon radar kayak item river planet garden the silver"), "oon adar ayak tem iver lanet arden ilver", "حالة 5")
