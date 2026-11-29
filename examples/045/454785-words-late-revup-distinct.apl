# مثال 454785 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter late, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454785-words-late-revup-distinct.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("lazy light over"), 1, "حالة 2")
تأكد_يساوي(ف("list code lazy lazy"), 0, "حالة 3")
تأكد_يساوي(ف("eye summer tent garden star planet window"), 5, "حالة 4")
تأكد_يساوي(ف("lazy tent tree tree tent purple cloud summer market"), 5, "حالة 5")
