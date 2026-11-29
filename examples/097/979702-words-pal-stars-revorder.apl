# مثال 979702 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979702-words-pal-stars-revorder.apl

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
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop stone noon"), ["*noon*"], "حالة 2")
تأكد_يساوي(ف("cloud stone jumps market item orange"), [], "حالة 3")
تأكد_يساوي(ف("jumps ocean stone code apple star stone"), [], "حالة 4")
تأكد_يساوي(ف("ocean star kayak ocean tent winter data"), ["*kayak*"], "حالة 5")
