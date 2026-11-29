# مثال 717215 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717215-words-exact-upper-cat.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent bridge dog"), "TENT", "حالة 2")
تأكد_يساوي(ف("cloud list forest item planet item"), "LISTITEMITEM", "حالة 3")
تأكد_يساوي(ف("code kayak noon winter lazy item moon"), "CODENOONLAZYITEMMOON", "حالة 4")
تأكد_يساوي(ف("loop yellow apple night kayak jumps"), "LOOP", "حالة 5")
