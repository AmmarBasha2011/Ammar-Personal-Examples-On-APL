# مثال 717680 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717680-words-late-upper-count.apl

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
      r.أضف(w.علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver rocket"), 2, "حالة 2")
تأكد_يساوي(ف("noon forest banana forest forest loop"), 1, "حالة 3")
تأكد_يساوي(ف("forest bridge level brown noon jumps rocket bridge"), 2, "حالة 4")
تأكد_يساوي(ف("planet forest over pencil pencil star window"), 6, "حالة 5")
