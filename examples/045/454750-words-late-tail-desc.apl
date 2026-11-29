# مثال 454750 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454750-words-late-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("over radar loop"), ["ver", "adar"], "حالة 2")
تأكد_يساوي(ف("radar noon winter stone fox light"), ["tone", "oon", "inter", "adar"], "حالة 3")
تأكد_يساوي(ف("night tree loop tree code"), ["ree", "ree", "ight"], "حالة 4")
تأكد_يساوي(ف("cloud market kayak jumps radar loop fox"), ["arket", "adar"], "حالة 5")
