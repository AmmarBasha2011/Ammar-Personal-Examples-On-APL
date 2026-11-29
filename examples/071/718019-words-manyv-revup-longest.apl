# مثال 718019 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718019-words-manyv-revup-longest.apl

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
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow cloud tree"), "WOLLEY", "حالة 2")
تأكد_يساوي(ف("bridge pencil banana jumps noon summer"), "EGDIRB", "حالة 3")
تأكد_يساوي(ف("moon quick market apple the list tent"), "TEKRAM", "حالة 4")
تأكد_يساوي(ف("loop garden quick window cloud over"), "NEDRAG", "حالة 5")
