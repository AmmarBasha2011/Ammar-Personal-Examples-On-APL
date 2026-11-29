# مثال 717764 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map two, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717764-words-late-two-sorted.apl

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
    لو w[0] >= "m":
      r.أضف(w[:2])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow window"), ["wi", "ye"], "حالة 2")
تأكد_يساوي(ف("jumps brown list summer"), ["su"], "حالة 3")
تأكد_يساوي(ف("radar over tent summer level brown winter banana"), ["ov", "ra", "su", "te", "wi"], "حالة 4")
تأكد_يساوي(ف("pencil orange item tree orange cloud kayak radar"), ["or", "or", "pe", "ra", "tr"], "حالة 5")
