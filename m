Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537288;
	b=g/Lyh3hnCNrzshIaLVm25HV78h+NRvCkpc0XWQd3sC72m/qNgcheTYI2je+A5pSFWsQd
	 8k/E5ljPiXnluup7b0BcTmidas2DmdXJqSGFbQBUryTp5UEG43yPjAnR++vpvdVoviblU
	 AFWJ6SjYeOOD5cEB//0gY3oWGb5KQ/6c8bEECj3y/QSrQzigMG+r0rqk8BILIIXn+I6Kp
	 F1XTVYcOuzNH37xDIACwvT9o1joqmIC1FJX9yTDPZ5veYn/5H4qmwgnVMMsN1kVtO7eJE
	 /xRXUd9S195hRenJ2v57QKavLN026W0eYsqXKIFyurmXMfYPABVKKYTdwK5oXg5ooLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
	b=qP8lBQhcgVDnAl8kdGCHNL3X1aC3HCE2hHpWSmeUejZjZ5OuTPir5dDCB491V82Ax4+b
	 x3wgBQzwB99ZeXil+jri68ys3QLWtB9vkh5kPt9fG8jYo9FC7JfBqo2QUg7kpcws+GE5N
	 6v9BBaIXQpxrT8doysGUu+wTM13CUapa0d4qsfA8fjVw61lrpEVhVxPk7CazRDcGp6TCa
	 o0JKDQG8BvzVKvIAvgiprGybLGqPoV+P12oqhNkDVHB6TRv9gnpXCPgW6bm0+J0pSHYbL
	 7QoJnv7GjMZFEugG/tSzERr9x/Bku9dK3Ds9GjaY7QJNlHcqE0dsA6hAnRXkm6LCiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fnCNNqSx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ACB606A330
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 09:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ACB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fnCNNqSx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1109911f8f.3
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 01:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798537286; x=1799142086; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=fnCNNqSxZDWCyOp/m6eBToX5LCqz/qDDxcGdX27Ne4TSAHK9ns0h30o/phnNvQHxH7
         f1KrvhW3VPy98DPEZun5P44gsae0NlbSw2zbtulsoKq05UhRBzhRUNDQ5PPEslAH9TA+
         FdYrBHJ7wr03zf6OrF5yFY+sBTn00EZivNCIOtSNxkhgWXTrs+fwe6D7tBDpberxfp5g
         Cud2m4lYNcflc1/wlNxWTCBbqGx/E6z8AwCeClqWAV5IFYnvoaeYxiH0gj+W9BzUcQEP
         d2UN9cWcLPD19pEmDe08EqBy0MHuWTUHFXW5ivrJLFCg9dyjJY7olwa5mVajEKkZ+FRB
         flPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537286; x=1799142086;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ub1wccMQ02FNLpzmleEayd2dmVJaToUgZvdPPVM3Ko4=;
        b=DPHH+KphV/5jlkkHeJSIObeEBqKdZG+cf5nbouzs9DZC4K1fFvX+JEeiPtJJIXYypT
         6jrE6Ov/ekvhidQeTbL26VscBxAwt881HZWNPgSk4etNnUqgVELaiHQunj6M7FjSm5wh
         +WN4ioyDphOQ/o8Ah5uA8z3a8FiXeuqqizZQ0Mm1aI5Qpqesl+5IX6yrP0HDQco33nRp
         rjOijhuZeqKFiprK3KuosJ+1JYDKGhet60VVMcQqExQXIU3fSWuO7cPwtf9M+RWkxvU1
         YnaftNHB03Uihwjs1D+c96Glsad67bktAV2vTl7H7jgDk/MWhAH3pYmm5rSdQxySmT4U
         6a1A==
X-Forwarded-Encrypted: i=1; AL+hErGXFMFMulXLvavv4Ic2b2WlUElZAq1noxok416r+L6hRnFOmulNWb8bJV1xjn7povbxwPsoj1NZHgAEig==@lists.linux.dev
X-Gm-Message-State: AB4q+uFHnwrJ77wViFm1HphMO36/iXhGPAXNBjRXgRJBIQRvyCt0g7cu
	NpEKefOvasyoP1zKwRo5cHVrOQJ6xrrrpYOP5tf4LmfLfcq581PL1sfSubij6ZkeNME=
