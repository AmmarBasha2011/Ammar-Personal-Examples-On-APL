# مثال 980916 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980916-words-late-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone"), ["STONE"], "حالة 2")
تأكد_يساوي(ف("the river star level bridge"), ["STAR", "RIVER", "THE"], "حالة 3")
تأكد_يساوي(ف("list fox lazy item lazy summer moon"), ["MOON", "SUMMER"], "حالة 4")
تأكد_يساوي(ف("list night brown cloud item ocean list code"), ["OCEAN", "NIGHT"], "حالة 5")
