# مثال 981254 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981254-words-manyv-revup-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the tree winter"), "EERT", "حالة 2")
تأكد_يساوي(ف("kayak tent pencil banana stone silver"), "KAYAK", "حالة 3")
تأكد_يساوي(ف("lazy orange pencil pencil code"), "EGNARO", "حالة 4")
تأكد_يساوي(ف("river moon forest eye garden market winter"), "REVIR", "حالة 5")
