# مثال 716475 — جملة: ناخد الكلمات طولها زوجي، نطبّق التحويل لكبير، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter evlen, map upper, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716475-words-evlen-upper-distinct.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w.علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code dog"), 1, "حالة 2")
تأكد_يساوي(ف("summer brown purple lazy dog kayak"), 3, "حالة 3")
تأكد_يساوي(ف("lazy summer brown rocket market brown pencil"), 5, "حالة 4")
تأكد_يساوي(ف("rocket silver star pencil tent item"), 6, "حالة 5")
