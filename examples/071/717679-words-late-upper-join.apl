# مثال 717679 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter late, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717679-words-late-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "STAR", "حالة 2")
تأكد_يساوي(ف("level radar bridge tent"), "RADAR TENT", "حالة 3")
تأكد_يساوي(ف("over brown pencil ocean winter moon yellow"), "OVER PENCIL OCEAN WINTER MOON YELLOW", "حالة 4")
تأكد_يساوي(ف("yellow forest ocean quick radar planet forest"), "YELLOW OCEAN QUICK RADAR PLANET", "حالة 5")
