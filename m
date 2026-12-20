Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797765600;
	b=IaaK+SBcLvbHUe7v20UfgQnzIf5IHhSU9M7OZAugsoynBGVFhQ//BplQZUhYJOtZdI8Q
	 zPNCELzRrmQyptE8X7txQVJR86S0Div8XwMFXpm4+HN0p7olvHWcqOhFJTf0791i04PiA
	 wgcbBeNUqkJZbFj+zX/VbNkMsFr8+F5biwdYKBKZ2RE0ewYri3kz7uMXPd/agWf7fsKiO
	 lACG6O0J9h4o34ER8YZ9+EzTOxK5DJ7KV9R9aC5MzXL15iqPGKpc70CGo035fpGXnHjDU
	 haoZV/IFHFPiFej6YNdGYouy3Nt4A7/2fw7iltuHroVScElnziFt+0nmJcagjVXQYTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
	b=Q9GNLzLlZCclz/4H5EkZ+z4RC9/JZ9WCzLyfh1zEcSLamrrp6gCLANDYrQEAuQKOgcag
	 fZ642kM98RKWu6eKZMZ224FYHrEcMKVxA7o20SEIkkTz2Vxn7oBiWBRZF8SHzn+vhCb2f
	 vo0ky9fQms8OcWhrGxZxObGfHgtZgCPsl47J9uA8hElsYGphVu3b1vcsNKPsTYfbKayTg
	 pYouj16K36Ka0alHA3jbkOJwgsMFPG8RqrgW06BENUIughKwfxRLOBv8ulGd3pXUdiZ5l
	 vDTOtumqJAn0hABv2XqSOgmEnx3eY6dNQZg5mTx/3i9BeZ1VJvR9ao+azBpyUO2xCQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3XOWH2B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848EF606A32F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 11:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3XOWH2B
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-681e5bf3614so431773d50.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 03:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797765598; cv=none;
        d=google.com; s=arc-20260327;
        b=Bx/hzrJuQGHQiggIm5C1MCCrXa3pV8A3Vrbv4653g3SghLAh+CIKEfVIbB2NepeXLt
         5lrH50NBDBc72r6lGvOsP08H+xSZcKrZvpJURpGKa5+gT+6A3+clMdpQNhf8rLrnegK3
         X6oPvR2jbW9iJBXX+BVgN0cLQvEV8MyclrlLHDijQUSng6dqdjLg+4K45mrRtJTFGXHz
         Q/Z1awqx3Z9qTPFjlbOGqz868vYJZCOSvbs3T1/5M9HANsUMIgpWiB/MLpWVHcLBio91
         D1ciazDJnEJGO1zm7hdKjZ6tEta2C2bnjJOJpYZnZyTbb5+G0CfyeRo/vngTBhXDVKPu
         2Pew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        fh=IQKyN4ntto/8wjg6fBek41oi4VovtmK4RDWhPa8MytQ=;
        b=DOOq8PuDmhaa2vz4kpaXrNmR9TsdelJSUnG4BBsd21c50MWppUhVvq6Vc7A24nMLsN
         +s1mpQSzu8h2poEWuR0UBQJaOPArG/qv9PG9M2B+BA1XEDCHsSfYyi8qQcl39qAOTNZt
         jDhnrp9LQMbsYel+EBukt7W+t78GDAu7cnfF1rbfsg+NOwh0t1h3nrPyLduMPsXyJwew
         +FNqWpRE2FNxK/f9x5BllCEVJdVgVJxpjFbyn+MJ2ILLNmWGSmtsVj8tbKMtk7CM/Hej
         f3kaQzYBLIy6GqiZVTRqPSh37uEmD7K2AVWbVljnq0gSx6zBVzqElv70dNteiNv05IoC
         3ZqA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765598; x=1798370398; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=X3XOWH2Bhoo40uoEc6R1bTyz2RVurJZGqGgivuJ1WECR22qBL/erh+0fnqyugTq7+3
         YG7eNTvNlBIW4kst/LZKCwdbSC7OybPC6WxvHVe1CySeOl8Cv7+Olwutq5aoIRUpspY3
         sw1jJYFx3+szTv210YaoO3D520zysY6N9cbjKtOJf8+x2BXYj8HSyZey14xSYkcomPN8
         jhLLun037H5ZrifqoOemjJvZm0mBlo2YVqGn6QCkuXhp9ynG3eDpvsQwGKoauCC5rO1Z
         OHMFPPy4PP7SlHsU1TniNqivVImJcr1inoI06CbGPKcTbsRtP54mWBtiWO6g4HbiAEfa
         aRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765598; x=1798370398;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=OfBa4N9pwtTp0n99a7p4XaNQuhKUq9k5nAMOdGPhZsKpkMPgeYhs4ahBFf5Z4jOKoh
         3UmifVohTpZV9EHZyJ0US3DOI0nkkixdkycKIunnVe5eGZq5J0aMEn+DeA3itcThVWHw
         1IQYJ5HeC7hzeQkvm39u0poLpifAYQpAF7+JAYXDInrlq7YSJXtGasz5vEbYJuPgZYSI
         mbg0vmunY5SMaJnfxL2EOCYQ1KiuPaawBvgaHjfG7xpP5t2b1CvSEG064ZZ3CEoeuVKj
         vVtQLuAxFad6xPSwqmbX1gl464sSILyx3hqmd6M5L1j7MxYhhZ+yKUAL0Ythb20YiT+/
         a2pg==
