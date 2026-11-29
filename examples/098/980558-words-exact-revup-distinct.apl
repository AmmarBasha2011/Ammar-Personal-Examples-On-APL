# مثال 980558 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980558-words-exact-revup-distinct.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("silver orange noon"), 1, "حالة 2")
تأكد_يساوي(ف("bridge over apple planet list orange"), 2, "حالة 3")
تأكد_يساوي(ف("noon pencil pencil pencil apple window"), 1, "حالة 4")
تأكد_يساوي(ف("purple light forest apple brown night lazy"), 1, "حالة 5")
