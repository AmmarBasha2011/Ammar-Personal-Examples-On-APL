# مثال 190609 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190609-words-evlen-revup-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple light"), [], "حالة 2")
تأكد_يساوي(ف("loop river light market yellow apple"), ["POOL", "TEKRAM", "WOLLEY"], "حالة 3")
تأكد_يساوي(ف("orange silver bridge tent kayak river"), ["EGDIRB", "EGNARO", "REVLIS", "TNET"], "حالة 4")
تأكد_يساوي(ف("apple bridge noon tent code ocean bridge moon"), ["EDOC", "EGDIRB", "EGDIRB", "NOOM", "NOON", "TNET"], "حالة 5")
