# مثال 717719 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717719-words-late-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone tree"), ["enots", "eert"], "حالة 2")
تأكد_يساوي(ف("light eye yellow rocket"), ["wolley", "tekcor"], "حالة 3")
تأكد_يساوي(ف("window pencil item purple eye noon quick"), ["wodniw", "noon", "licnep", "kciuq", "elprup"], "حالة 4")
تأكد_يساوي(ف("star the data light dog planet"), ["tenalp", "rats", "eht"], "حالة 5")
