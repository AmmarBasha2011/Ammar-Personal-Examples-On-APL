# مثال 454784 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454784-words-late-revup-sorted.apl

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
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("noon winter fox dog eye eye"), ["NOON", "RETNIW"], "حالة 3")
تأكد_يساوي(ف("rocket planet orange apple tree"), ["EERT", "EGNARO", "TEKCOR", "TENALP"], "حالة 4")
تأكد_يساوي(ف("pencil dog brown quick light item"), ["KCIUQ", "LICNEP"], "حالة 5")
