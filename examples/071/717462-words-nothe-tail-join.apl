# مثال 717462 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717462-words-nothe-tail-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver yellow"), "ilver ellow", "حالة 2")
تأكد_يساوي(ف("moon level orange quick"), "oon evel range uick", "حالة 3")
تأكد_يساوي(ف("fox planet list banana stone yellow level"), "ox lanet ist anana tone ellow evel", "حالة 4")
تأكد_يساوي(ف("noon market apple tent planet night noon rocket jumps"), "oon arket pple ent lanet ight oon ocket umps", "حالة 5")
