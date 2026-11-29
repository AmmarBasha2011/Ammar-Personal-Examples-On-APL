# مثال 453580 — جملة: ناخد الكلمات طولها زوجي، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453580-words-evlen-revup-sorted.apl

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
تأكد_يساوي(ف("winter cloud silver"), ["RETNIW", "REVLIS"], "حالة 2")
تأكد_يساوي(ف("silver star purple river"), ["ELPRUP", "RATS", "REVLIS"], "حالة 3")
تأكد_يساوي(ف("moon garden dog over rocket moon brown"), ["NEDRAG", "NOOM", "NOOM", "REVO", "TEKCOR"], "حالة 4")
تأكد_يساوي(ف("cloud night noon purple radar planet kayak"), ["ELPRUP", "NOON", "TENALP"], "حالة 5")
