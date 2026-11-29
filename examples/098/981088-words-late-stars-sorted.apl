# مثال 981088 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981088-words-late-stars-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["*stone*"], "حالة 2")
تأكد_يساوي(ف("kayak stone radar dog code"), ["*radar*", "*stone*"], "حالة 3")
تأكد_يساوي(ف("market radar summer bridge kayak cloud fox cloud"), ["*market*", "*radar*", "*summer*"], "حالة 4")
تأكد_يساوي(ف("market market summer light apple window yellow dog"), ["*market*", "*market*", "*summer*", "*window*", "*yellow*"], "حالة 5")
