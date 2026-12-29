Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575057;
	b=JtUqysR49OMFmEe9KfjPql1jsPWzQHMu2u7Fr+gbGsybwf2eKchUA0GeCtPVCfezj1hA
	 eMD2rIwdgXkRbe49HuMfRFsiKoEfU627wkr6QsWonQDhDe4caN+/QzUYNtZ5P/6xdvuea
	 QpPNBhiA1aozDF7y4uhjQoE7wkGl8en5ks+dnI5Z4xNujflWHJnozVmQHHRfCZCthyOAg
	 97xR33hRpYON5lg0HYhR8IViOG5VGuyVT0f/1q0itmcuF9gcVxvgopeg/ufPC0E9M6YrW
	 rAHYBVsLEI+N/61I9VeHvfpUmRX15JrOK4g87qFC5ObJSi3TE2fy3DZpDei5Omffj4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
	b=BMTtYsCiIMnQXG6oeoFSG2jN4AAjA3lGkjnyZ/3u7lF+OTw5ltmfvNBoOQ0jZIkpXNqH
	 6yKzHgI/4nk53Qb4ro+8qle/VCcddGhDR2i8h5oKgzyMVcnVp0wykhlXehBMvDk7dU4g0
	 52QP9dEO9DiEGwN/CW1l4yQHq7sgYTQz+sv4NS61A3aV9PZJ0oAETWJJGaHaXTOaPjB54
	 hf/TlIzqUvnseR5kaNHFswykWCMqteXnKPUySYcKZwA1qKo18YffW0IVVmdUY0AeQsGWg
	 zJjDMj9kWkTRYJOvnt1T+w38E2xX9W1yw3nzLBNwE9vVKW9BY+PUCyOARiRFyqjTw3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kyH8hgMR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372EB606A335
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 20:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372EB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kyH8hgMR
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso46150941fa.0
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 12:10:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798575055; cv=none;
        d=google.com; s=arc-20260327;
        b=TFH+ZM9VtPvEN1Yorz/tLxBaSsalBCXQnpR3wsdRYLSgCXYeOs22saRZgMzUT/dOe3
         wvxNYzAdmjefDhfHv+aBBpFQI1KFoOteQYZxoPfWoryfP6vlVBTbbTEDKoJDlagmobEx
         4JQG/yMbCoKIdpPSTTRfOlB7Sb+x/B8U7lUguhJrY2lMrqEnDu3u9pfg87r0ZvEeyLrj
         fpeAqZBxa2b8rB8V2J3cC1FUKa+oqZXheAH7MQwDb0kN4CtkU2bnPZWJ9KZbbJxBuwJG
         nHVxomQqAE8ufnkSLniMSmOC+VksJZzhLgqxyOOom1+IPf/JPPP7UZjeLeAOykS/RK/u
         SMfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        fh=/+TW+BrbdmZ/xZzQBT89n2uj9FZ8kACe2+4jpJ+Hwkw=;
        b=kaiHwgx4QSPNFox22ojnqbj3duIQA8kdzs0AsBgWdGUoJ2NdZmLIKJEZunAZckDGeA
         gbnCUzQwWB1Ii1EK8Z8FIbpW1ZXKOrngvkJAu1tqqo5fY6/xsh83FeQdnJDxnyGxRa8s
         DpR+z+rFjHLE0ca6fA7wyK4KIh+bIaHIxp8UeDJsY/7J7EIdp+62SZadwYxATz04xiv6
         nlQvrxHwXBTIg577mGJ8yB74GFtkPpcUKmqxfVb4uUQGFV7a7WPl5VJx6Whu++76GMFZ
         6JPwVb1ZrsqPEpcvYZkZSEGKxrIBH11dLlCqRBextLzRsQSioJMw3CcByqsMF/DXirhO
         M3LA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798575055; x=1799179855; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=kyH8hgMR5Bsd7QquhL1gkiwrPJgbJWD3igdvxueWgFRLFVtQRY46iPatj3esuxFsaq
         PcFfo3Lrt/g6TZE4g1u11R4BVZHjg6ZvoicrJqf0IOiFnWB4OYB4lBdFfA1Qv/k6vKp+
         TS3BjjuHeG+SHAX0tc9rdA0n7ifF4F7Nt2bv4FRJlKEZs5xL8Ae7VN5fbX3rAVpcCd/c
         L7WcThfTY3kjBtSeLKxozhCdx2HgFoCMZEVLyzURuHTP48irjcQ6JbR5wFJyKX22wVXq
         +GDOI0nJRO53ZmdGJwRN2sJ78MSFL9napynPRXUR0L6awxYPY7O6RINRFGs/2NDMjxFQ
         V+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575055; x=1799179855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiCB3YssiPKGBPVJWhrTUze/FTQqW/OjyUrutynD3Pc=;
        b=xnWyAdjEMT528BulRsmwOfblSgZM0e+aqgcadB+bbUIZrrmiAgB8qQQ25Bcl+SQEdi
         N0JoZq7PdMPKZUSg31fxiQF6TF4Ea0HFQ2Kj0plQeKnP3tTP8pEcuM01gdXZBCUnWydJ
         rvGD3oI/N9BsOu8ofeMlDmtsTJQ2LiUyCkq7B0r8LGEV8qEVDeWEsl02y80SERcnvKT2
         VL0e9altI9kKS7OtIXD0V9yStXGB1rxNEZKmzt/WjxRB20cxeDHVDGZa6FGP2LNagjYN
         V9ZDu7VPg1QG2QFF2t5H1mKO9kR+r4ZwLdeoDx3/KNQTyjKTfyoSRZYUjZ5Klc1xXnkn
         haVg==
