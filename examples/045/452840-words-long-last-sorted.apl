# مثال 452840 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق آخر حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map last, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452840-words-long-last-sorted.apl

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
      r.أضف(w[-1])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river code brown"), ["n", "r"], "حالة 2")
تأكد_يساوي(ف("dog tree item data item"), [], "حالة 3")
تأكد_يساوي(ف("banana forest the winter window dog rocket"), ["a", "r", "t", "t", "w"], "حالة 4")
تأكد_يساوي(ف("data jumps kayak loop bridge pencil star silver brown"), ["e", "k", "l", "n", "r", "s"], "حالة 5")
