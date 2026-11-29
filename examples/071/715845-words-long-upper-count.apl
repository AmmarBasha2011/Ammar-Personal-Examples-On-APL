# مثال 715845 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter long, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715845-words-long-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light lazy"), 0, "حالة 2")
تأكد_يساوي(ف("purple loop loop tree purple planet"), 3, "حالة 3")
تأكد_يساوي(ف("eye silver market item planet brown orange kayak"), 4, "حالة 4")
تأكد_يساوي(ف("light night ocean tent lazy market the data"), 1, "حالة 5")
