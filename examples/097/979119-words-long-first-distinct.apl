# مثال 979119 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map first, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979119-words-long-first-distinct.apl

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
    لو طول(w) > 5:
      r.أضف(w[0])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level banana"), 1, "حالة 2")
تأكد_يساوي(ف("winter loop over bridge garden banana"), 3, "حالة 3")
تأكد_يساوي(ف("silver level item ocean silver brown"), 1, "حالة 4")
تأكد_يساوي(ف("kayak star bridge bridge planet data"), 2, "حالة 5")
