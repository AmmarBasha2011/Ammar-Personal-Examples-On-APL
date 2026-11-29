# مثال 980228 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980228-words-hasa-revup-revorder.apl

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
    لو "a" في w:
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market code the"), ["TEKRAM"], "حالة 2")
تأكد_يساوي(ف("winter orange list quick data"), ["ATAD", "EGNARO"], "حالة 3")
تأكد_يساوي(ف("silver market night ocean radar banana ocean brown"), ["NAECO", "ANANAB", "RADAR", "NAECO", "TEKRAM"], "حالة 4")
تأكد_يساوي(ف("quick radar noon silver eye data ocean lazy"), ["YZAL", "NAECO", "ATAD", "RADAR"], "حالة 5")
