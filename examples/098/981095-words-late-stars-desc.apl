# مثال 981095 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981095-words-late-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("kayak purple window"), ["*window*", "*purple*"], "حالة 2")
تأكد_يساوي(ف("item tree ocean market"), ["*tree*", "*ocean*", "*market*"], "حالة 3")
تأكد_يساوي(ف("moon bridge tent apple fox yellow"), ["*yellow*", "*tent*", "*moon*"], "حالة 4")
تأكد_يساوي(ف("pencil cloud market loop silver river winter pencil"), ["*winter*", "*silver*", "*river*", "*pencil*", "*pencil*", "*market*"], "حالة 5")
