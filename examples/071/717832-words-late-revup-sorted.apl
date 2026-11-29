# مثال 717832 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717832-words-late-revup-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop data"), [], "حالة 2")
تأكد_يساوي(ف("the brown stone garden"), ["EHT", "ENOTS"], "حالة 3")
تأكد_يساوي(ف("rocket level banana noon radar rocket over"), ["NOON", "RADAR", "REVO", "TEKCOR", "TEKCOR"], "حالة 4")
تأكد_يساوي(ف("fox rocket moon noon eye tree stone eye data"), ["EERT", "ENOTS", "NOOM", "NOON", "TEKCOR"], "حالة 5")
