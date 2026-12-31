Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706494;
	b=wuxiFrw+Hpo7c7UJ+gxfQs1bOTQXarowyUUvWpgSr4+n05edSWV8sqtNVlj692kmaI9S
	 7jLV1dpsFlFogPGlKhNQ8zDz8SSCiNkCALN8VKV3TDifHAJq4vKX7NZvWN3x0I8eHbzk7
	 khoyVqK8q582ZMuS6TOpoHYsOprxs6Viwnp4p8ssBN3vaHIJX21DyBvAw5kJIe33o7nMy
	 Alwv8mQPDN6dc/UAcSP4w3LHL1Pt5kr4zJybnEiBnLe5i2TOtFoS3OC9SkV9vYT1l5edQ
	 cMkpugKddx7OWj+zx8aQWdkG/GiM82tVkdT8ExPm3dbkeTRU+2qCU3jykXlEZSg/n6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
	b=L6W0kq5+LS1eNsKkRkUSLu4TiDtzmHm+yJbxZX+RdXvNuCuxzvlu4k+P4hdoaPLI/hi3
	 qOcgw95OopJCETgbyivhuc6fEZRtLY8VFT2AsCqLp/BeGWaqFNeKXdofonYMJYXuP2SvT
	 WRhr0Fbv8cxxwLpXd8MS/TnXmXbAttoC//gBrxJqMiPtKeE065IgOQOk5GmGWZR96ZvM1
	 4kW+cLzfCtJ4i08me6Z0yBE53Wd72ba98l6dAb34Uv9yEnW5QNmhIX4Q8WFIpAwdFyWEp
	 1ePPsiGAtlKHwqoJcLRoECaqmJ2KIrDDzYySW4yXn421dxLcbtuyEzyp+KSyGr91xug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BkHucYLd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B24606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 08:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BkHucYLd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f16819c856so2802790f8f.1
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 00:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706492; x=1799311292; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=BkHucYLd73YR5KzyDn1dlBcYMUgcdKASYJx2GbVa4otf6FHeEypGN3/SGrBv138P1A
         x4tsSZ5caxUsh1h/ZNZwM5+Yx6znpIxkIwi40VwXgxnkgpqX1Ve5Q5SxGWVebUpRaSfS
         A4klUJTrlwtOWmnQZyyxsaIcm+Rhy918Kq1u2gZY/fNpEk/++8OvZOzz+N+rhjWRUhT2
         8np6k96Hdloj3kuQS/HTfA/aWcTE2m2ZPpjvaueWlZ58Q6eB1mDEuden7xpDllrXriV2
         v6H3VDnE4DVmSyYtOJN0H2JKGSeuh9CSQBzElGAjryWkcje7l6Pvm/w/ymil9TPj9b+F
         M0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706492; x=1799311292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mEVRXBfqMl0+UTmIfP/RPwrSu+kfCaSVoJtdX/bZeI=;
        b=VKWsZQtDT865ykBQzI96lTM8DqUd1PdVUnRQlv5Q6NNKtd1fSJHPovuJ2ylpChturF
         ZM1AFFp8/7ssG0XtHSBAQbMYwymV51eRQhvEc5rJaULa4cQx8pBzNeJWOi1pDaJmM3P4
         KWaFebj+f2WEZltvybXlbGY7kO3Bf65kyWhFq82+4fs83sbDZ0a8SwOR5nhyyI3nO0al
         cGIisObHgl9Mo73o2Cq9Ws0IRQDg3qsVGm6g9FfEa71vCZhGuw+so/8dij21OkOpuLj2
         iWFBc6ozgEYxa/sijGfJPYq/a1yf6s9/pS1ggZR4A5AC6ofhaf/1IyIH7XGjHydBxdY2
         7N0w==
