# مثال 190379 — جملة: ناخد الكلمات المتماثلة، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190379-words-pal-rev-revorder.apl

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
    لو w == w[::-1]:
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon noon"), ["noon"], "حالة 2")
تأكد_يساوي(ف("data item forest jumps stone code"), [], "حالة 3")
تأكد_يساوي(ف("winter lazy planet light winter kayak banana garden"), ["kayak"], "حالة 4")
تأكد_يساوي(ف("item data apple night data yellow data garden garden"), [], "حالة 5")
