# مثال 717198 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717198-words-uniq-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), [], "حالة 2")
تأكد_يساوي(ف("pencil garden window purple bridge"), ["pencil", "garden", "bridge"], "حالة 3")
تأكد_يساوي(ف("lazy loop summer fox list purple star orange"), ["star", "orange", "list", "lazy", "fox"], "حالة 4")
تأكد_يساوي(ف("list apple data planet light list yellow lazy"), ["planet", "list", "list", "light", "lazy"], "حالة 5")
