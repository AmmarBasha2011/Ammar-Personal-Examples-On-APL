# مثال 189934 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189934-words-long-tag-distinct.apl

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
    لو طول(w) > 4:
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer ocean"), 2, "حالة 2")
تأكد_يساوي(ف("forest ocean river apple moon"), 4, "حالة 3")
تأكد_يساوي(ف("eye apple kayak jumps light jumps over"), 4, "حالة 4")
تأكد_يساوي(ف("moon banana forest forest cloud moon pencil code garden"), 5, "حالة 5")
