# مثال 189875 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189875-words-long-last-join.apl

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
    لو طول(w) > 3:
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer item purple"), "r m e", "حالة 2")
تأكد_يساوي(ف("yellow bridge light winter"), "w e t r", "حالة 3")
تأكد_يساوي(ف("level pencil list garden brown quick level"), "l l t n n k l", "حالة 4")
تأكد_يساوي(ف("brown planet lazy stone moon fox cloud"), "n t y e n d", "حالة 5")
