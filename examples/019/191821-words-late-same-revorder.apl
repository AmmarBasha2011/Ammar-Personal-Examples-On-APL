# مثال 191821 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191821-words-late-same-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon"), ["noon"], "حالة 2")
تأكد_يساوي(ف("forest the tree ocean winter yellow"), ["yellow", "winter", "ocean", "tree", "the"], "حالة 3")
تأكد_يساوي(ف("summer planet star ocean river silver window"), ["window", "silver", "river", "ocean", "star", "planet", "summer"], "حالة 4")
تأكد_يساوي(ف("summer noon apple tent item kayak"), ["tent", "noon", "summer"], "حالة 5")
