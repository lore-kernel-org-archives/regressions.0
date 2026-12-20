Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775819;
	b=z3RX7LJMDV7wdttE3bmJ5bNwMVJckAXMkjc5ywxknB3hveqYo+ljoJk5y/J1AsxauJy8
	 ESm0+hNwrhZ6VjXgGnP3bb8gfl1fujTbN1iGyxLlVDk05FxpN90FwXmtee5mq1rl5+p3x
	 kd6o6lyd+IWrVXJR3Sd1eVfPN4QvwVSFzrn0OEKyqcyX2fUY3VvwcWwRQWIKWLGov2vB7
	 bO4VFH8mICSLzkz+h6+02MZtVmc0EsPZNUtUtk7mjSz+4wKqWtI09iYbOqBoS4Vz/33iD
	 bb/5qbw0JV0so6f/wplqkrFodY2BxB7IIZkRCYYWfznpikH+aFMRLytD2+9+VBKTfZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
	b=qNSIB9r/oCsvoOS3O3x7uTVxskk6beX4ao2VV28mRDd8/c8STD2OoyscPutH3AzJEANt
	 ftRi2uRp3Zb4iyW1Jbf+OjTJYacCIhjQJzwc/bcrNvmhq65KSQkFBjZVBeT+WYEDNH8zR
	 fAYKDrihsbDmPqOXyg3Mo8V6Srj5IzDWdgYjHX5hTReSXEpsra5OL4oeBNQ5KEReP1mwb
	 WmTI4y/nGXYhIRSCmQj3MHxxcEQhdi/lMND+bgUpx7nV8gbnqhPqd+D2p+J1t6ONgDC/5
	 5LH/6WkXagjJeLGjRtNzA+F50nz3QVMTKsdHEJtFtRJdnj+WMuM/31PuqZSkFKhkyuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOVuD4Ut;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7346606A32F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 14:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7346606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOVuD4Ut
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4f4095a7aso32383917b3.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 06:10:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775818; cv=none;
        d=google.com; s=arc-20260327;
        b=avC3mMvJViBv8Qk3NGPtSOyQe05GXBVS2pgkiL6HlNzhUL4LIN2LERGx2VWsjPws+D
         Nz4I962g5a7MxaxrlsFuBdDdkyzlipGqlpzjYamgJizEW50TDEkl4x/diIaYOqYs58bi
         HatW74sJEd0CCbq0PpeiPAQ1saszZIzNlXCWZ/RvLKqiCGE0+wyNdvn4IZsL2DNfCzG2
         ETbwUGReEXSgXQqHcjz1Ru65FdAbgqVUW6G0xw67nDKx+Pan0UpQL1ISbjLF8DZQLvs9
         YdVoMjZrgaTBri2pGNZOzTY3ozqr0BZA0sxnzpUROZDyRdFk793ypHx/Ke99k6hmit+1
         va6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        fh=5UE+ymsoLi1jEaxI0ExFtH7p7t1fNRQK13znCNcoYPg=;
        b=Q1TxBww+Pjuf5+7YOrvMnEhaT0cWhigKXuw1uVnNlSFHnzrTyApUzS3aQIpqcUgH+d
         7t1HJVKyIzP9OCG8G2JgC/Sy/plRwSEsi04D7uZjvKFKxJRV7tpQlHQnUlgiNryYktHX
         F2f44p+2MMarZBWZqctIKshgwHUAOcyUin8biMP/GSCwoOeRzeqoW+tYP20eKiTmJGBg
         +jzhUDwtmKyhR7z07tEM2ksPCu0EcrUunvZ/EkdefHPin6SRwB2MDRfBKd8BPyWGu68q
         b/HWgtH9pQF5LTh+5JdqziZJLRivnwZGH6mu0rjXYpwRkRx56vIAsZd79suTTa4qaKVE
         DTMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775818; x=1798380618; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        b=eOVuD4UtGzoaV9mSEfd42jtlWmyC13rBv+QH9CxsSKQLXU1KtevnRfxfOmTvUAQ8On
         ip999fhE54kkJeZWrYbsj0biO3DwZ5aPwG7rOp/jrvgb4COYzbGhMVCHyiDkUYzxmbj3
         Sz5XVnsqhFSe32ThRiFfXbqp/F3EFFeTTumyhqrVvzAdHnRPGaGRtph3Bw0YbjWKmr3Q
         +1Wg/96vofRei9CJX/go99nyXCZKCn6FxupJ448WFcbixju35cC6gcmSmrhvMk3R+8qL
         zDJbBtTY7iwut5iXILBziC+E3tHf0ysSGx+PAUTkMqeC0JMNPA6pgTrjXPx/rjB9CqtO
         +FnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775818; x=1798380618;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        b=ZEmYf/7LKJMxhF/o+Ccl8inbdjRYfoC5WPgjiB3lHoHJfmE7R1GZ648jR/0NvsXc7d
         GxpQ0cfJlpcFH9LSy721/TpIVhE9CjeHzNBjjexbqJvU6OgbpiLDrb1+J/41BTDBAPa9
         F+iwlbLGSKKfdN8/b6BPP/ThpzCfnKluOBsz21gopKr7d+hwPoV4tj1WdMZfAHMwbU+L
         LJXoVEmSyPl8TCpPD8ATqEhGIggkUJ9N4lZCei0ucxeiCR7ZvG8Ld6AOKAhABh8Ud4La
         79PEg4i2aoSRvUALCzoF2zuQMj+Ff5EFFMzddEBLpuv2X4hQt65SA/Jz+6o1nYotk2cZ
         w7Ew==
