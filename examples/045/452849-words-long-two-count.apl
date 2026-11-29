# مثال 452849 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452849-words-long-two-count.apl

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
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("planet"), 1, "حالة 2")
تأكد_يساوي(ف("summer loop rocket tree banana stone"), 6, "حالة 3")
تأكد_يساوي(ف("radar over noon light level star kayak tree"), 8, "حالة 4")
تأكد_يساوي(ف("over bridge river banana jumps loop light the window"), 8, "حالة 5")
