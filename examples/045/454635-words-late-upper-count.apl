# مثال 454635 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter late, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454635-words-late-upper-count.apl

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
تأكد_يساوي(ف("yellow pencil orange"), 3, "حالة 2")
تأكد_يساوي(ف("night quick purple data stone"), 4, "حالة 3")
تأكد_يساوي(ف("window garden brown cloud ocean lazy forest"), 2, "حالة 4")
تأكد_يساوي(ف("summer yellow brown level quick the jumps noon code"), 5, "حالة 5")