X-Gm-Message-State: AB4q+uEVDcAr2svA7fPEnsHvUddoLWw1E6zKEYbKCBadZr5CNuJ3uY5O
	uyr0RdU2+b3EEV+h8vrjYXrqRY6SNFCIIwa5x99UjiS+2eLh+A4fLzd93DbEjv3WhMzoCOeCmEK
	Awcm3dRVBVF6Q83WxGWvTE3kbXqCERiEfGaZktQU=
X-Gm-Gg: AZFdTZetjzNMtOlLwQLgMYYc9XQWpOjK4veYLb9FSBJALsSAi7mifJS1K8eM2eEReCI
	kXY/RVTyHdspqpyE16kk3O6nJ4WCEgyjn9o8c8Nu9lyiVC2psuy5lKGENScKa8XNRls8rdYaJkc
	4bnImQCGUqLcaxAJVumXKvFWdhBGCFWXoS6A6bZbSxfsKljqAcFP3BSy+G6PsDy8X0B2nlXb1V9
	K9a7CMz15faoou8FkPiIYY1PmJPPq38Lo5L/T+1o6GiUCH2iGGdnvdcX60W5PB3NKn8NkP7pGph
	r7/FlP/sNVBI5h5WoOZdOW8vNTNTJIPgX0bg4m3Yf/vUJsbgpDhbEiJdX3N/16NbO8g5R8+0909
	Iu9/Pb8Tup0cnveG+HfFdY3OYGvpJK9tHrHUq1LtD9AllSOFy3PUqsSKsEN+zBpPbFM8mT1yD2u
	SD1+Ml1kxEnX0GcO29JwACB24gpVdxkTKDBVw=
X-Received: by 2002:a05:690e:12cf:b0:681:f133:2651 with SMTP id
 956f58d0204a3-681f1333f5amr285198d50.24.1797775817704; Sun, 20 Dec 2026
 06:10:17 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 08:10:16 -0600
In-Reply-To: <1795844918.22303.56574936672463@163.com>
References: <1795844918.22303.56574936672463@163.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 08:10:16 -0600
X-Gm-Features: Aa3M54rMnBs9adRGGT_GKDSExtyo5jyZCwqqtkNooJUAYmRVhJQlI6nDseaO2pU
Message-ID: <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
Subject: Re: [PATCH] sched/rt: push a queued task when its priority is boosted
To: regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-rt-users@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000004b2d0663114ddf"

--000000000000004b2d0663114ddf
Content-Type: text/plain; charset="UTF-8"

Hi Chaosheng,

I built and tested the version from your November 28 reply, the one
that re-adds the pushable_tasks entry before queuing the push:

	if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
		dequeue_pushable_task(rq, p);
		enqueue_pushable_task(rq, p);
		if (p->prio >= rq->donor->prio)
			rt_queue_push_tasks(rq);
	}

