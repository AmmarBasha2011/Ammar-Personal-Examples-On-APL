# مثال 980578 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980578-words-exact-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean winter"), ["*ocean*"], "حالة 2")
تأكد_يساوي(ف("lazy banana data market window"), [], "حالة 3")
تأكد_يساوي(ف("loop ocean list code kayak pencil moon garden"), ["*kayak*", "*ocean*"], "حالة 4")
تأكد_يساوي(ف("pencil silver rocket apple orange lazy jumps"), ["*apple*", "*jumps*"], "حالة 5")
