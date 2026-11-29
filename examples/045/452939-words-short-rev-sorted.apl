# مثال 452939 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map rev, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452939-words-short-rev-sorted.apl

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
تأكد_يساوي(ف("bridge"), [], "حالة 2")
تأكد_يساوي(ف("ocean stone radar lazy"), ["enots", "naeco", "radar", "yzal"], "حالة 3")
تأكد_يساوي(ف("ocean orange dog orange purple summer"), ["god", "naeco"], "حالة 4")
تأكد_يساوي(ف("level fox garden over forest quick star purple garden"), ["kciuq", "level", "rats", "revo", "xof"], "حالة 5")
