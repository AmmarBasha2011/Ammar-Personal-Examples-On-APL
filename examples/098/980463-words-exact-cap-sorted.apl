# مثال 980463 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980463-words-exact-cap-sorted.apl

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
    لو طول(w) == 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown forest brown"), [], "حالة 2")
تأكد_يساوي(ف("light apple eye rocket forest garden"), [], "حالة 3")
تأكد_يساوي(ف("fox summer night tree apple summer"), ["Tree"], "حالة 4")
تأكد_يساوي(ف("orange list banana light level lazy"), ["Lazy", "List"], "حالة 5")
