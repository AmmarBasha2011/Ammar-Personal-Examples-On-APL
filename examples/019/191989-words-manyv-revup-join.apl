# مثال 191989 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191989-words-manyv-revup-join.apl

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
تأكد_يساوي(ف("garden summer jumps"), "NEDRAG REMMUS", "حالة 2")
تأكد_يساوي(ف("pencil stone orange radar"), "LICNEP ENOTS EGNARO RADAR", "حالة 3")
تأكد_يساوي(ف("noon yellow purple silver data summer stone"), "NOON WOLLEY ELPRUP REVLIS ATAD REMMUS ENOTS", "حالة 4")
تأكد_يساوي(ف("river light dog window quick stone"), "REVIR WODNIW KCIUQ ENOTS", "حالة 5")
