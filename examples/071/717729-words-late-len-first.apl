# مثال 717729 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق طول الكلمة كنص، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717729-words-late-len-first.apl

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
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog light kayak"), "", "حالة 2")
تأكد_يساوي(ف("river tree pencil garden item orange"), "5", "حالة 3")
تأكد_يساوي(ف("tent bridge purple brown quick silver the"), "4", "حالة 4")
تأكد_يساوي(ف("garden banana planet lazy item window forest radar data"), "6", "حالة 5")