This applies cleanly on top of v7.4-rc7. I built it with
CONFIG_FTRACE, CONFIG_FUNCTION_TRACER and CONFIG_DYNAMIC_FTRACE
enabled and added two temporary trace_printk probes for testing
purposes only, not part of the patch: one at the top of the new
branch in prio_changed_rt(), and one right after
pick_next_pushable_task() in push_rt_task().

The reproducer is three SCHED_RR threads on a 2-CPU guest: a priority
50 task that busy-loops forever pinned to CPU0, a priority 1 task
that holds a PTHREAD_PRIO_INHERIT mutex, and a main thread at
priority 10 on CPU1 that blocks on that mutex to trigger the PI
boost. The low-priority holder starts pinned to CPU0 only and gets
its affinity widened to CPU0+CPU1 immediately before the main thread
blocks, so the boost lands while it is queued but not running, with
nr_cpus_allowed > 1.

Across 5 trials, the branch fired on 4 of them (the 5th trial's boost
happened to make the holder outrank the donor outright, taking the
resched_curr() branch instead, which is expected and correct). All 4
times the branch fired, the trace looked like this:

    prio_changed_rt: branch hit comm=pi_push_test newprio=89
donorprio=49 will_push=1
    push_rt_task: pick_next_pushable_task picked comm=pi_push_test prio=89

That is the fix working as intended: pick_next_pushable_task()
immediately picks up the boosted task at its new priority (89, not
the stale value it had when first enqueued), confirming the
re-add-before-push ordering actually closes the gap Sebastian found.
Without your November 28 change, I separately confirmed the older
version's branch does execute and has_pushable_tasks(rq) does return
true, but that alone does not prove the push targets the right task.

The kernel booted and ran all 5 trials cleanly each time, no crash,
no warning, no lockup, across repeated runs on both an unpatched and
a patched v7.4-rc7 build.

I have not been able to test the original pro-audio workload itself
or RT_PUSH_IPI interaction, since I only have a 2-vCPU TCG guest here
with no real audio hardware or hardware timers to reproduce the
multi-second stalls directly. This confirms the mechanism in
isolation, not the original bug's full workload.

Tested-by: David Fisk <lord.xidious@gmail.com>

Thanks,
David

--000000000000004b2d0663114ddf
Content-Type: text/plain; charset="US-ASCII"; name="0007-reply-sched-rt-tested-by.txt"
Content-Disposition: attachment; 
	filename="0007-reply-sched-rt-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 1b46d49704c27ee1_0.1

