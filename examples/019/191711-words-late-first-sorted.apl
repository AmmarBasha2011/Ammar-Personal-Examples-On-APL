# مثال 191711 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191711-words-late-first-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[0])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest market"), ["m"], "حالة 2")
تأكد_يساوي(ف("ocean star loop purple"), ["o", "p", "s"], "حالة 3")
تأكد_يساوي(ف("moon radar lazy ocean kayak quick rocket garden"), ["m", "o", "q", "r", "r"], "حالة 4")
تأكد_يساوي(ف("silver level level bridge the lazy winter cloud purple"), ["p", "s", "t", "w"], "حالة 5")
