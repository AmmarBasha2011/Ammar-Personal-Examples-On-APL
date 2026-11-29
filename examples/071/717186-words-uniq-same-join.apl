# مثال 717186 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717186-words-uniq-same-join.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple river"), "", "حالة 2")
تأكد_يساوي(ف("code banana stone item brown"), "code stone item brown", "حالة 3")
تأكد_يساوي(ف("jumps silver apple star cloud purple dog kayak"), "jumps silver star cloud dog", "حالة 4")
تأكد_يساوي(ف("eye stone market rocket yellow quick cloud market star"), "stone market rocket quick cloud market star", "حالة 5")
