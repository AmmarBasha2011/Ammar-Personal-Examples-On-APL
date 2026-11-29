# مثال 191325 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191325-words-exact-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market eye jumps"), "", "حالة 2")
تأكد_يساوي(ف("code night winter light"), "*code*", "حالة 3")
تأكد_يساوي(ف("level over ocean pencil garden window"), "*over*", "حالة 4")
تأكد_يساوي(ف("market dog silver tent yellow light stone level item"), "*tent* *item*", "حالة 5")
