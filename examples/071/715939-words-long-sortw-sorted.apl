# مثال 715939 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715939-words-long-sortw-sorted.apl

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
    لو طول(w) > 4:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item loop"), [], "حالة 2")
تأكد_يساوي(ف("cloud tree forest summer noon"), ["cdlou", "eforst", "emmrsu"], "حالة 3")
تأكد_يساوي(ف("item tent tree purple lazy bridge fox"), ["bdegir", "elppru"], "حالة 4")
تأكد_يساوي(ف("light stone loop ocean river jumps brown purple"), ["aceno", "bnorw", "eirrv", "elppru", "enost", "ghilt", "jmpsu"], "حالة 5")
