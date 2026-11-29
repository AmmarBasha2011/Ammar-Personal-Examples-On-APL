# مثال 979694 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter pal, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979694-words-pal-same-distinct.apl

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
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver"), 0, "حالة 2")
تأكد_يساوي(ف("data brown bridge winter river ocean"), 0, "حالة 3")
تأكد_يساوي(ف("market garden eye code radar over loop forest"), 2, "حالة 4")
تأكد_يساوي(ف("the loop noon list moon river river stone quick"), 1, "حالة 5")
