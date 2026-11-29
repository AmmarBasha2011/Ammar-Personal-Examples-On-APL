# مثال 715947 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715947-words-long-tag-count.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("star summer rocket"), 3, "حالة 2")
تأكد_يساوي(ف("light over radar radar stone"), 5, "حالة 3")
تأكد_يساوي(ف("over tree purple bridge garden forest list"), 7, "حالة 4")
تأكد_يساوي(ف("night noon winter brown river purple banana river quick"), 9, "حالة 5")
