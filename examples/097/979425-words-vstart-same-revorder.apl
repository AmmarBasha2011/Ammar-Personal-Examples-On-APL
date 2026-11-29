# مثال 979425 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vstart, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979425-words-vstart-same-revorder.apl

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
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), [], "حالة 2")
تأكد_يساوي(ف("garden silver code eye banana over"), ["over", "eye"], "حالة 3")
تأكد_يساوي(ف("tent eye river ocean list"), ["ocean", "eye"], "حالة 4")
تأكد_يساوي(ف("star summer night rocket fox noon radar summer"), [], "حالة 5")
