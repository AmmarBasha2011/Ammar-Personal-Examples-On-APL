# مثال 717252 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717252-words-exact-first-cat.apl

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
    لو طول(w) == 4:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code rocket"), "c", "حالة 2")
تأكد_يساوي(ف("summer jumps code apple yellow"), "c", "حالة 3")
تأكد_يساوي(ف("quick summer moon river planet over"), "mo", "حالة 4")
تأكد_يساوي(ف("garden garden level night quick night radar quick code"), "c", "حالة 5")
