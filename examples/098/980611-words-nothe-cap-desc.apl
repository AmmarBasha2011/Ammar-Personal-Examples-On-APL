# مثال 980611 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980611-words-nothe-cap-desc.apl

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
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("rocket"), ["Rocket"], "حالة 2")
تأكد_يساوي(ف("jumps window rocket code item brown"), ["Window", "Rocket", "Jumps", "Item", "Code", "Brown"], "حالة 3")
تأكد_يساوي(ف("kayak apple planet silver over"), ["Silver", "Planet", "Over", "Kayak", "Apple"], "حالة 4")
تأكد_يساوي(ف("market the quick fox rocket tree list"), ["Tree", "Rocket", "Quick", "Market", "List", "Fox"], "حالة 5")
