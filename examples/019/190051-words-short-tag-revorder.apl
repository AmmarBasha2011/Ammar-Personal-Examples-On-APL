# مثال 190051 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف مع الطول، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map tag, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190051-words-short-tag-revorder.apl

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
    لو طول(w) < 6:
      r.أضف(w[0] + str(طول(w)))
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item river forest"), ["r5", "i4"], "حالة 2")
تأكد_يساوي(ف("summer moon tent over pencil orange"), ["o4", "t4", "m4"], "حالة 3")
تأكد_يساوي(ف("orange lazy data stone garden summer noon radar"), ["r5", "n4", "s5", "d4", "l4"], "حالة 4")
تأكد_يساوي(ف("silver purple kayak garden the purple fox"), ["f3", "t3", "k5"], "حالة 5")
