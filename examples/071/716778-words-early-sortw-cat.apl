# مثال 716778 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716778-words-early-sortw-cat.apl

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
    لو w[0] < "m":
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star garden winter"), "adegnr", "حالة 2")
تأكد_يساوي(ف("dog garden jumps star"), "dgoadegnrjmpsu", "حالة 3")
تأكد_يساوي(ف("river moon list bridge kayak level kayak"), "ilstbdegiraakkyeellvaakky", "حالة 4")
تأكد_يساوي(ف("stone jumps star winter garden market noon"), "jmpsuadegnr", "حالة 5")
