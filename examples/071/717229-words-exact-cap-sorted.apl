# مثال 717229 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717229-words-exact-cap-sorted.apl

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
تأكد_يساوي(ف("yellow garden"), [], "حالة 2")
تأكد_يساوي(ف("eye tree silver jumps loop level"), ["Loop", "Tree"], "حالة 3")
تأكد_يساوي(ف("summer purple item light window"), ["Item"], "حالة 4")
تأكد_يساوي(ف("night planet rocket moon purple the list"), ["List", "Moon"], "حالة 5")
