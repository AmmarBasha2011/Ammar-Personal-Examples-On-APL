# مثال 980529 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980529-words-exact-tail-cat.apl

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
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye level level"), "", "حالة 2")
تأكد_يساوي(ف("moon pencil jumps lazy river river"), "encil", "حالة 3")
تأكد_يساوي(ف("garden orange stone quick lazy level"), "ardenrange", "حالة 4")
تأكد_يساوي(ف("garden level winter river dog loop"), "ardeninter", "حالة 5")
