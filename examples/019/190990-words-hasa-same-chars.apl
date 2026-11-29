# مثال 190990 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasa, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190990-words-hasa-same-chars.apl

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
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level moon item"), 0, "حالة 2")
تأكد_يساوي(ف("garden quick window quick level"), 6, "حالة 3")
تأكد_يساوي(ف("star light data bridge rocket lazy market"), 18, "حالة 4")
تأكد_يساوي(ف("planet garden stone forest noon pencil jumps orange tree"), 18, "حالة 5")