X-Forwarded-Encrypted: i=1; AL+hErHXLtf6V1vZPUxjtZ5+yajF0hro/YlkKKXVR963j3JTUs9tX2wB1VxMc8ZKgmwCF63jCSyeQ5jYyQ4XjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5ctAerB40oOElIcQLVDnQdCAQ9wzwa2IzUcVpL0RwPzoYgkC8
	+ZH05Ix3oEqnVYC9HLdI31IFnMBTCZ1pazUpdhEgUGlJ66DWj/IIJ+veRuVhYZ0mPK5fvSIR0DK
	NC6M/x+ua3SsO4Lpg70xWuCkBNWXV36WeUiUbHhw=
X-Gm-Gg: AZFdTZe33kHn402TLrpQbugBOZjzqeyztcSA0RgnCNkLoDKgHgVBsrK6PfRcyLbc9kd
	TKtxzbFroIqukfjkJYZwxPbHIfnwf2R79X4d2Qpt69QpQlWsT2x0ro4YKvB8XVTkT90NFPPEzO3
	suD7vhFjOPvygzqvf3KOnztKzaXWLKfG5zwGOgffKsZyzqj8PkO8CHQQSo6YAZFpfDcfyrMGYF9
	RuL+4096zSx2KuhHLaEdkP+oRNdkmYQkbAnNSrb3toZox+jJtOmQeOQ23VH716vBY6xerxxst11
	ToQAIwEvzjV8095D3ozWSKcfnlQsPNAeB7RXUMhot2FgehmD/agspw5GNwoxbatDHbD3eNP3LU7
	Tfvy8254LNTbVpzwM8vdJl9MrLfOsPH4MupB4bc6S2N6ZKIW/0HEmGOwdNwobonV/x2Zi3ZGfiz
	NaYi3kigAj8V2dxeQTzNdkaNuDQe9GGO6wzA==
X-Received: by 2002:a05:651c:e101:10b0:3b6:491e:8b4b with SMTP id
 38308e7fff4ca-3c2550f35c8mr30777741fa.26.1798575054951; Tue, 29 Dec 2026
 12:10:54 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228175443.1531068-1-rkolchmeyer@google.com> <azOARAprF9M7BUnp@tiehlicka>
In-Reply-To: <azOARAprF9M7BUnp@tiehlicka>
From: Robert Kolchmeyer <rkolchmeyer@google.com>
Date: Tue, 29 Dec 2026 15:10:42 -0500
X-Gm-Features: Aa3M54o0EWC-IWaXhho5LetYQYxeQALLVS6o1hGpi_tuKl5jvPjDokb8WEV0KGA
Message-ID: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:41=E2=80=AFAM Michal Hocko <mhocko@suse.com> wrot=
e:
>
> On Mon 28-12-26 09:54:40, Robert Kolchmeyer wrote:
> > Hi all,
> >
> > We hit a regression after upgrading high-CPU 64K page systems from 6.12=
 to
