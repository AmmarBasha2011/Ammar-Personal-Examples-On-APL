# مثال 980466 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980466-words-exact-cap-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy stone"), ["Lazy"], "حالة 2")
تأكد_يساوي(ف("winter item kayak eye winter stone"), ["Item"], "حالة 3")
تأكد_يساوي(ف("over forest data tree eye quick window"), ["Tree", "Data", "Over"], "حالة 4")
تأكد_يساوي(ف("radar brown list the summer tent"), ["Tent", "List"], "حالة 5")