X-Forwarded-Encrypted: i=1; AL+hErFmGZmdTKl3JDhPLijJpmTudkl/Lg8v7zhmvRdAvOfOi50Im8A4jf/HywaFG7OPdHHuX6r+lPAWplSGdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQlJjUy1nXvXtYA1q1Q/XewUDHOsJqOZzDA/kFgujg4ps3GGaS
	VUqgD89tW/1NXtCKo1xPzW8IQA5HNeDwU2s0dRAJi+R7sZeSr3b307tlOKbm8OReKL82XK1LGEU
	AuC0aqMKngoXRlnBizcDfpnJzpezqRDA=
X-Gm-Gg: AZFdTZeDeD4Q9lcFcLw4A1EETMBY3saelmqUif6Xdy81vuCzdW+G7/czr7DMgeelJEw
	iZpIGKyZnMHLVy2OpTaw1UkeHQSqL252DcG8EhIlzFWdYh4nbTYnce82qUoNIAPkUiffVb5O7cp
	FCs47UTa4CTRwrBy5rTqFkXZNTneqb5Q/Xqx75JWnMRnbNAkemlEkZC+7I3rggSaNEgXhxmuXky
	h3QLfpx/r2WaANj8d0xB5H8uXdWxUyG+7zjuuarue7zSDBZiGBSCNYsQLqJWWf4wku76KUHjgvT
	hLu7rjXaCQctyktedJj/KbK8Cc3Z5Cx20MLSt84xFezRztWQ+QZMjrQfOsq1k6vMKvY1neJ2JMZ
	SfR9CqabFG8hAkgYUUUOuMAjSKJDmBOswsaWoZqXyTrCKxOq9qFY+P2YkK6rlh38PUaF/WF93ys
	ioL68HBRPMsdDyJOkuVCtvn5xfT9zpAO8y5Kg0UZ7w3+9V0U877vE2H5hzZg==
X-Received: by 2002:a05:690e:128b:b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-681d9f94ed6mr1058684d50.94.1797765598471; Sun, 20 Dec 2026
 03:19:58 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:19:57 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:19:57 +0100
X-Gm-Features: Aa3M54ryifoLy5F4XXdGAl0f_epninnpDpzx4heo5SkTf_yx4J68sqnjLQItp3A
Message-ID: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
Subject: Re: [BUG] ipvs: replies of a connection leave with the address of
 another virtual service after a conn_tab resize
To: ja@ssi.bg
Cc: zrgu@stu.xjtu.edu.cn, horms@kernel.org, pablo@netfilter.org, fw@strlen.de, 
	lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	netdev@vger.kernel.org, regressions@lists.linux.dev, xingfeng@stu.xjtu.edu.cn, 
	p-zhang@xjtu.edu.cn
Content-Type: multipart/mixed; boundary="000000000000e3220406630eeb12"

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="UTF-8"

Hi Julian,

You said the NAT-collision patch in your reply was not tested yet, so
I tested it.

Setup: v7.4-rc7 with your "[PATCH RFC nf v2] ipvs: fix connection
reuse with the resizable hash tables" applied first, then this patch
on top. Two network namespaces for client and real server, two NAT
virtual services (VIP1, VIP2) sharing one real server, rr scheduler,
ipvsadm/iptables NAT as in the bug report. I wrote a reproducer
following the scenario in your and Daniel's messages: a client opens
a connection to VIP1 from a given source port, the real server
closes, the client reconnects from the same source port to VIP2,
repeated continuously under load for 30 seconds, while watching with
tcpdump for a SYN-ACK whose source address does not match the VIP the
client actually connected to. I ran three variants of this: one that
forces conn_tab to resize on every check (conn_lfactor=0), one that
only lets it grow, and one that holds the table at a fixed size, to
see whether the bug needs a resize in either direction or happens
regardless.

