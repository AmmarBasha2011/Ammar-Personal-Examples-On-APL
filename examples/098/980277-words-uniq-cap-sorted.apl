# مثال 980277 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980277-words-uniq-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet lazy winter"), ["Lazy", "Planet", "Winter"], "حالة 2")
تأكد_يساوي(ف("moon item night pencil"), ["Item", "Night", "Pencil"], "حالة 3")
تأكد_يساوي(ف("night data garden silver window tree star cloud"), ["Cloud", "Garden", "Night", "Silver", "Star"], "حالة 4")
تأكد_يساوي(ف("list jumps silver market dog star"), ["Dog", "Jumps", "List", "Market", "Silver", "Star"], "حالة 5")
