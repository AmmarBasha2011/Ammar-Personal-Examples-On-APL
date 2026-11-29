# مثال 980169 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980169-words-hasa-twice-cat.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet purple kayak"), "planetplanetkayakkayak", "حالة 2")
تأكد_يساوي(ف("orange list stone jumps pencil"), "orangeorange", "حالة 3")
تأكد_يساوي(ف("winter river garden yellow item tent loop"), "gardengarden", "حالة 4")
تأكد_يساوي(ف("bridge moon banana lazy noon summer star orange"), "bananabananalazylazystarstarorangeorange", "حالة 5")
