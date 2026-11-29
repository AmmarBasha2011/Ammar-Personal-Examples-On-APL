# مثال 716167 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter vstart, map sortw, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716167-words-vstart-sortw-last.apl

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
    لو w[0] في "aeiou":
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket stone kayak"), "", "حالة 2")
تأكد_يساوي(ف("item radar loop night jumps"), "eimt", "حالة 3")
تأكد_يساوي(ف("silver tent cloud star market"), "", "حالة 4")
تأكد_يساوي(ف("planet quick light quick eye bridge market code"), "eey", "حالة 5")
