# مثال 454851 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454851-words-manyv-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("list eye"), "eye", "حالة 2")
تأكد_يساوي(ف("river planet the jumps eye cloud"), "revirtenalpeyeduolc", "حالة 3")
تأكد_يساوي(ف("star dog orange loop garden window"), "egnaropoolnedragwodniw", "حالة 4")
تأكد_يساوي(ف("data pencil summer jumps summer lazy window river"), "atadlicnepremmusremmuswodniwrevir", "حالة 5")
