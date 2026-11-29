# مثال 716791 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716791-words-early-tag-count.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy stone item"), 2, "حالة 2")
تأكد_يساوي(ف("purple eye rocket code code moon"), 3, "حالة 3")
تأكد_يساوي(ف("the orange silver window stone river"), 0, "حالة 4")
تأكد_يساوي(ف("pencil river item loop pencil night river forest eye"), 4, "حالة 5")
