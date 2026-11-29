# مثال 191385 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191385-words-nothe-first-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket brown moon"), "r b m", "حالة 2")
تأكد_يساوي(ف("light brown silver summer orange"), "l b s s o", "حالة 3")
تأكد_يساوي(ف("lazy light loop purple jumps purple rocket silver"), "l l l p j p r s", "حالة 4")
تأكد_يساوي(ف("quick night radar silver light banana banana lazy loop"), "q n r s l b b l l", "حالة 5")
