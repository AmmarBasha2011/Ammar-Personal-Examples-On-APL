# مثال 981030 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981030-words-late-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet light"), "aelnpt", "حالة 2")
تأكد_يساوي(ف("cloud winter yellow orange window"), "einrtwellowyaegnordinoww", "حالة 3")
تأكد_يساوي(ف("window market market stone kayak cloud"), "dinowwaekmrtaekmrtenost", "حالة 4")
تأكد_يساوي(ف("eye market stone apple jumps cloud stone"), "aekmrtenostenost", "حالة 5")
