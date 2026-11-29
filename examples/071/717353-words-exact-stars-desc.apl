# مثال 717353 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717353-words-exact-stars-desc.apl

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
    لو طول(w) == 6:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item star"), [], "حالة 2")
تأكد_يساوي(ف("loop pencil over tree tree"), ["*pencil*"], "حالة 3")
تأكد_يساوي(ف("summer over window yellow brown"), ["*yellow*", "*window*", "*summer*"], "حالة 4")
تأكد_يساوي(ف("apple orange apple stone over orange forest data quick"), ["*orange*", "*orange*", "*forest*"], "حالة 5")
