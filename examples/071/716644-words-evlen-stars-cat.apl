# مثال 716644 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716644-words-evlen-stars-cat.apl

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
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item lazy over"), "*item**lazy**over*", "حالة 2")
تأكد_يساوي(ف("stone purple pencil planet silver jumps"), "*purple**pencil**planet**silver*", "حالة 3")
تأكد_يساوي(ف("radar eye moon market purple over"), "*moon**market**purple**over*", "حالة 4")
تأكد_يساوي(ف("fox eye eye data rocket tent tree apple"), "*data**rocket**tent**tree*", "حالة 5")
