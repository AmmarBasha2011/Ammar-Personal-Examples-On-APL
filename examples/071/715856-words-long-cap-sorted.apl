# مثال 715856 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715856-words-long-cap-sorted.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden"), ["Garden"], "حالة 2")
تأكد_يساوي(ف("stone fox over rocket pencil"), ["Pencil", "Rocket"], "حالة 3")
تأكد_يساوي(ف("the yellow tent pencil yellow banana jumps"), ["Banana", "Pencil", "Yellow", "Yellow"], "حالة 4")
تأكد_يساوي(ف("radar jumps stone tree code eye quick silver light"), ["Silver"], "حالة 5")
