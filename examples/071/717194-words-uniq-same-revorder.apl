# مثال 717194 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717194-words-uniq-same-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana winter"), ["winter"], "حالة 2")
تأكد_يساوي(ف("silver lazy star garden purple stone"), ["stone", "garden", "star", "lazy", "silver"], "حالة 3")
تأكد_يساوي(ف("code banana ocean fox noon ocean moon pencil"), ["pencil", "ocean", "fox", "ocean", "code"], "حالة 4")
تأكد_يساوي(ف("winter loop quick eye eye dog night"), ["night", "dog", "quick", "winter"], "حالة 5")
