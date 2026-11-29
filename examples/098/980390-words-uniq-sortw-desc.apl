# مثال 980390 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980390-words-uniq-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver"), ["eilrsv"], "حالة 2")
تأكد_يساوي(ف("window brown fox tent the apple"), ["fox", "eht", "bnorw"], "حالة 3")
تأكد_يساوي(ف("dog silver banana item star"), ["eimt", "eilrsv", "dgo", "arst"], "حالة 4")
تأكد_يساوي(ف("lazy list fox the pencil eye loop"), ["ilst", "fox", "eht", "ceilnp", "alyz"], "حالة 5")
