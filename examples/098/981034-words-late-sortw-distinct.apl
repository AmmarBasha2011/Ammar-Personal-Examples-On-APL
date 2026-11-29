# مثال 981034 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981034-words-late-sortw-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone item market"), 2, "حالة 2")
تأكد_يساوي(ف("over silver radar over"), 3, "حالة 3")
تأكد_يساوي(ف("item kayak summer apple list banana"), 1, "حالة 4")
تأكد_يساوي(ف("planet bridge fox banana stone level orange"), 3, "حالة 5")
