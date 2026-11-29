# مثال 191471 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191471-words-nothe-tag-sorted.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter cloud garden"), ["c5", "g6", "w6"], "حالة 2")
تأكد_يساوي(ف("ocean night market radar"), ["m6", "n5", "o5", "r5"], "حالة 3")
تأكد_يساوي(ف("brown orange list light stone the stone bridge"), ["b5", "b6", "l4", "l5", "o6", "s5", "s5"], "حالة 4")
تأكد_يساوي(ف("tree yellow loop jumps forest bridge kayak silver forest"), ["b6", "f6", "f6", "j5", "k5", "l4", "s6", "t4", "y6"], "حالة 5")
