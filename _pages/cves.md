---
layout: archive
title: "Discovered CVEs"
permalink: /cves/
author_profile: true
seo_title: "CVE-2026-0081 - Android NFC Vulnerability - Yilin Li"
description: "CVE-2026-0081 is an Android NFC event spoofing vulnerability discovered by Yilin Li and collaborators, officially acknowledged by the Android Security Team."
---

<style>
.cve-list {
  margin-top: 1rem;
}

.cve-entry {
  border-top: 1px solid #e5e7eb;
  padding: 1rem 0 0.35rem;
}

.cve-entry:first-child {
  border-top: 0;
  padding-top: 0;
}

.cve-heading {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  align-items: center;
  justify-content: space-between;
}

.cve-entry h2 {
  margin: 0;
  font-size: 1.05rem;
}

.cve-entry p {
  margin: 0.55rem 0;
}

.cve-subtitle {
  color: #334155;
  font-weight: 700;
}

.cve-summary {
  color: #475569;
}

.cve-label {
  border: 1px solid #cbd5e1;
  border-radius: 999px;
  padding: 0.12rem 0.5rem;
  background: #f8fafc;
  color: #475569;
  font-size: 0.74rem;
  font-weight: 700;
}

.cve-meta {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(11rem, 1fr));
  gap: 0.55rem 1rem;
  margin: 0.85rem 0 0.65rem;
}

.cve-meta div {
  min-width: 0;
}

.cve-meta dt {
  color: #64748b;
  font-size: 0.72rem;
  font-weight: 700;
  text-transform: uppercase;
}

.cve-meta dd {
  margin: 0.08rem 0 0;
  color: #334155;
}

.cve-links a {
  font-weight: 700;
}
</style>

<div class="cve-list">
  <article class="cve-entry">
    <header class="cve-heading">
      <h2><a href="https://nvd.nist.gov/vuln/detail/CVE-2026-0081">CVE-2026-0081</a></h2>
      <span class="cve-label">Android High</span>
    </header>

    <p class="cve-subtitle">Android NFC event spoofing vulnerability</p>
    <p class="cve-summary">A missing permission check in Android NFC could allow spoofing an NFC event, leading to local escalation of privilege. No additional execution privileges or user interaction are required.</p>

    <dl class="cve-meta">
      <div>
        <dt>Impact</dt>
        <dd>Local escalation of privilege</dd>
      </div>
      <div>
        <dt>Component</dt>
        <dd>Android System / NFC</dd>
      </div>
      <div>
        <dt>Severity</dt>
        <dd>Android High; CVSS v4.0: 10.0 (Critical)</dd>
      </div>
      <div>
        <dt>Weakness</dt>
        <dd>CWE-862: Missing Authorization</dd>
      </div>
      <div>
        <dt>Published</dt>
        <dd>June 17, 2026</dd>
      </div>
      <div>
        <dt>Official Acknowledgement</dt>
        <dd>Android Security Acknowledgements, June 2026</dd>
      </div>
      <div>
        <dt>Android Reference</dt>
        <dd>A-449367527</dd>
      </div>
    </dl>

    <p class="cve-links">[<a href="https://nvd.nist.gov/vuln/detail/CVE-2026-0081">NVD</a>] [<a href="https://source.android.com/docs/security/bulletin/android-17">Android Security Release Notes</a>] [<a href="https://source.android.com/docs/security/overview/acknowledgements">Android Security Acknowledgements</a>] [<a href="https://www.cve.org/CVERecord?id=CVE-2026-0081">CVE Record</a>]</p>
  </article>
</div>
