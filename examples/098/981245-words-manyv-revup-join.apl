# مثال 981245 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981245-words-manyv-revup-join.apl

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
تأكد_يساوي(ف("rocket tent"), "TEKCOR", "حالة 2")
تأكد_يساوي(ف("tree bridge pencil rocket orange over"), "EERT EGDIRB LICNEP TEKCOR EGNARO REVO", "حالة 3")
تأكد_يساوي(ف("noon silver fox list eye yellow over"), "NOON REVLIS EYE WOLLEY REVO", "حالة 4")
تأكد_يساوي(ف("summer garden list night dog fox light"), "REMMUS NEDRAG", "حالة 5")
