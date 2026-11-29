# مثال 189999 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map first, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189999-words-short-first-cat.apl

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
    لو طول(w) < 5:
      r.أضف(w[0])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud noon"), "n", "حالة 2")
تأكد_يساوي(ف("level light night river noon tent"), "nt", "حالة 3")
تأكد_يساوي(ف("market cloud star tree forest loop star eye"), "stlse", "حالة 4")
تأكد_يساوي(ف("the night data radar tree over tent orange stone"), "tdtot", "حالة 5")
