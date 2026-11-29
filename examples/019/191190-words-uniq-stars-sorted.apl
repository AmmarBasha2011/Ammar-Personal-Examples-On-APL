# مثال 191190 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191190-words-uniq-stars-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox level"), ["*fox*"], "حالة 2")
تأكد_يساوي(ف("loop radar forest noon tent"), ["*forest*"], "حالة 3")
تأكد_يساوي(ف("brown list window noon yellow moon"), ["*brown*", "*list*"], "حالة 4")
تأكد_يساوي(ف("data pencil banana winter data rocket moon noon yellow"), ["*pencil*", "*rocket*", "*winter*"], "حالة 5")
