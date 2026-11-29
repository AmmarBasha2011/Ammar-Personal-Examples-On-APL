# مثال 980726 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980726-words-nothe-tag-sorted.apl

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
تأكد_يساوي(ف("over list"), ["l4", "o4"], "حالة 2")
تأكد_يساوي(ف("garden bridge star loop yellow"), ["b6", "g6", "l4", "s4", "y6"], "حالة 3")
تأكد_يساوي(ف("bridge orange kayak brown forest tree purple banana"), ["b5", "b6", "b6", "f6", "k5", "o6", "p6", "t4"], "حالة 4")
تأكد_يساوي(ف("over summer kayak tent moon list banana quick jumps"), ["b6", "j5", "k5", "l4", "m4", "o4", "q5", "s6", "t4"], "حالة 5")
