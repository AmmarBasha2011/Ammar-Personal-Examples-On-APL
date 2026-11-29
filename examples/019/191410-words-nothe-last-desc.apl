# مثال 191410 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191410-words-nothe-last-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["t"], "حالة 2")
تأكد_يساوي(ف("dog winter night summer kayak radar"), ["t", "r", "r", "r", "k", "g"], "حالة 3")
تأكد_يساوي(ف("eye jumps tent data forest data"), ["t", "t", "s", "e", "a", "a"], "حالة 4")
تأكد_يساوي(ف("yellow lazy forest code tree dog radar list bridge"), ["y", "w", "t", "t", "r", "g", "e", "e", "e"], "حالة 5")
