# مثال 190927 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190927-words-hasa-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("eye bridge"), [], "حالة 2")
تأكد_يساوي(ف("purple kayak cloud market"), ["marketmarket", "kayakkayak"], "حالة 3")
تأكد_يساوي(ف("quick silver data radar market winter banana"), ["bananabanana", "marketmarket", "radarradar", "datadata"], "حالة 4")
تأكد_يساوي(ف("kayak quick winter purple noon list orange"), ["orangeorange", "kayakkayak"], "حالة 5")
