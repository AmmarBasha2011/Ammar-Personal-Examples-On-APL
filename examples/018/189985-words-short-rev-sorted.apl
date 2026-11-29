# مثال 189985 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189985-words-short-rev-sorted.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar orange radar"), ["radar", "radar"], "حالة 2")
تأكد_يساوي(ف("fox ocean ocean forest rocket bridge"), ["naeco", "naeco", "xof"], "حالة 3")
تأكد_يساوي(ف("stone winter planet radar lazy"), ["enots", "radar", "yzal"], "حالة 4")
تأكد_يساوي(ف("cloud quick apple purple eye yellow banana"), ["duolc", "elppa", "eye", "kciuq"], "حالة 5")
