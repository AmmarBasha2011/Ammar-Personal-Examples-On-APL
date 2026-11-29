# مثال 191390 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191390-words-nothe-first-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil noon"), ["n", "p"], "حالة 2")
تأكد_يساوي(ف("item level dog code planet"), ["c", "d", "i", "l", "p"], "حالة 3")
تأكد_يساوي(ف("loop kayak quick item eye banana level"), ["b", "e", "i", "k", "l", "l", "q"], "حالة 4")
تأكد_يساوي(ف("tree light banana orange quick the loop orange"), ["b", "l", "l", "o", "o", "q", "t"], "حالة 5")
