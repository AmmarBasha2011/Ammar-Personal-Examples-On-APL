# مثال 454264 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454264-words-exact-tail-desc.apl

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
      r.أضف(w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge window purple"), ["urple", "ridge", "indow"], "حالة 2")
تأكد_يساوي(ف("light winter tree moon tree"), ["inter"], "حالة 3")
تأكد_يساوي(ف("pencil yellow stone item code rocket river level"), ["ocket", "encil", "ellow"], "حالة 4")
تأكد_يساوي(ف("cloud dog purple quick moon garden quick"), ["urple", "arden"], "حالة 5")
