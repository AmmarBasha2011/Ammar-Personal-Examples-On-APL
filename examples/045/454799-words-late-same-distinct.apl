# مثال 454799 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454799-words-late-same-distinct.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market"), 1, "حالة 2")
تأكد_يساوي(ف("loop market data radar forest pencil"), 3, "حالة 3")
تأكد_يساوي(ف("planet summer tree cloud silver item"), 4, "حالة 4")
تأكد_يساوي(ف("bridge night night loop the the noon window bridge"), 4, "حالة 5")
