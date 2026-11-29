# مثال 191403 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191403-words-nothe-last-sorted.apl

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
تأكد_يساوي(ف("ocean bridge"), ["e", "n"], "حالة 2")
تأكد_يساوي(ف("radar lazy market dog purple fox"), ["e", "g", "r", "t", "x", "y"], "حالة 3")
تأكد_يساوي(ف("brown market night code apple list"), ["e", "e", "n", "t", "t", "t"], "حالة 4")
تأكد_يساوي(ف("the noon radar banana dog summer quick fox purple"), ["a", "e", "g", "k", "n", "r", "r", "x"], "حالة 5")
