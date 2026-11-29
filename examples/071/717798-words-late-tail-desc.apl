# مثال 717798 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map tail, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717798-words-late-tail-desc.apl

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
تأكد_يساوي(ف("forest purple ocean"), ["urple", "cean"], "حالة 2")
تأكد_يساوي(ف("night data garden brown bridge"), ["ight"], "حالة 3")
تأكد_يساوي(ف("the summer stone loop orange"), ["ummer", "tone", "range", "he"], "حالة 4")
تأكد_يساوي(ف("garden pencil over tree stone fox river silver"), ["ver", "tone", "ree", "iver", "ilver", "encil"], "حالة 5")