X-Gm-Gg: AZFdTZfLcMuRWMrYZInmu5GVyK3q/ihUwBVlCaeLO2CfIknOtcGUs+TqbABQxJW0NhJ
	waGV/tssPuAEMHLqHScwuhd0pSi4YX97I1eyvQ/tlkGSROiiqzXso5ya5FbdcvqgqVrXOKrUU2u
	U6W7TZscy6wpyQRZjbXWFvnVn8j8uOnVCEnItvFKxFEIeQ7sUfd9aaOAHWIXD+TAswdgce9ytJF
	NlYjNhRz9ke36OKuSz6MDFfs0ocS1kvPq/Z/2FBCtQaMYVeJc7Os4XgSjxf5Q7or4NYZzN1O6U0
	lORmi8GIyhEtG6uWvWMe7bjwjuQHp3cdC13lpivwofx/InIbbrY0QqctFSC9QUcfV0d0NgtH1ZC
	EghP3ee0QDa5Cxq1b1YBiyclxS2xnnY/1RaX+c4f4PMiABjIeleNos18nYZ7YCFDAJm7IsQpRJZ
	DBccyD5eJb9THYyE8NdzRflVZDbV9Z4Y92BEprs7GXVvKoWdEcJLwIFT9fM/mJjOE0aHXK3RYFi
	8JlMGxx9AVc3Z2Omh0Yj+vy2qyK6WaMG6vefJfmpRmfaf6XBcxDT33I50c/4JDOvqHXUWcbAUBp
	Yn48xREVatHHPLRwEV8b7V06QWSP/juEnxKesZdTIWqoKfc9UH2uq9SR3ZstyDncfiaUSsuSyo+
	A+1NY0RA=
X-Received: by 2002:a05:6000:24ca:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4effe7bd1edmr33677635f8f.41.1798537286112;
        Tue, 29 Dec 2026 01:41:26 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm43963747f8f.15.2026.12.29.01.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:41:25 -0800 (PST)
Date: Tue, 29 Dec 2026 10:41:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azOARAprF9M7BUnp@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>

On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
> Hi all,
> 
> We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
> 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> multi-memcg percpu charge cache").
> 
> Environment & workload
> ----------------------
> - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> - Standard Kubernetes containers under cgroup v2 with small memory limits
> 
> Before / after observations (6.12 vs. 6.18)
> -------------------------------------------
> 1. Higher memory.current without a matching change in memory.stat:
>    On identical hardware and workloads, system containers reported a mean
>    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
>    memory.stat remained unchanged.
> 
> 2. OOM kills on small-limit containers:
>    - In production, a container with memory.max=50M was OOM-killed on ~96% of
>      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
>    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
>      container with memory.max=50M was OOM-killed while actual memory usage
>      was ~29 MiB.
> 
> Reproducer
> ----------
> On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
> memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
> lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
> memory.stat stays near actual usage.
> 
> Workaround
> ----------
> Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
> behavior) eliminated the production OOM kills and brought memory.current
> reporting back in line with 6.12. We're currently carrying this change in our
> kernels to avoid this regression.

This is an interesting side effect of the change. Pcp charges live
longer because multiple cgroups can cache at the same time which is
obviously good for performance but more caching also means more
consumption. As Roman said in his reply we do call async drain_all_stock
when we see a memcg over the limit. I believe the right thing to do here
is to wait for those flushes to finish before we are getting too close
to OOM.

Something like the following should help. We need to think deeper when
exactly to wait for those syncs. I have chosen to do that before retry
logic. But we can certainly conclude making it sooner. Or maybe even do
that synchronously for the try_charge path. Waiting for all cpus might
take quite some time so I would prefer to do this in a real slow path.
---

From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.
: Environment & workload
: ----------------------
: - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
: - Standard Kubernetes containers under cgroup v2 with small memory limits
:
: Before / after observations (6.12 vs. 6.18)
: -------------------------------------------
: 1. Higher memory.current without a matching change in memory.stat:
:    On identical hardware and workloads, system containers reported a mean
:    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
:    memory.stat remained unchanged.
:
: 2. OOM kills on small-limit containers:
:    - In production, a container with memory.max=50M was OOM-killed on ~96% of
:      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
:    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
:      container with memory.max=50M was OOM-killed while actual memory usage
:      was ~29 MiB.
:
: Reproducer
: ----------
: On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
: memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
: lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
: memory.stat stays near actual usage.

Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
reason is that we cache more as more independent memcgs are allowed to
cache at the same time. Even though we drain pcp charges, this is an
async operation and it might take some time and the oom might hit much
faster. Together with the page size and the cpu count this is clearly
visible with the above setup.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress.

Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..2ae0c2508d5e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	mutex_unlock(&percpu_charge_mutex);
 }
 
+static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
+{
+	bool ret = false;
+	int cpu;
+
+	for_each_online_cpu(cpu) {
+		struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
+		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
+
+		if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_work(&memcg_st->work))
+			ret = true;
+		if (obj_stock_flush_required(obj_st, root_memcg) && flush_work(&obj_st->work))
+			ret = true;
+	}
+
+	return ret;
+}
+
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
 {
 	struct memcg_stock_pcp *memcg_st = &per_cpu(memcg_stock, cpu);
@@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (nr_reclaimed && nr_pages <= (1 << PAGE_ALLOC_COSTLY_ORDER))
 		goto retry;
 
+	/*
+	 * pcp stock draining is async. We are failing to make a sufficient
+	 * progress through memory reclaim so wait for those workers to
+	 * flush their cached charges and retry.
+	 */
+	if (wait_for_stock_drain(mem_over_limit))
+		goto retry;
+
 	if (nr_retries--)
 		goto retry;
 
-- 
2.98.0

-- 
Michal Hocko
SUSE Labs
