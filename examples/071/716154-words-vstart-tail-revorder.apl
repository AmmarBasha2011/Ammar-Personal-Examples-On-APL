# مثال 716154 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716154-words-vstart-tail-revorder.apl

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
    لو w[0] في "aeiou":
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana list data"), [], "حالة 2")
تأكد_يساوي(ف("data market item list list"), ["tem"], "حالة 3")
تأكد_يساوي(ف("eye winter ocean item summer lazy fox"), ["tem", "cean", "ye"], "حالة 4")
تأكد_يساوي(ف("orange kayak list yellow apple pencil ocean orange"), ["range", "cean", "pple", "range"], "حالة 5")
