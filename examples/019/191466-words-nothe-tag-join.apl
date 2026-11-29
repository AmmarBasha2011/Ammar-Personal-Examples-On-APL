# مثال 191466 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191466-words-nothe-tag-join.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple dog tent"), "a5 d3 t4", "حالة 2")
تأكد_يساوي(ف("winter summer data banana market level"), "w6 s6 d4 b6 m6 l5", "حالة 3")
تأكد_يساوي(ف("code moon code noon tent fox summer"), "c4 m4 c4 n4 t4 f3 s6", "حالة 4")
تأكد_يساوي(ف("the tent moon winter tent item orange garden"), "t4 m4 w6 t4 i4 o6 g6", "حالة 5")
