# مثال 191046 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191046-words-uniq-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), [], "حالة 2")
تأكد_يساوي(ف("winter purple list cloud river"), ["duolc", "tsil", "retniw"], "حالة 3")
تأكد_يساوي(ف("brown level brown planet yellow quick lazy"), ["yzal", "kciuq", "tenalp", "nworb", "nworb"], "حالة 4")
تأكد_يساوي(ف("yellow orange brown window data lazy cloud dog"), ["god", "duolc", "yzal", "nworb", "egnaro"], "حالة 5")