U0VORCBUTzogQ2hhb3NoZW5nIFF1IDxxdWNoYW9zaGVuZzAwMDQwNkAxNjMuY29tPiwgQ2hhb3No
ZW5nIFF1IDxjaGFvc2hlbmcucXUubGludXhAZ21haWwuY29tPgpDQzogU2ViYXN0aWFuIEFuZHJ6
ZWogU2lld2lvciA8YmlnZWFzeUBsaW51dHJvbml4LmRlPiwgU3RldmVuIFJvc3RlZHQgPHJvc3Rl
ZHRAZ29vZG1pcy5vcmc+LCBNYXJ0aW4gS2luZyA8bWFydGluM2t4QGdtYWlsLmNvbT4sIFBldGVy
IFppamxzdHJhIDxwZXRlcnpAaW5mcmFkZWFkLm9yZz4sIEp1cmkgTGVsbGkgPGp1cmkubGVsbGlA
cmVkaGF0LmNvbT4sIFRob3JzdGVuIExlZW1odWlzIDxyZWdyZXNzaW9uc0BsZWVtaHVpcy5pbmZv
PiwgcmVncmVzc2lvbnNAbGlzdHMubGludXguZGV2LCBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwu
b3JnLCBsaW51eC1ydC11c2Vyc0B2Z2VyLmtlcm5lbC5vcmcKSU4tUkVQTFktVE86IDwxNzk1ODQ0
OTE4LjIyMzAzLjU2NTc0OTM2NjcyNDYzQDE2My5jb20+ClNVQkpFQ1QgTElORTogUmU6IFtQQVRD
SF0gc2NoZWQvcnQ6IHB1c2ggYSBxdWV1ZWQgdGFzayB3aGVuIGl0cyBwcmlvcml0eSBpcyBib29z
dGVkCgpCT0RZIFNUQVJUCkhpIENoYW9zaGVuZywKCkkgYnVpbHQgYW5kIHRlc3RlZCB0aGUgdmVy
c2lvbiBmcm9tIHlvdXIgTm92ZW1iZXIgMjggcmVwbHksIHRoZSBvbmUKdGhhdCByZS1hZGRzIHRo
ZSBwdXNoYWJsZV90YXNrcyBlbnRyeSBiZWZvcmUgcXVldWluZyB0aGUgcHVzaDoKCglpZiAob2xk
cHJpbyA+IHAtPnByaW8gJiYgcC0+bnJfY3B1c19hbGxvd2VkID4gMSkgewoJCWRlcXVldWVfcHVz
aGFibGVfdGFzayhycSwgcCk7CgkJZW5xdWV1ZV9wdXNoYWJsZV90YXNrKHJxLCBwKTsKCQlpZiAo
cC0+cHJpbyA+PSBycS0+ZG9ub3ItPnByaW8pCgkJCXJ0X3F1ZXVlX3B1c2hfdGFza3MocnEpOwoJ
fQoKVGhpcyBhcHBsaWVzIGNsZWFubHkgb24gdG9wIG9mIHY3LjQtcmM3LiBJIGJ1aWx0IGl0IHdp
dGgKQ09ORklHX0ZUUkFDRSwgQ09ORklHX0ZVTkNUSU9OX1RSQUNFUiBhbmQgQ09ORklHX0RZTkFN
SUNfRlRSQUNFCmVuYWJsZWQgYW5kIGFkZGVkIHR3byB0ZW1wb3JhcnkgdHJhY2VfcHJpbnRrIHBy
b2JlcyBmb3IgdGVzdGluZwpwdXJwb3NlcyBvbmx5LCBub3QgcGFydCBvZiB0aGUgcGF0Y2g6IG9u
ZSBhdCB0aGUgdG9wIG9mIHRoZSBuZXcKYnJhbmNoIGluIHByaW9fY2hhbmdlZF9ydCgpLCBhbmQg
b25lIHJpZ2h0IGFmdGVyCnBpY2tfbmV4dF9wdXNoYWJsZV90YXNrKCkgaW4gcHVzaF9ydF90YXNr
KCkuCgpUaGUgcmVwcm9kdWNlciBpcyB0aHJlZSBTQ0hFRF9SUiB0aHJlYWRzIG9uIGEgMi1DUFUg
Z3Vlc3Q6IGEgcHJpb3JpdHkKNTAgdGFzayB0aGF0IGJ1c3ktbG9vcHMgZm9yZXZlciBwaW5uZWQg
dG8gQ1BVMCwgYSBwcmlvcml0eSAxIHRhc2sKdGhhdCBob2xkcyBhIFBUSFJFQURfUFJJT19JTkhF
UklUIG11dGV4LCBhbmQgYSBtYWluIHRocmVhZCBhdApwcmlvcml0eSAxMCBvbiBDUFUxIHRoYXQg
YmxvY2tzIG9uIHRoYXQgbXV0ZXggdG8gdHJpZ2dlciB0aGUgUEkKYm9vc3QuIFRoZSBsb3ctcHJp
b3JpdHkgaG9sZGVyIHN0YXJ0cyBwaW5uZWQgdG8gQ1BVMCBvbmx5IGFuZCBnZXRzCml0cyBhZmZp
bml0eSB3aWRlbmVkIHRvIENQVTArQ1BVMSBpbW1lZGlhdGVseSBiZWZvcmUgdGhlIG1haW4gdGhy
ZWFkCmJsb2Nrcywgc28gdGhlIGJvb3N0IGxhbmRzIHdoaWxlIGl0IGlzIHF1ZXVlZCBidXQgbm90
IHJ1bm5pbmcsIHdpdGgKbnJfY3B1c19hbGxvd2VkID4gMS4KCkFjcm9zcyA1IHRyaWFscywgdGhl
IGJyYW5jaCBmaXJlZCBvbiA0IG9mIHRoZW0gKHRoZSA1dGggdHJpYWwncyBib29zdApoYXBwZW5l
ZCB0byBtYWtlIHRoZSBob2xkZXIgb3V0cmFuayB0aGUgZG9ub3Igb3V0cmlnaHQsIHRha2luZyB0
aGUKcmVzY2hlZF9jdXJyKCkgYnJhbmNoIGluc3RlYWQsIHdoaWNoIGlzIGV4cGVjdGVkIGFuZCBj
b3JyZWN0KS4gQWxsIDQKdGltZXMgdGhlIGJyYW5jaCBmaXJlZCwgdGhlIHRyYWNlIGxvb2tlZCBs
aWtlIHRoaXM6CgogICAgcHJpb19jaGFuZ2VkX3J0OiBicmFuY2ggaGl0IGNvbW09cGlfcHVzaF90
ZXN0IG5ld3ByaW89ODkgZG9ub3JwcmlvPTQ5IHdpbGxfcHVzaD0xCiAgICBwdXNoX3J0X3Rhc2s6
IHBpY2tfbmV4dF9wdXNoYWJsZV90YXNrIHBpY2tlZCBjb21tPXBpX3B1c2hfdGVzdCBwcmlvPTg5
CgpUaGF0IGlzIHRoZSBmaXggd29ya2luZyBhcyBpbnRlbmRlZDogcGlja19uZXh0X3B1c2hhYmxl
X3Rhc2soKQppbW1lZGlhdGVseSBwaWNrcyB1cCB0aGUgYm9vc3RlZCB0YXNrIGF0IGl0cyBuZXcg
cHJpb3JpdHkgKDg5LCBub3QKdGhlIHN0YWxlIHZhbHVlIGl0IGhhZCB3aGVuIGZpcnN0IGVucXVl
dWVkKSwgY29uZmlybWluZyB0aGUKcmUtYWRkLWJlZm9yZS1wdXNoIG9yZGVyaW5nIGFjdHVhbGx5
IGNsb3NlcyB0aGUgZ2FwIFNlYmFzdGlhbiBmb3VuZC4KV2l0aG91dCB5b3VyIE5vdmVtYmVyIDI4
IGNoYW5nZSwgSSBzZXBhcmF0ZWx5IGNvbmZpcm1lZCB0aGUgb2xkZXIKdmVyc2lvbidzIGJyYW5j
aCBkb2VzIGV4ZWN1dGUgYW5kIGhhc19wdXNoYWJsZV90YXNrcyhycSkgZG9lcyByZXR1cm4KdHJ1
ZSwgYnV0IHRoYXQgYWxvbmUgZG9lcyBub3QgcHJvdmUgdGhlIHB1c2ggdGFyZ2V0cyB0aGUgcmln
aHQgdGFzay4KClRoZSBrZXJuZWwgYm9vdGVkIGFuZCByYW4gYWxsIDUgdHJpYWxzIGNsZWFubHkg
ZWFjaCB0aW1lLCBubyBjcmFzaCwKbm8gd2FybmluZywgbm8gbG9ja3VwLCBhY3Jvc3MgcmVwZWF0
ZWQgcnVucyBvbiBib3RoIGFuIHVucGF0Y2hlZCBhbmQKYSBwYXRjaGVkIHY3LjQtcmM3IGJ1aWxk
LgoKSSBoYXZlIG5vdCBiZWVuIGFibGUgdG8gdGVzdCB0aGUgb3JpZ2luYWwgcHJvLWF1ZGlvIHdv
cmtsb2FkIGl0c2VsZgpvciBSVF9QVVNIX0lQSSBpbnRlcmFjdGlvbiwgc2luY2UgSSBvbmx5IGhh
dmUgYSAyLXZDUFUgVENHIGd1ZXN0IGhlcmUKd2l0aCBubyByZWFsIGF1ZGlvIGhhcmR3YXJlIG9y
IGhhcmR3YXJlIHRpbWVycyB0byByZXByb2R1Y2UgdGhlCm11bHRpLXNlY29uZCBzdGFsbHMgZGly
ZWN0bHkuIFRoaXMgY29uZmlybXMgdGhlIG1lY2hhbmlzbSBpbgppc29sYXRpb24sIG5vdCB0aGUg
b3JpZ2luYWwgYnVnJ3MgZnVsbCB3b3JrbG9hZC4KClRlc3RlZC1ieTogRGF2aWQgRmlzayA8bG9y
ZC54aWRpb3VzQGdtYWlsLmNvbT4KClRoYW5rcywKRGF2aWQKQk9EWSBFTkQK
--000000000000004b2d0663114ddf--
