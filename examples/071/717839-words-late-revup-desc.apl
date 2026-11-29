# مثال 717839 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717839-words-late-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light jumps"), [], "حالة 2")
تأكد_يساوي(ف("garden noon orange night"), ["THGIN", "NOON", "EGNARO"], "حالة 3")
تأكد_يساوي(ف("moon loop the orange data moon"), ["NOOM", "NOOM", "EHT", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("lazy pencil noon over fox tent quick"), ["TNET", "REVO", "NOON", "LICNEP", "KCIUQ"], "حالة 5")
