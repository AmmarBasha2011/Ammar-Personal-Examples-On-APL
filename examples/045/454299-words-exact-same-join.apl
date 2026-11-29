# مثال 454299 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454299-words-exact-same-join.apl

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
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean code list"), "code list", "حالة 2")
تأكد_يساوي(ف("list brown rocket code"), "list code", "حالة 3")
تأكد_يساوي(ف("apple pencil banana jumps winter"), "", "حالة 4")
تأكد_يساوي(ف("star stone cloud orange lazy brown yellow moon noon"), "star lazy moon noon", "حالة 5")
