# مثال 717791 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بدون أول حرف، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map tail, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717791-words-late-tail-sorted.apl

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
      r.أضف(w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), ["ree"], "حالة 2")
تأكد_يساوي(ف("market light winter silver"), ["arket", "ilver", "inter"], "حالة 3")
تأكد_يساوي(ف("tree garden noon planet moon"), ["lanet", "oon", "oon", "ree"], "حالة 4")
تأكد_يساوي(ف("moon item market item dog dog winter"), ["arket", "inter", "oon"], "حالة 5")
