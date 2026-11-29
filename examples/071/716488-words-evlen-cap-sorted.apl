# مثال 716488 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716488-words-evlen-cap-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("star"), ["Star"], "حالة 2")
تأكد_يساوي(ف("purple river radar noon"), ["Noon", "Purple"], "حالة 3")
تأكد_يساوي(ف("market orange quick garden list market market"), ["Garden", "List", "Market", "Market", "Market", "Orange"], "حالة 4")
تأكد_يساوي(ف("cloud the planet lazy planet garden banana winter star"), ["Banana", "Garden", "Lazy", "Planet", "Planet", "Star", "Winter"], "حالة 5")
