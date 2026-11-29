# مثال 453758 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter early, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453758-words-early-tag-distinct.apl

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
    لو w[0] < "m":
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps loop"), 2, "حالة 2")
تأكد_يساوي(ف("bridge loop jumps planet summer"), 3, "حالة 3")
تأكد_يساوي(ف("summer garden star level summer bridge market winter"), 3, "حالة 4")
تأكد_يساوي(ف("apple market jumps jumps level item quick garden tree"), 5, "حالة 5")
