# مثال 717687 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717687-words-late-upper-revorder.apl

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
تأكد_يساوي(ف("tree"), ["TREE"], "حالة 2")
تأكد_يساوي(ف("garden winter yellow forest"), ["YELLOW", "WINTER"], "حالة 3")
تأكد_يساوي(ف("quick over moon data night night light"), ["NIGHT", "NIGHT", "MOON", "OVER", "QUICK"], "حالة 4")
تأكد_يساوي(ف("list apple market dog rocket over brown"), ["OVER", "ROCKET", "MARKET"], "حالة 5")
