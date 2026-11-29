# مثال 980658 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980658-words-nothe-last-sorted.apl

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
تأكد_يساوي(ف("apple"), ["e"], "حالة 2")
تأكد_يساوي(ف("cloud bridge market jumps fox noon"), ["d", "e", "n", "s", "t", "x"], "حالة 3")
تأكد_يساوي(ف("item summer river over brown night loop"), ["m", "n", "p", "r", "r", "r", "t"], "حالة 4")
تأكد_يساوي(ف("night planet winter market moon winter kayak yellow"), ["k", "n", "r", "r", "t", "t", "t", "w"], "حالة 5")
