# مثال 452820 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق طول الكلمة كنص، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map len, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452820-words-long-len-count.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("window"), 1, "حالة 2")
تأكد_يساوي(ف("item river tent over window purple"), 3, "حالة 3")
تأكد_يساوي(ف("over level radar pencil moon rocket market star"), 5, "حالة 4")
تأكد_يساوي(ف("tree garden over lazy planet kayak purple dog fox"), 4, "حالة 5")
