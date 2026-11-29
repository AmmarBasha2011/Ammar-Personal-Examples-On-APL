# مثال 454977 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454977-words-manyv-revup-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver lazy"), ["REVLIS"], "حالة 2")
تأكد_يساوي(ف("brown data tree light the"), ["EERT", "ATAD"], "حالة 3")
تأكد_يساوي(ف("apple planet quick purple stone ocean"), ["NAECO", "ENOTS", "ELPRUP", "KCIUQ", "TENALP", "ELPPA"], "حالة 4")
تأكد_يساوي(ف("planet garden forest star orange yellow"), ["WOLLEY", "EGNARO", "TSEROF", "NEDRAG", "TENALP"], "حالة 5")
