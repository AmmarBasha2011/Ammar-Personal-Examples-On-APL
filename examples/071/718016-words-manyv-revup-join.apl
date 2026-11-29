# مثال 718016 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718016-words-manyv-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code river"), "EDOC REVIR", "حالة 2")
تأكد_يساوي(ف("list jumps stone night"), "ENOTS", "حالة 3")
تأكد_يساوي(ف("cloud night kayak fox forest moon kayak"), "DUOLC KAYAK TSEROF NOOM KAYAK", "حالة 4")
تأكد_يساوي(ف("tent star lazy quick stone fox"), "KCIUQ ENOTS", "حالة 5")
