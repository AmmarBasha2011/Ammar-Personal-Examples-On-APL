# مثال 454281 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454281-words-exact-tag-sorted.apl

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
    لو طول(w) == 5:
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list"), [], "حالة 2")
تأكد_يساوي(ف("code window stone jumps banana"), ["j5", "s5"], "حالة 3")
تأكد_يساوي(ف("fox noon rocket summer bridge noon jumps ocean"), ["j5", "o5"], "حالة 4")
تأكد_يساوي(ف("code kayak bridge ocean rocket light loop star yellow"), ["k5", "l5", "o5"], "حالة 5")
