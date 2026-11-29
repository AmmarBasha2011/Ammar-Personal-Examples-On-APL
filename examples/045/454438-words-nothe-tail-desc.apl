# مثال 454438 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454438-words-nothe-tail-desc.apl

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
    لو w != "the":
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data garden radar"), ["ata", "arden", "adar"], "حالة 2")
تأكد_يساوي(ف("brown apple the star tree summer"), ["ummer", "tar", "rown", "ree", "pple"], "حالة 3")
تأكد_يساوي(ف("loop river loop orange light item"), ["tem", "range", "oop", "oop", "iver", "ight"], "حالة 4")
تأكد_يساوي(ف("market noon planet orange list summer forest river jumps"), ["umps", "ummer", "range", "orest", "oon", "lanet", "iver", "ist", "arket"], "حالة 5")
