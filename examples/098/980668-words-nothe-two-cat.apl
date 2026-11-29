# مثال 980668 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980668-words-nothe-two-cat.apl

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
      r.أضف(w[:2])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over item the"), "ovit", "حالة 2")
تأكد_يساوي(ف("dog quick yellow jumps stone"), "doquyejust", "حالة 3")
تأكد_يساوي(ف("river purple cloud kayak quick"), "ripuclkaqu", "حالة 4")
تأكد_يساوي(ف("garden quick eye stone loop summer"), "gaqueystlosu", "حالة 5")
