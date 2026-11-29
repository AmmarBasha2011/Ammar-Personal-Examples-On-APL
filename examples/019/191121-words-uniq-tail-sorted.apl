# مثال 191121 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191121-words-uniq-tail-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket data yellow"), ["ocket"], "حالة 2")
تأكد_يساوي(ف("eye light silver quick"), ["ight", "ilver", "uick"], "حالة 3")
تأكد_يساوي(ف("radar fox fox bridge loop silver"), ["ilver", "ox", "ox", "ridge"], "حالة 4")
تأكد_يساوي(ف("tent tent light night quick tree"), ["ight", "ight", "uick"], "حالة 5")
