# مثال 191275 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191275-words-exact-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("lazy quick night"), "", "حالة 2")
تأكد_يساوي(ف("window cloud garden garden forest"), "indow arden arden orest", "حالة 3")
تأكد_يساوي(ف("window jumps river pencil noon summer window"), "indow encil ummer indow", "حالة 4")
تأكد_يساوي(ف("eye silver garden code summer loop tree garden river"), "ilver arden ummer arden", "حالة 5")
