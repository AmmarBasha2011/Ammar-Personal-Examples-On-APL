# مثال 980509 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980509-words-exact-two-cat.apl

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
    لو طول(w) == 6:
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana the star"), "ba", "حالة 2")
تأكد_يساوي(ف("bridge kayak window moon noon fox"), "brwi", "حالة 3")
تأكد_يساوي(ف("jumps silver yellow market the brown planet light"), "siyemapl", "حالة 4")
تأكد_يساوي(ف("radar moon stone forest star tree brown"), "fo", "حالة 5")