> > 6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
> > multi-memcg percpu charge cache").
> >
> > Environment & workload
> > ----------------------
> > - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> > - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> >
> > Before / after observations (6.12 vs. 6.18)
> > -------------------------------------------
> > 1. Higher memory.current without a matching change in memory.stat:
> >    On identical hardware and workloads, system containers reported a me=
an
> >    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> >    memory.stat remained unchanged.
> >
> > 2. OOM kills on small-limit containers:
> >    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> >      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> >    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> >      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> >      was ~29 MiB.
> >
> > Reproducer
> > ----------
> > On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> > memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> > lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> > memory.stat stays near actual usage.
> >
> > Workaround
> > ----------
> > Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.1=
6
> > behavior) eliminated the production OOM kills and brought memory.curren=
t
> > reporting back in line with 6.12. We're currently carrying this change =
in our
> > kernels to avoid this regression.
>
> This is an interesting side effect of the change. Pcp charges live
> longer because multiple cgroups can cache at the same time which is
> obviously good for performance but more caching also means more
> consumption. As Roman said in his reply we do call async drain_all_stock
> when we see a memcg over the limit. I believe the right thing to do here
> is to wait for those flushes to finish before we are getting too close
> to OOM.
>
> Something like the following should help. We need to think deeper when
> exactly to wait for those syncs. I have chosen to do that before retry
> logic. But we can certainly conclude making it sooner. Or maybe even do
> that synchronously for the try_charge path. Waiting for all cpus might
> take quite some time so I would prefer to do this in a real slow path.
> ---
>
> From 1dcdd000ae8867c59ce90f80117f3baccf9caca7 Mon Sep 17 00:00:00 2001
> From: Michal Hocko <mhocko@suse.com>
> Date: Tue, 29 Dec 2026 10:16:53 +0100
> Subject: [PATCH] memcg: wait for stock draining before retrying the recla=
im
>  loop
>
> Robert has noticed that their workload with many small memcgs (~50MB
> limit) on a large CPU machines and 64kB pages has regressed after
> f735eebe55f8 ("memcg: multi-memcg percpu charge cache") and resulted in
> way more memcg OOMs.
> : Environment & workload
> : ----------------------
> : - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
> : - Standard Kubernetes containers under cgroup v2 with small memory limi=
ts
> :
> : Before / after observations (6.12 vs. 6.18)
> : -------------------------------------------
> : 1. Higher memory.current without a matching change in memory.stat:
> :    On identical hardware and workloads, system containers reported a me=
an
> :    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
> :    memory.stat remained unchanged.
> :
> : 2. OOM kills on small-limit containers:
> :    - In production, a container with memory.max=3D50M was OOM-killed on=
 ~96% of
> :      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
> :    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, =
a
> :      container with memory.max=3D50M was OOM-killed while actual memory=
 usage
> :      was ~29 MiB.
> :
> : Reproducer
> : ----------
> : On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 wit=
h
> : memory.max=3D50M using ~25-30 MiB of memory while scheduled across CPUs=
 on a
> : lightly loaded system. memory.current climbs to 50 MiB and triggers OOM=
 while
> : memory.stat stays near actual usage.
>
> Setting NR_MEMCG_STOCK back to 1 eliminates the problem. The underlying
> reason is that we cache more as more independent memcgs are allowed to
> cache at the same time. Even though we drain pcp charges, this is an
> async operation and it might take some time and the oom might hit much
> faster. Together with the page size and the cpu count this is clearly
> visible with the above setup.
>
> Fix this by waiting for draining if the reclaim path hasn't made a
> sufficient progress.
>
> Fixes: f735eebe55f8 ("memcg: multi-memcg percpu charge cache")
> Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/memcontrol.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 7e6406805f3b..2ae0c2508d5e 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -2454,6 +2454,24 @@ void drain_all_stock(struct mem_cgroup *root_memcg=
)
>         mutex_unlock(&percpu_charge_mutex);
>  }
>
> +static bool wait_for_stock_drain(struct mem_cgroup *root_memcg)
> +{
> +       bool ret =3D false;
> +       int cpu;
> +
> +       for_each_online_cpu(cpu) {
> +               struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock=
, cpu);
> +               struct obj_stock_pcp *obj_st =3D &per_cpu(obj_stock, cpu)=
;
> +
> +               if (is_memcg_drain_needed(memcg_st, root_memcg) && flush_=
work(&memcg_st->work))
> +                       ret =3D true;
> +               if (obj_stock_flush_required(obj_st, root_memcg) && flush=
_work(&obj_st->work))
> +                       ret =3D true;
> +       }
> +
> +       return ret;
> +}
> +
>  static int memcg_hotplug_cpu_dead(unsigned int cpu)
>  {
>         struct memcg_stock_pcp *memcg_st =3D &per_cpu(memcg_stock, cpu);
> @@ -2926,6 +2944,14 @@ static int try_charge_memcg(struct mem_cgroup *mem=
cg, gfp_t gfp_mask,
>         if (nr_reclaimed && nr_pages <=3D (1 << PAGE_ALLOC_COSTLY_ORDER))
>                 goto retry;
>
> +       /*
> +        * pcp stock draining is async. We are failing to make a sufficie=
nt
> +        * progress through memory reclaim so wait for those workers to
> +        * flush their cached charges and retry.
> +        */
> +       if (wait_for_stock_drain(mem_over_limit))
> +               goto retry;
> +
>         if (nr_retries--)
>                 goto retry;
>
> --
> 2.98.0
>
> --
> Michal Hocko
> SUSE Labs

Thank you for looking into it! This patch helps a lot (reduced
OOM-kills by ~80% in my local testing), but the significant disparity
between memory.current and memory.stat remains (this can have impact
on Kubernetes pod eviction).

Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
resolved the OOM-kills in my local testing and also pretty much
resolved the disparity between memory.current and memory.stat.

Thanks,
-Robert
