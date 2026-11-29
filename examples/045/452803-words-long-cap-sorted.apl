# مثال 452803 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452803-words-long-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop moon pencil"), ["Pencil"], "حالة 2")
تأكد_يساوي(ف("garden moon level lazy data banana"), ["Banana", "Garden", "Level"], "حالة 3")
تأكد_يساوي(ف("eye window quick ocean stone garden pencil over"), ["Garden", "Ocean", "Pencil", "Quick", "Stone", "Window"], "حالة 4")
تأكد_يساوي(ف("orange apple brown jumps cloud rocket yellow apple"), ["Apple", "Apple", "Brown", "Cloud", "Jumps", "Orange", "Rocket", "Yellow"], "حالة 5")
