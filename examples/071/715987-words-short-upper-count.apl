# مثال 715987 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter short, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715987-words-short-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tree summer"), 1, "حالة 2")
تأكد_يساوي(ف("winter yellow data planet banana moon"), 2, "حالة 3")
تأكد_يساوي(ف("lazy lazy fox quick silver quick dog"), 4, "حالة 4")
تأكد_يساوي(ف("over orange ocean silver the night tent fox apple"), 4, "حالة 5")
