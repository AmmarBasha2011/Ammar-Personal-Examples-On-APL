# مثال 980502 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980502-words-exact-last-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item data window"), [], "حالة 2")
تأكد_يساوي(ف("quick tree list code bridge"), ["k"], "حالة 3")
تأكد_يساوي(ف("window garden rocket radar radar rocket night"), ["r", "r", "t"], "حالة 4")
تأكد_يساوي(ف("garden night light tent river item night"), ["r", "t", "t", "t"], "حالة 5")
