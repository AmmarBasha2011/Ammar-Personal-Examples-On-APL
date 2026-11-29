# مثال 453029 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter vstart, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453029-words-vstart-upper-join.apl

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
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple banana winter"), "", "حالة 2")
تأكد_يساوي(ف("list stone summer list"), "", "حالة 3")
تأكد_يساوي(ف("code ocean radar summer purple item list summer"), "OCEAN ITEM", "حالة 4")
تأكد_يساوي(ف("forest stone brown apple light noon list eye"), "APPLE EYE", "حالة 5")
