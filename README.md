# MTA Freeroam, FiveM-style UI

<p>
  <img src="https://img.shields.io/badge/MTA%3ASA-resource-C8F58A?style=flat-square&labelColor=0C120E" alt="MTA:SA resource"/>
  <img src="https://img.shields.io/badge/Lua-client%20%2B%20server-C8F58A?style=flat-square&labelColor=0C120E&logo=lua&logoColor=C8F58A" alt="Lua"/>
  <img src="https://img.shields.io/badge/Arabic-supported-C8F58A?style=flat-square&labelColor=0C120E" alt="Arabic support"/>
</p>

<div dir="rtl">

لوحة freeroam متكاملة لـ **Multi Theft Auto: San Andreas** بواجهة عصرية مستوحاة من خوادم FiveM. فيها أدوات للمركبات والانتقال (warp)، ومتصفح للحركات (animations)، ومنتقي ألوان، وخطوط عربية.

</div>

<p align="center">
  <img width="32%" alt="اللوحة الرئيسية" src="https://github.com/user-attachments/assets/1e1cbef0-3de7-4268-a16e-76094479cbce"/>
  <img width="32%" alt="صفحة من اللوحة" src="https://github.com/user-attachments/assets/acecf80a-3f7a-4f07-82e7-3e5ef7235ed3"/>
  <img width="32%" alt="صفحة من اللوحة" src="https://github.com/user-attachments/assets/7ba6e957-0397-4add-820d-64637b7adf25"/>
</p>

<div dir="rtl">

## التثبيت

</div>

1. انسخ هذا المجلد إلى <span dir="ltr">`mods/deathmatch/resources/`</span>، مثلا باسم <span dir="ltr">`[gameplay]/freeroam`</span>.
2. أوقف الـ resource الافتراضي `freeroam` إن كان يعمل، ثم شغّل:

```
refresh
start freeroam
```

<div dir="rtl">

## الملفات

| الملف | دوره |
|---:|---:|
| `meta.xml` | ملف تعريف الـ resource |
| `s.lua` | منطق الخادم |
| `z.lua`، `grids.lua` | لوحة جهة العميل (client) وتخطيطها |
| <span dir="ltr">`colorpicker/`</span> | منتقي ألوان المركبات |
| `animations.xml` | قائمة الحركات |
| `Fonts/`، `*.ttf` | الخطوط العربية وخطوط العناوين |

## فريق العمل

من تطوير **TEAM-ROOT**: Riyadh Alotaibi ([@RiyadhAlotaibi](https://github.com/RiyadhAlotaibi)) وDex.

</div>
