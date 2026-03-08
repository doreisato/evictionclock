-- EvictionClock v1.0.0
-- Supabase schema for state eviction notice rules

create table if not exists public.eviction_state_rules (
  state_code text primary key,
  notice_period_days integer not null,
  tenant_rights text[] not null,
  legal_aid_url text not null,
  source_url text not null,
  updated_at timestamptz default now()
);

alter table public.eviction_state_rules enable row level security;

do $$ begin
  create policy "public_read_eviction_rules" on public.eviction_state_rules
    for select using (true);
exception when duplicate_object then null; end $$;

insert into public.eviction_state_rules (state_code, notice_period_days, tenant_rights, legal_aid_url, source_url) values
('AL',7,ARRAY['Landlord must provide written notice before filing eviction.','You can appear in court and present defenses.','You may negotiate payment plans before judgment.'],'https://www.lawhelp.org/find-legal-help?state=AL','https://www.law.cornell.edu/wex/eviction'),
('AK',7,ARRAY['Written notice required before filing.','Tenant may cure nonpayment within notice period.','Court hearing required before lockout.'],'https://www.lawhelp.org/find-legal-help?state=AK','https://www.law.cornell.edu/wex/eviction'),
('AZ',5,ARRAY['5-day notice for nonpayment is typical.','Only court can issue eviction order.','Self-help lockouts are prohibited.'],'https://www.lawhelp.org/find-legal-help?state=AZ','https://www.law.cornell.edu/wex/eviction'),
('AR',3,ARRAY['Written notice required.','Court process required for removal.','Tenant can contest claims in court.'],'https://www.lawhelp.org/find-legal-help?state=AR','https://www.law.cornell.edu/wex/eviction'),
('CA',3,ARRAY['3-day notice is common for nonpayment.','Right to court hearing before removal.','Local protections may add time and defenses.'],'https://www.lawhelp.org/find-legal-help?state=CA','https://www.law.cornell.edu/wex/eviction'),
('CO',10,ARRAY['Demand for compliance/payment required first.','Tenant may cure in allowed period.','Court order required for sheriff enforcement.'],'https://www.lawhelp.org/find-legal-help?state=CO','https://www.law.cornell.edu/wex/eviction'),
('CT',3,ARRAY['Notice to quit required before filing.','Right to appear and defend in housing court.','No lockout without court judgment.'],'https://www.lawhelp.org/find-legal-help?state=CT','https://www.law.cornell.edu/wex/eviction'),
('DE',5,ARRAY['Written demand required.','Court filing required before eviction.','Tenant can raise habitability defenses.'],'https://www.lawhelp.org/find-legal-help?state=DE','https://www.law.cornell.edu/wex/eviction'),
('FL',3,ARRAY['3-day notice for nonpayment is typical.','Tenant can deposit rent into court in some cases.','Only sheriff can execute writ.'],'https://www.lawhelp.org/find-legal-help?state=FL','https://www.law.cornell.edu/wex/eviction'),
('GA',3,ARRAY['Demand for possession required first.','Court hearing required for dispossessory action.','No self-help evictions allowed.'],'https://www.lawhelp.org/find-legal-help?state=GA','https://www.law.cornell.edu/wex/eviction'),
('HI',5,ARRAY['Written notice required for nonpayment.','Landlord must use court process.','Tenant may assert defenses at hearing.'],'https://www.lawhelp.org/find-legal-help?state=HI','https://www.law.cornell.edu/wex/eviction'),
('ID',3,ARRAY['3-day notice often used for nonpayment.','Court action required for eviction.','Tenant can request hearing and respond.'],'https://www.lawhelp.org/find-legal-help?state=ID','https://www.law.cornell.edu/wex/eviction'),
('IL',5,ARRAY['5-day notice for nonpayment is common.','Right to court process and defense.','Retaliatory eviction protections may apply.'],'https://www.lawhelp.org/find-legal-help?state=IL','https://www.law.cornell.edu/wex/eviction'),
('IN',10,ARRAY['Notice required before filing in many cases.','Court judgment required for removal.','Tenant may seek legal aid for defenses.'],'https://www.lawhelp.org/find-legal-help?state=IN','https://www.law.cornell.edu/wex/eviction'),
('IA',3,ARRAY['3-day notice commonly used for nonpayment.','Court process required before lockout.','Tenant can contest amount owed.'],'https://www.lawhelp.org/find-legal-help?state=IA','https://www.law.cornell.edu/wex/eviction'),
('KS',3,ARRAY['Written notice required.','Tenant may cure in some situations.','Court order required for eviction.'],'https://www.lawhelp.org/find-legal-help?state=KS','https://www.law.cornell.edu/wex/eviction'),
('KY',7,ARRAY['7-day notice often applies to nonpayment.','Court process required before removal.','Tenant may assert procedural defects.'],'https://www.lawhelp.org/find-legal-help?state=KY','https://www.law.cornell.edu/wex/eviction'),
('LA',5,ARRAY['Notice period may vary by lease and cause.','Only court can authorize eviction.','Tenant can raise defenses in court.'],'https://www.lawhelp.org/find-legal-help?state=LA','https://www.law.cornell.edu/wex/eviction'),
('ME',7,ARRAY['Written notice required before filing.','Tenant may cure in specified cases.','Court process is mandatory.'],'https://www.lawhelp.org/find-legal-help?state=ME','https://www.law.cornell.edu/wex/eviction'),
('MD',10,ARRAY['Notice and filing procedures vary by cause.','Right to hearing before judgment.','Only authorized officers may remove tenants.'],'https://www.lawhelp.org/find-legal-help?state=MD','https://www.law.cornell.edu/wex/eviction'),
('MA',14,ARRAY['Notice to quit required first.','Strong procedural protections in housing court.','Tenant may request mediation and assistance.'],'https://www.lawhelp.org/find-legal-help?state=MA','https://www.law.cornell.edu/wex/eviction'),
('MI',7,ARRAY['Written demand/notice required.','Court hearing required before judgment.','Tenant can challenge improper notices.'],'https://www.lawhelp.org/find-legal-help?state=MI','https://www.law.cornell.edu/wex/eviction'),
('MN',14,ARRAY['Eviction requires court action.','Tenants may raise repair/habitability claims.','No lockout without judicial process.'],'https://www.lawhelp.org/find-legal-help?state=MN','https://www.law.cornell.edu/wex/eviction'),
('MS',3,ARRAY['Notice often required before filing.','Court order required for removal.','Tenant may appear and contest claims.'],'https://www.lawhelp.org/find-legal-help?state=MS','https://www.law.cornell.edu/wex/eviction'),
('MO',10,ARRAY['Notice requirements depend on lease violation type.','Court process mandatory.','Tenant can seek continuance and legal aid.'],'https://www.lawhelp.org/find-legal-help?state=MO','https://www.law.cornell.edu/wex/eviction'),
('MT',3,ARRAY['Written notice required.','Tenant may cure in some nonpayment cases.','Only court and sheriff can remove.'],'https://www.lawhelp.org/find-legal-help?state=MT','https://www.law.cornell.edu/wex/eviction'),
('NE',7,ARRAY['Notice period required prior to filing.','Court hearing required.','Tenant can raise legal defenses.'],'https://www.lawhelp.org/find-legal-help?state=NE','https://www.law.cornell.edu/wex/eviction'),
('NV',7,ARRAY['Written notice and procedural timelines apply.','Tenant may contest eviction in court.','No self-help lockouts permitted.'],'https://www.lawhelp.org/find-legal-help?state=NV','https://www.law.cornell.edu/wex/eviction'),
('NH',7,ARRAY['Landlord must provide proper notice.','Court action required for possession.','Tenant may cure nonpayment in specific cases.'],'https://www.lawhelp.org/find-legal-help?state=NH','https://www.law.cornell.edu/wex/eviction'),
('NJ',30,ARRAY['Good-cause protections apply in many cases.','Formal court process required.','Tenant may assert multiple statutory defenses.'],'https://www.lawhelp.org/find-legal-help?state=NJ','https://www.law.cornell.edu/wex/eviction'),
('NM',3,ARRAY['3-day notice often used for nonpayment.','Court process required for removal.','Tenant can challenge unlawful notice/service.'],'https://www.lawhelp.org/find-legal-help?state=NM','https://www.law.cornell.edu/wex/eviction'),
('NY',14,ARRAY['14-day rent demand common for nonpayment.','Strong right to hearing and representation resources.','Eviction requires warrant issued by court.'],'https://www.lawhelp.org/find-legal-help?state=NY','https://www.law.cornell.edu/wex/eviction'),
('NC',10,ARRAY['10-day demand period common for nonpayment.','Court hearing required before eviction order.','Tenant can appeal judgments.'],'https://www.lawhelp.org/find-legal-help?state=NC','https://www.law.cornell.edu/wex/eviction'),
('ND',3,ARRAY['Written notice before filing is required.','Court process is mandatory.','Tenant may challenge factual/legal basis.'],'https://www.lawhelp.org/find-legal-help?state=ND','https://www.law.cornell.edu/wex/eviction'),
('OH',3,ARRAY['3-day notice to leave premises required.','Court hearing required.','Tenant may raise defenses and counterclaims.'],'https://www.lawhelp.org/find-legal-help?state=OH','https://www.law.cornell.edu/wex/eviction'),
('OK',5,ARRAY['Notice required and varies by violation type.','Court action mandatory for eviction.','Tenant can contest in court.'],'https://www.lawhelp.org/find-legal-help?state=OK','https://www.law.cornell.edu/wex/eviction'),
('OR',10,ARRAY['Notice timelines vary by tenancy duration and cause.','Court process required for lockout.','Tenant protections include improper-notice defenses.'],'https://www.lawhelp.org/find-legal-help?state=OR','https://www.law.cornell.edu/wex/eviction'),
('PA',10,ARRAY['Notice to quit often required first.','Tenant has right to hearing.','Only sheriff can carry out eviction order.'],'https://www.lawhelp.org/find-legal-help?state=PA','https://www.law.cornell.edu/wex/eviction'),
('RI',5,ARRAY['Written notice required before filing.','Court process mandatory.','Tenant may cure in some cases.'],'https://www.lawhelp.org/find-legal-help?state=RI','https://www.law.cornell.edu/wex/eviction'),
('SC',5,ARRAY['Notice and hearing required before eviction.','Tenant can challenge amount/service.','No self-help eviction.'],'https://www.lawhelp.org/find-legal-help?state=SC','https://www.law.cornell.edu/wex/eviction'),
('SD',3,ARRAY['Written notice required.','Court judgment needed for removal.','Tenant may respond and request hearing.'],'https://www.lawhelp.org/find-legal-help?state=SD','https://www.law.cornell.edu/wex/eviction'),
('TN',14,ARRAY['Notice requirements vary by lease breach and county.','Court process required.','Tenant can present defenses and evidence.'],'https://www.lawhelp.org/find-legal-help?state=TN','https://www.law.cornell.edu/wex/eviction'),
('TX',3,ARRAY['3-day notice to vacate common unless lease differs.','Court hearing required for judgment.','Tenant can appeal judgment within statutory window.'],'https://www.lawhelp.org/find-legal-help?state=TX','https://www.law.cornell.edu/wex/eviction'),
('UT',3,ARRAY['Notice required prior to unlawful detainer action.','Court order required for lockout.','Tenant may contest and request hearing.'],'https://www.lawhelp.org/find-legal-help?state=UT','https://www.law.cornell.edu/wex/eviction'),
('VT',14,ARRAY['Notice periods depend on cause and tenancy type.','Court process required for possession.','Tenant may seek legal aid and mediation.'],'https://www.lawhelp.org/find-legal-help?state=VT','https://www.law.cornell.edu/wex/eviction'),
('VA',5,ARRAY['5-day pay-or-quit common for nonpayment.','Court hearing required before eviction order.','Tenant can cure or contest in court.'],'https://www.lawhelp.org/find-legal-help?state=VA','https://www.law.cornell.edu/wex/eviction'),
('WA',14,ARRAY['14-day notice for nonpayment commonly applies.','Court process mandatory for removal.','Right to legal counsel may apply in many cases.'],'https://www.lawhelp.org/find-legal-help?state=WA','https://www.law.cornell.edu/wex/eviction'),
('WV',5,ARRAY['Written notice required in many circumstances.','Court order needed before removal.','Tenant can challenge process defects.'],'https://www.lawhelp.org/find-legal-help?state=WV','https://www.law.cornell.edu/wex/eviction'),
('WI',5,ARRAY['Notice requirements vary by lease/violation.','Court process required before eviction.','Tenant may cure certain defaults.'],'https://www.lawhelp.org/find-legal-help?state=WI','https://www.law.cornell.edu/wex/eviction'),
('WY',3,ARRAY['Written notice required before filing.','Court process mandatory for possession.','Tenant can appear and defend.'],'https://www.lawhelp.org/find-legal-help?state=WY','https://www.law.cornell.edu/wex/eviction')
on conflict (state_code) do update set
  notice_period_days = excluded.notice_period_days,
  tenant_rights = excluded.tenant_rights,
  legal_aid_url = excluded.legal_aid_url,
  source_url = excluded.source_url,
  updated_at = now();