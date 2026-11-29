# مثال 980703 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980703-words-nothe-tail-last.apl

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
    لو w != "the":
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "adar", "حالة 2")
تأكد_يساوي(ف("ocean bridge star orange radar dog"), "og", "حالة 3")
تأكد_يساوي(ف("night fox pencil jumps summer brown"), "rown", "حالة 4")
تأكد_يساوي(ف("kayak apple dog kayak silver code moon window jumps"), "umps", "حالة 5")
