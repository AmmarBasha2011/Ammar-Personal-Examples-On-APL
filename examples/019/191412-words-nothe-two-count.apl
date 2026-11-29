# مثال 191412 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191412-words-nothe-two-count.apl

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
تأكد_يساوي(ف("jumps tent"), 2, "حالة 2")
تأكد_يساوي(ف("lazy window silver apple"), 4, "حالة 3")
تأكد_يساوي(ف("cloud river banana code ocean purple light loop"), 8, "حالة 4")
تأكد_يساوي(ف("dog apple forest winter bridge item winter"), 7, "حالة 5")