X-Forwarded-Encrypted: i=1; AL+hErFZr9kYmCdt9JVlM8DYACUUb/0aLig3rAExlj8oKh/ZnpBCmDvd6FTQjWE3PNZJulZ6zXdK7wloqbW5ag==@lists.linux.dev
X-Gm-Message-State: AB4q+uELvOrvJFIECV+OosTvyme7yX8i+8MPVBDVBjO58oqZvOrr2xC9
	RLCt5sJyeiZvh5SZpRJsBk9VxMvlnk4lp5JnpO/9nqFdw+Y6MghklHwBgs7mHD4jTLg=
X-Gm-Gg: AZFdTZePeLJ3No2EhCicKcStmxTxOm+V8HVx4sxY9/FvY4qkb2KYSxEZb2WlOLa153k
	yDGUgVWH7n+qgSJ9YSbwBHVbuacFgjTxHszQ15PUgLDjYS6NAJ5X8KDVE2kloSqKTVwbPOEP2h5
	5vTqN0BORfjnLyuwGXbIpSSm5+0UmYX+dinUkYS0buMpCXCPoNxmEuypM2TuMxJhjpU9GZy7ozs
	WQygOuNPy4sFT6TQIf661serWHmWulX1JONSfU3jTdObJZf8Ck9rlTLKEtrgEy3xFhdpFqqdPex
	xtS8k7V173dmDqRqY0SPGFmlb3MuKX0bFWY1in9Ik3z3DsnJvu30sbX7PCRRpYwPCTlHLEpPLLw
	1bvIInYjPJOpVTsqfq4Fj3i3qctyDEPyfrJsIG9oYX/bwdPQAnTpODw0SeWNE9RfFmetrbAwzZX
	9OVUuf3t/ibSjIiZ7ycUT2lXT29AixERp7mr+ZETKoBh76+lU096RPxg2UrA3ylT8TFHm05KM2r
	88voj9KsVdiZxvu3rM4/aX7eZ7hEqUZfejmJOlnvK/HdpEeXt4vqoCXuk/tXD+yS2QdcavWW3cG
	/lIpfhOjarUyNYxGusfjmfh1O0QjapjS4+b/FoGeCdTOuXifKZa3bhxgSnSYLw==
X-Received: by 2002:a05:6000:4509:b0:4f1:6fe3:203f with SMTP id ffacd0b85a97d-4f16fe32149mr10687225f8f.3.1798706492323;
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm68849468f8f.42.2026.12.31.00.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:32 -0800 (PST)
Date: Thu, 31 Dec 2026 09:41:31 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: [PATCH 4/4] memcg: wait for stock draining before retrying the
 reclaim loop kernels after f735eebe55f8
Message-ID: <azYVO9bBB32BOeqn@tiehlicka>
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

After Robert's confirmation that the batch size change alone fixes the
issue for him I have updated the changelog also for the originally
proposed patch to wait for draining. While we are still discussing
details and will wait for Andrew's patches he is working on, let me just
repost this one as 4th one in the series. I will defer to other memcg
maintainers to decide which patches we will get merged in the end.
--- 
From d3dd6f2037bd1f72cb6870a1ffad1d6b88537f38 Mon Sep 17 00:00:00 2001
From: Michal Hocko <mhocko@suse.com>
Date: Tue, 29 Dec 2026 10:16:53 +0100
Subject: [PATCH] memcg: wait for stock draining before retrying the reclaim
 loop

Robert has noticed that their workload with many small memcgs (~50MB
limit) on a large CPU machines and 64kB pages has regressed after
f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
way more memcg OOMs.

While setting NR_MEMCG_STOCK back to 1 eliminates the problem the async
nature of the underlying draining makes the whole operation very time
sensitive. Especially with smaller memcgs reclaim rounds turnaround migt
be quick enough to be faster than the draining work to finish.

Fix this by waiting for draining if the reclaim path hasn't made a
sufficient progress. Waiting for workers on (potentially) many CPUs
might take quite some time to do this only after the reclaim has already
been active and we checked the success. In most typical case draining
would be done by this time already and there will be nothing to wait
for.

Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 51f6aed05df0..56bfb621034a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2457,6 +2457,24 @@ bool drain_all_stock(struct mem_cgroup *root_memcg)
 	return true;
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
@@ -2928,6 +2946,14 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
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
