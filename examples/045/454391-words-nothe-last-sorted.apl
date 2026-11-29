# مثال 454391 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454391-words-nothe-last-sorted.apl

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
    لو w != "the":
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy noon window"), ["n", "w", "y"], "حالة 2")
تأكد_يساوي(ف("purple silver kayak summer window yellow"), ["e", "k", "r", "r", "w", "w"], "حالة 3")
تأكد_يساوي(ف("river light garden jumps code"), ["e", "n", "r", "s", "t"], "حالة 4")
تأكد_يساوي(ف("noon radar list kayak code pencil"), ["e", "k", "l", "n", "r", "t"], "حالة 5")
