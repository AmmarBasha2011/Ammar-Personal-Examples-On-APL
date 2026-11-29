# مثال 717436 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717436-words-nothe-two-count.apl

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
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil purple"), 2, "حالة 2")
تأكد_يساوي(ف("tent eye data cloud brown kayak"), 6, "حالة 3")
تأكد_يساوي(ف("list noon item planet jumps noon planet"), 7, "حالة 4")
تأكد_يساوي(ف("pencil jumps bridge window night kayak level"), 7, "حالة 5")
