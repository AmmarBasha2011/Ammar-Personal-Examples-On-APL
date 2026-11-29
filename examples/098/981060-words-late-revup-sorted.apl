# مثال 981060 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981060-words-late-revup-sorted.apl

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
تأكد_يساوي(ف("lazy"), [], "حالة 2")
تأكد_يساوي(ف("quick tent silver star item quick"), ["KCIUQ", "KCIUQ", "RATS", "REVLIS", "TNET"], "حالة 3")
تأكد_يساوي(ف("radar fox over market jumps quick"), ["KCIUQ", "RADAR", "REVO", "TEKRAM"], "حالة 4")
تأكد_يساوي(ف("list window noon data tent winter orange stone ocean"), ["EGNARO", "ENOTS", "NAECO", "NOON", "RETNIW", "TNET", "WODNIW"], "حالة 5")
