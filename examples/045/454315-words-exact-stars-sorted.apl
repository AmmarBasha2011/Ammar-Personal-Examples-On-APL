# مثال 454315 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454315-words-exact-stars-sorted.apl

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
تأكد_يساوي(ف("dog stone kayak"), ["*kayak*", "*stone*"], "حالة 2")
تأكد_يساوي(ف("light apple bridge radar"), ["*apple*", "*light*", "*radar*"], "حالة 3")
تأكد_يساوي(ف("planet forest tree noon moon jumps tent"), ["*jumps*"], "حالة 4")
تأكد_يساوي(ف("yellow stone fox noon bridge dog"), ["*stone*"], "حالة 5")
