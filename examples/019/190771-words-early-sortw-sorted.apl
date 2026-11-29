# مثال 190771 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190771-words-early-sortw-sorted.apl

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
    لو w[0] < "m":
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet data"), ["aadt"], "حالة 2")
تأكد_يساوي(ف("forest orange kayak the code"), ["aakky", "cdeo", "eforst"], "حالة 3")
تأكد_يساوي(ف("forest item river item orange bridge"), ["bdegir", "eforst", "eimt", "eimt"], "حالة 4")
تأكد_يساوي(ف("cloud over light river light silver"), ["cdlou", "ghilt", "ghilt"], "حالة 5")
