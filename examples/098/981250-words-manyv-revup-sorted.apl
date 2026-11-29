# مثال 981250 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981250-words-manyv-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["POOL"], "حالة 2")
تأكد_يساوي(ف("purple data stone garden"), ["ATAD", "ELPRUP", "ENOTS", "NEDRAG"], "حالة 3")
تأكد_يساوي(ف("banana level jumps data the"), ["ANANAB", "ATAD", "LEVEL"], "حالة 4")
تأكد_يساوي(ف("fox cloud forest star level orange"), ["DUOLC", "EGNARO", "LEVEL", "TSEROF"], "حالة 5")
