# مثال 715994 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715994-words-short-upper-desc.apl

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
    لو طول(w) < 5:
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar radar purple"), [], "حالة 2")
تأكد_يساوي(ف("night cloud garden summer"), [], "حالة 3")
تأكد_يساوي(ف("tree pencil quick rocket cloud code dog"), ["TREE", "DOG", "CODE"], "حالة 4")
تأكد_يساوي(ف("jumps star garden ocean level brown dog dog"), ["STAR", "DOG", "DOG"], "حالة 5")
