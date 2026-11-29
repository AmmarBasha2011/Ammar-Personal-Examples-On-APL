# مثال 190433 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف مع الطول، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map tag, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190433-words-pal-tag-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[0] + str(طول(w)))
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item quick"), [], "حالة 2")
تأكد_يساوي(ف("light summer kayak pencil bridge stone"), ["k5"], "حالة 3")
تأكد_يساوي(ف("fox orange lazy data planet over banana banana"), [], "حالة 4")
تأكد_يساوي(ف("orange radar noon ocean stone data summer the"), ["n4", "r5"], "حالة 5")
