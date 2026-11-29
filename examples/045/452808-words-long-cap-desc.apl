# مثال 452808 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452808-words-long-cap-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver item rocket"), ["Silver", "Rocket"], "حالة 2")
تأكد_يساوي(ف("stone kayak level level planet"), ["Stone", "Planet", "Level", "Level", "Kayak"], "حالة 3")
تأكد_يساوي(ف("winter moon ocean star level jumps bridge forest"), ["Winter", "Ocean", "Level", "Jumps", "Forest", "Bridge"], "حالة 4")
تأكد_يساوي(ف("loop orange quick over forest stone fox quick"), ["Stone", "Quick", "Quick", "Orange", "Forest"], "حالة 5")
