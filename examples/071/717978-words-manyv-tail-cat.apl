# مثال 717978 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717978-words-manyv-tail-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest tent"), "orest", "حالة 2")
تأكد_يساوي(ف("tent bridge rocket noon"), "ridgeocketoon", "حالة 3")
تأكد_يساوي(ف("code tree light silver pencil radar kayak list"), "odereeilverenciladarayak", "حالة 4")
تأكد_يساوي(ف("purple summer loop lazy pencil item kayak orange tree"), "urpleummeroopenciltemayakrangeree", "حالة 5")
