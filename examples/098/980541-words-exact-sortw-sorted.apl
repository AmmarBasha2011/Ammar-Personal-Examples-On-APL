# مثال 980541 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map sortw, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980541-words-exact-sortw-sorted.apl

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
    لو طول(w) == 4:
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow"), [], "حالة 2")
تأكد_يساوي(ف("lazy eye loop market loop"), ["alyz", "loop", "loop"], "حالة 3")
تأكد_يساوي(ف("level star purple yellow loop code"), ["arst", "cdeo", "loop"], "حالة 4")
تأكد_يساوي(ف("market night star market kayak summer"), ["arst"], "حالة 5")
