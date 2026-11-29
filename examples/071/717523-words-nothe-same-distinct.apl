# مثال 717523 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717523-words-nothe-same-distinct.apl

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
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data summer ocean"), 3, "حالة 2")
تأكد_يساوي(ف("moon purple purple silver quick tent"), 5, "حالة 3")
تأكد_يساوي(ف("cloud brown yellow market summer item rocket radar"), 8, "حالة 4")
تأكد_يساوي(ف("over jumps purple eye purple ocean data forest dog"), 8, "حالة 5")
