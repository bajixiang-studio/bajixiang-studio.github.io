-- 八吉祥：節氣療癒（24 節氣的養生、香氛、穴道、頌缽頻率）
-- 到 Supabase → SQL Editor → New query，貼上全部內容按 Run。可重複執行，不會覆蓋已填寫的內容。

create table if not exists public.solar_terms (
  term_key text primary key,              -- 節氣代碼（英文，不要改）
  sort_order int not null,                -- 1 = 小寒 … 24 = 冬至（依國曆順序）
  name text not null,                     -- 節氣名稱
  name_en text,
  quote text,           quote_en text,           -- 節氣小語
  wellness text,        wellness_en text,        -- 養生重點
  aroma text,           aroma_en text,           -- 香氛建議
  acupoints text,       acupoints_en text,       -- 穴道按摩
  frequency text,       frequency_en text,       -- 頌缽頻率
  recommend_text text,  recommend_text_en text,  -- 本期推薦（按鈕文字）
  recommend_url text,                            -- 本期推薦連結（留空＝官方 LINE）
  image_url text,                                -- 節氣主圖
  reviewer text,                                 -- 審閱老師
  date_override date,                            -- 選填：今年實際日期與自動計算不同時填這裡
  is_published boolean not null default false,   -- 勾選後才會顯示在網站
  updated_at timestamptz not null default now()
);

alter table public.solar_terms enable row level security;

drop policy if exists "solar_terms_read" on public.solar_terms;
create policy "solar_terms_read" on public.solar_terms
  for select using (is_published or public.is_admin());

drop policy if exists "solar_terms_write" on public.solar_terms;
create policy "solar_terms_write" on public.solar_terms
  for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- 24 節氣（先建立名稱，內容由後台填寫）
insert into public.solar_terms (term_key, sort_order, name, name_en) values
  ('xiaohan',      1, '小寒', 'Minor Cold'),
  ('dahan',        2, '大寒', 'Major Cold'),
  ('lichun',       3, '立春', 'Start of Spring'),
  ('yushui',       4, '雨水', 'Rain Water'),
  ('jingzhe',      5, '驚蟄', 'Awakening of Insects'),
  ('chunfen',      6, '春分', 'Spring Equinox'),
  ('qingming',     7, '清明', 'Pure Brightness'),
  ('guyu',         8, '穀雨', 'Grain Rain'),
  ('lixia',        9, '立夏', 'Start of Summer'),
  ('xiaoman',     10, '小滿', 'Grain Buds'),
  ('mangzhong',   11, '芒種', 'Grain in Ear'),
  ('xiazhi',      12, '夏至', 'Summer Solstice'),
  ('xiaoshu',     13, '小暑', 'Minor Heat'),
  ('dashu',       14, '大暑', 'Major Heat'),
  ('liqiu',       15, '立秋', 'Start of Autumn'),
  ('chushu',      16, '處暑', 'End of Heat'),
  ('bailu',       17, '白露', 'White Dew'),
  ('qiufen',      18, '秋分', 'Autumn Equinox'),
  ('hanlu',       19, '寒露', 'Cold Dew'),
  ('shuangjiang', 20, '霜降', 'Frost Descent'),
  ('lidong',      21, '立冬', 'Start of Winter'),
  ('xiaoxue',     22, '小雪', 'Minor Snow'),
  ('daxue',       23, '大雪', 'Major Snow'),
  ('dongzhi',     24, '冬至', 'Winter Solstice')
on conflict (term_key) do nothing;

-- 大雪：示範內容（尚未公開）。請老師審閱、修改後，在後台勾選「顯示在網站」才會出現。
update public.solar_terms set
  quote = '天地閉藏，適合把能量收回來，好好休養。',
  wellness = '早睡晚起，注意頭頸與腳部保暖。' || chr(10) || '飲食以溫熱為主，例如薑、桂圓、黑芝麻、根莖類。' || chr(10) || '天冷少出汗，記得補充溫水。',
  aroma = '擴香：甜橙 3 滴＋乳香 2 滴，營造溫暖安定的氛圍。' || chr(10) || '按摩：生薑精油以基底油稀釋至 2% 以下，睡前按摩腳底。',
  acupoints = '湧泉穴：腳底前三分之一凹陷處，睡前以拇指按壓 1～2 分鐘。' || chr(10) || '足三里：膝蓋外側下方約四指寬，輕按揉 1～2 分鐘。',
  frequency = '396 Hz（寶傘）：安定、守護，陪你在冬季把心收回來。',
  recommend_text = 'LINE 預約冬季頌缽靜心',
  reviewer = '（待老師審閱）',
  updated_at = now()
where term_key = 'daxue' and quote is null;
