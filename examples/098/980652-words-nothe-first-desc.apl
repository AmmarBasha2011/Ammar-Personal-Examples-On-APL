# مثال 980652 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980652-words-nothe-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star apple"), ["s", "a"], "حالة 2")
تأكد_يساوي(ف("jumps level level item purple summer"), ["s", "p", "l", "l", "j", "i"], "حالة 3")
تأكد_يساوي(ف("eye summer noon summer cloud"), ["s", "s", "n", "e", "c"], "حالة 4")
تأكد_يساوي(ف("quick river river silver yellow bridge"), ["y", "s", "r", "r", "q", "b"], "حالة 5")
