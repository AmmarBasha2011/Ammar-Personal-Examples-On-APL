# مثال 980563 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980563-words-exact-revup-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown the radar"), [], "حالة 2")
تأكد_يساوي(ف("river item the fox silver fox"), ["REVLIS"], "حالة 3")
تأكد_يساوي(ف("banana banana window light banana"), ["WODNIW", "ANANAB", "ANANAB", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("over radar orange eye silver planet rocket moon"), ["TENALP", "TEKCOR", "REVLIS", "EGNARO"], "حالة 5")
