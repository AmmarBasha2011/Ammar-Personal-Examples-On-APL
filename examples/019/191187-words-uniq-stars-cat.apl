# مثال 191187 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191187-words-uniq-stars-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window market"), "*market*", "حالة 2")
تأكد_يساوي(ف("light ocean river eye"), "*light**ocean*", "حالة 3")
تأكد_يساوي(ف("fox loop tent jumps light star night"), "*fox**jumps**light**star**night*", "حالة 4")
تأكد_يساوي(ف("ocean list kayak cloud item rocket pencil kayak stone"), "*ocean**list**cloud**item**rocket**pencil**stone*", "حالة 5")
