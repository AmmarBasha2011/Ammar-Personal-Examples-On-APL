# مثال 453787 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453787-words-early-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), [], "حالة 2")
تأكد_يساوي(ف("star garden fox summer"), ["fox", "garden"], "حالة 3")
تأكد_يساوي(ف("bridge lazy window stone moon brown lazy"), ["lazy", "brown", "lazy", "bridge"], "حالة 4")
تأكد_يساوي(ف("eye fox stone pencil tree the moon quick quick"), ["fox", "eye"], "حالة 5")