Unpatched (v7.4-rc7, no ipvs fix): misrouted SYN-ACKs in all three
variants, 771 to 1223 wrong out of roughly 6000 to 7000 pairs per
30-second run, resize counts (checked independently with a kprobe on
conn_resize_work_handler) ranging from 21 to 169 depending on the
variant.

With v2 and this patch applied: zero misrouted SYN-ACKs in all three
variants, with resize counts in the same range as the unpatched runs
(21 to 169), so the fix is not just happening to avoid resizes.

To make sure the NAT-collision patch itself was doing the work, and
not just its v2 prerequisite, I reverted this patch alone, rebuilt
with v2 still applied, and reran the same three variants: the
misrouting came back in all three (923, 359 and 1016 wrong
respectively), confirming this patch is what is needed, not only v2.

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings.

The test setup and analysis were prepared with the help of Claude, an
AI coding assistant. I read the patch, built it, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="US-ASCII"; name="0004-reply-ipvs-natcol-tested-by.txt"
Content-Disposition: attachment; 
	filename="0004-reply-ipvs-natcol-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: cf1fe6494c893a8_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA0IE9GIDQuClNFTkQgVE86IGphQHNzaS5iZwpD
QzogenJndUBzdHUueGp0dS5lZHUuY24sIGhvcm1zQGtlcm5lbC5vcmcsIHBhYmxvQG5ldGZpbHRl
ci5vcmcsIGZ3QHN0cmxlbi5kZSwgbHZzLWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZmlsdGVy
LWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lv
bnNAbGlzdHMubGludXguZGV2LCB4aW5nZmVuZ0BzdHUueGp0dS5lZHUuY24sIHAtemhhbmdAeGp0
dS5lZHUuY24KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW0JVR10gaXB2czogcmVw
bGllcyBvZiBhIGNvbm5lY3Rpb24gbGVhdmUgd2l0aCB0aGUgYWRkcmVzcyBvZiBhbm90aGVyIHZp
cnR1YWwgc2VydmljZSBhZnRlciBhIGNvbm5fdGFiIHJlc2l6ZQo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CkVWRVJZVEhJTkcg
QkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZLgpDT1BZIEFMTCBP
RiBJVCwgRVhBQ1RMWSBBUyBJUy4KRE8gTk9UIENIQU5HRSwgU1VNTUFSSVpFLCBPUiBSRUZPUk1B
VCBBTlkgT0YgSVQuCi0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgU1RBUlQgKGNvcHkgZnJvbSBoZXJl
KSAtLS0tLS0tLS0tLS0tLS0tLQpIaSBKdWxpYW4sCgpZb3Ugc2FpZCB0aGUgTkFULWNvbGxpc2lv
biBwYXRjaCBpbiB5b3VyIHJlcGx5IHdhcyBub3QgdGVzdGVkIHlldCwgc28KSSB0ZXN0ZWQgaXQu
CgpTZXR1cDogdjcuNC1yYzcgd2l0aCB5b3VyICJbUEFUQ0ggUkZDIG5mIHYyXSBpcHZzOiBmaXgg
Y29ubmVjdGlvbgpyZXVzZSB3aXRoIHRoZSByZXNpemFibGUgaGFzaCB0YWJsZXMiIGFwcGxpZWQg
Zmlyc3QsIHRoZW4gdGhpcyBwYXRjaApvbiB0b3AuIFR3byBuZXR3b3JrIG5hbWVzcGFjZXMgZm9y
IGNsaWVudCBhbmQgcmVhbCBzZXJ2ZXIsIHR3byBOQVQKdmlydHVhbCBzZXJ2aWNlcyAoVklQMSwg
VklQMikgc2hhcmluZyBvbmUgcmVhbCBzZXJ2ZXIsIHJyIHNjaGVkdWxlciwKaXB2c2FkbS9pcHRh
YmxlcyBOQVQgYXMgaW4gdGhlIGJ1ZyByZXBvcnQuIEkgd3JvdGUgYSByZXByb2R1Y2VyCmZvbGxv
d2luZyB0aGUgc2NlbmFyaW8gaW4geW91ciBhbmQgRGFuaWVsJ3MgbWVzc2FnZXM6IGEgY2xpZW50
IG9wZW5zCmEgY29ubmVjdGlvbiB0byBWSVAxIGZyb20gYSBnaXZlbiBzb3VyY2UgcG9ydCwgdGhl
IHJlYWwgc2VydmVyCmNsb3NlcywgdGhlIGNsaWVudCByZWNvbm5lY3RzIGZyb20gdGhlIHNhbWUg
c291cmNlIHBvcnQgdG8gVklQMiwKcmVwZWF0ZWQgY29udGludW91c2x5IHVuZGVyIGxvYWQgZm9y
IDMwIHNlY29uZHMsIHdoaWxlIHdhdGNoaW5nIHdpdGgKdGNwZHVtcCBmb3IgYSBTWU4tQUNLIHdo
b3NlIHNvdXJjZSBhZGRyZXNzIGRvZXMgbm90IG1hdGNoIHRoZSBWSVAgdGhlCmNsaWVudCBhY3R1
YWxseSBjb25uZWN0ZWQgdG8uIEkgcmFuIHRocmVlIHZhcmlhbnRzIG9mIHRoaXM6IG9uZSB0aGF0
CmZvcmNlcyBjb25uX3RhYiB0byByZXNpemUgb24gZXZlcnkgY2hlY2sgKGNvbm5fbGZhY3Rvcj0w
KSwgb25lIHRoYXQKb25seSBsZXRzIGl0IGdyb3csIGFuZCBvbmUgdGhhdCBob2xkcyB0aGUgdGFi
bGUgYXQgYSBmaXhlZCBzaXplLCB0bwpzZWUgd2hldGhlciB0aGUgYnVnIG5lZWRzIGEgcmVzaXpl
IGluIGVpdGhlciBkaXJlY3Rpb24gb3IgaGFwcGVucwpyZWdhcmRsZXNzLgoKVW5wYXRjaGVkICh2
Ny40LXJjNywgbm8gaXB2cyBmaXgpOiBtaXNyb3V0ZWQgU1lOLUFDS3MgaW4gYWxsIHRocmVlCnZh
cmlhbnRzLCA3NzEgdG8gMTIyMyB3cm9uZyBvdXQgb2Ygcm91Z2hseSA2MDAwIHRvIDcwMDAgcGFp
cnMgcGVyCjMwLXNlY29uZCBydW4sIHJlc2l6ZSBjb3VudHMgKGNoZWNrZWQgaW5kZXBlbmRlbnRs
eSB3aXRoIGEga3Byb2JlIG9uCmNvbm5fcmVzaXplX3dvcmtfaGFuZGxlcikgcmFuZ2luZyBmcm9t
IDIxIHRvIDE2OSBkZXBlbmRpbmcgb24gdGhlCnZhcmlhbnQuCgpXaXRoIHYyIGFuZCB0aGlzIHBh
dGNoIGFwcGxpZWQ6IHplcm8gbWlzcm91dGVkIFNZTi1BQ0tzIGluIGFsbCB0aHJlZQp2YXJpYW50
cywgd2l0aCByZXNpemUgY291bnRzIGluIHRoZSBzYW1lIHJhbmdlIGFzIHRoZSB1bnBhdGNoZWQg
cnVucwooMjEgdG8gMTY5KSwgc28gdGhlIGZpeCBpcyBub3QganVzdCBoYXBwZW5pbmcgdG8gYXZv
aWQgcmVzaXplcy4KClRvIG1ha2Ugc3VyZSB0aGUgTkFULWNvbGxpc2lvbiBwYXRjaCBpdHNlbGYg
d2FzIGRvaW5nIHRoZSB3b3JrLCBhbmQKbm90IGp1c3QgaXRzIHYyIHByZXJlcXVpc2l0ZSwgSSBy
ZXZlcnRlZCB0aGlzIHBhdGNoIGFsb25lLCByZWJ1aWx0CndpdGggdjIgc3RpbGwgYXBwbGllZCwg
YW5kIHJlcmFuIHRoZSBzYW1lIHRocmVlIHZhcmlhbnRzOiB0aGUKbWlzcm91dGluZyBjYW1lIGJh
Y2sgaW4gYWxsIHRocmVlICg5MjMsIDM1OSBhbmQgMTAxNiB3cm9uZwpyZXNwZWN0aXZlbHkpLCBj
b25maXJtaW5nIHRoaXMgcGF0Y2ggaXMgd2hhdCBpcyBuZWVkZWQsIG5vdCBvbmx5IHYyLgoKSXQg
YnVpbGRzIHdpdGggVz0xIGFuZCBubyB3YXJuaW5ncywgYW5kIGNoZWNrcGF0Y2gucGwgLS1zdHJp
Y3QgcmVwb3J0cwpubyBlcnJvcnMgb3Igd2FybmluZ3MuCgpUaGUgdGVzdCBzZXR1cCBhbmQgYW5h
bHlzaXMgd2VyZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5n
IGFzc2lzdGFudC4gSSByZWFkIHRoZSBwYXRjaCwgYnVpbHQgaXQsIGFuZCByYW4gZXZlcnkgdGVz
dApteXNlbGYuCgpUZXN0ZWQtYnk6IERhdmlkIEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+
Ci0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgRU5EIChjb3B5IHRvIGhlcmUpIC0tLS0tLS0tLS0tLS0t
LS0tCg==
--000000000000e3220406630eeb12--
