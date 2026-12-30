Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636383;
	b=y/nOfO+5UNtRidaOT9n3cFLnsdQdOiaTYEAvlAmLnqmRaCV30MVdKk1FHmqLN36C3fst
	 GBuKQasSYI+8v1HEUdjQmGas6hOxFXaUm88zzxgmH9QsVvKB40x9ul67rcVM/hbpj7cPd
	 //Um326nOuvIPNwY3Z+gr9vqlqTKg/fn8m7HHbeSTCKfuIImBXoKXk0nwKdo40CEarB8C
	 LNU1sBPpVRlW9tZ4Y5Ow6ar353mtw9hRwM6eZaWjVpf/3Oe2TZscgjA1f4dyFLl2yfK/p
	 e2fi3V5MuUm31xdMakLV4Afh3/0GL0V8O91uozIQnwW299yf7OY8vxHbTOOwQ7ghRXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
	b=C1xzjeQw03WC/KgHYtIrUa1pDMUMoEjCESBrU/QfBhQKurvRvXU6gWxRl00pu3lb/HKY
	 LMhjMRa667Mk4O8acy2/DFu7bvGCs4TPu07VSOUr/ix/HNZ2bq11SvsBBDBhMu+HQiTSW
	 l6XQUPC/vhF3rh63m0cza7dfpVGBou+FqtqPIe4y18Iuy0SVv5dpSnSll2p+nW93gqLIV
	 U753hbw8KzUCLyN5LsmCu6qinlDUzaOwen9po6/y81KX0g2s69flaqNOrYB5ZX37rj04k
	 /rGNENOD3VcEXm7NvFhkLbSyJJ8Vjm3M2YU9V2yyIdjBkWIja9wAI/r1vc1g76jGS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e+duXMun;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E102606A335
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 13:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E102606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e+duXMun
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so58869325e9.2
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 05:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798636381; x=1799241181; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=e+duXMunew8jg5V6jvlexokbwsyqU9SJuwWH7odPR3XiiYCK6tRbHPCgPxQXK34roR
         71bZ4EcOwMGaZrvNWC9Sgzy7q3Gcw4R0NSjKHY9Mg04YWhCGzhoEpqMLIi+oUEbV1Rkj
         FQWKoFboeoPSVsirjxd8VwdYgEkJg8hFi88K1zKr/FAUfGWH3MQgPIWcsHzSIBF3FBI7
         bfWkKJjuAsQUOIgwXj0RblJEtxXvkB76Iey9rGV2fOPmDx12G1hav+WfblikDz8bm2kL
         3S9Vif/W4WBiuUFWLjWm7umIVpQCj40OlkwQkSVni+PHH8lKcy6r0K5xw9cz0ITQUaZU
         aQUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636381; x=1799241181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJLylIIYLGBh4+GGMRGYwqLuA5TOs91I/pHa203UAE0=;
        b=dDnzRzcxG+ollCCdmxdT3PH/pF8QTFa5Sken56iMgl4xXbsxcfd24By21gi18RQro3
         KWEod+vVge4ci6WqT2kBhVJNgBs0WB9YLcVHAHyUFmCJ02LwFBuc7Renoky8+WrA8SP2
         /QpqdE/TDhfp7zggw+4q66/QEzVo58E2CS261aaV+WB3E6kfDnpxVPC7huEGUCICBaAd
         lXsv7D+y/v9PhnD5r8B++sZzp2W+JictvYpxTC/Kf3m134y0nortWvP5RpO8Jy/YLwkl
         L1lXJc87XDHiB5creeJuYkHigGgjf+XQ1p3oF23/Z33BQSjjO0S1XuKMHwW8Qpb8OseC
         8DAQ==
X-Forwarded-Encrypted: i=1; AL+hErHU+1U7upnS+WaaLdv9b/ObP7WjN2TawIi31+MHvDmFqzkCA33PwEhrNLKjaIa0ys2YTK8W7uF5aAEj9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2EYdfBaLClBs9X2ICNarhYBs4jMX5qR3uwHPdQlO4thJPJrcC
	212rmwN3U/UdLyJoWpdYi52wIXVSA4lDB93z7oyjU5TK8c5FIfu5slukTZwyRyMDHRo=
X-Gm-Gg: AZFdTZcSgxlNFEx7o8VgubDu/Akjn1QztGhw4VbZU0WNeRn2UWLcLSgVTu3VzmEbXO+
	K6lOu0PGlpXQmYxumsOiIUy7WO4WuTskV6/n7RAu1Xj63wVnA7LVD0m3xRkojxkaC+eLB8RtXsT
	LwEIYOwdN9paxsQWBQa0owsEieI0w8frcuyu5DYxdlnLlgLdEHgRrozXIWNBY+OBlKv1NJEX6NC
	cBMXI7T9yTtBpOKlEuIaOf+9fxZhZLHrQOMzBNhZ0bKoarmQFazQybVXpMi7qVketrYfRtRljrR
	nBEPoK5mW+Gp7t59pu37BKYFejAX14dBRpk4LbeMbuaPB45UBIoskcFL04KlXFLR24Eu8y7CsV+
	pusXOIkZMaNalUaeliamOifwFr8NzmmBuAxOgz/44zMf5GVzSrTdXhMrBolhPvAN3Ovm8Md9+5V
	ISZctSQByQ2CYSSG+fWExForlRjfrQpBsjAFPmPv1SBp+bDn/TxtdGD3rEwk9yncuy/tcPGOGFJ
	GUnQpgW/ifKrqrWclv3papP0TeXsYaDLOvyhqjmM4E+H892uTbJgAs1osTdpjOSPiNWcBbn4jAo
	OtpRrQDtYpEbnxEjFTsA4zR7mgCrZYWK0x7ZrrHSCUa2aQk8bTACc0IUKy/jiQU=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr404519775e9.28.1798636380869;
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm71464148f8f.9.2026.12.30.05.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:13:00 -0800 (PST)
Date: Wed, 30 Dec 2026 14:12:59 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azUDW5FXYgqZIZiS@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
 <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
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
In-Reply-To: <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>

On Wed 30-12-26 02:30:57, Andrew Morton wrote:
> On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:
> 
> > From: Michal Hocko <mhocko@suse.com>
> > 
> > Robert has noticed that their arm64 systems with many cpus cache
> > excessively and this is especially noticeable with smaller memcgs. This
> > causes a bigger discrepancies between memory.current and memory.stat as
> > well as cause early OOMs.
> > 
> > There is no specific reason to cache 64 pages. This turned out to work
> > quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> > which is a lot even for systems with moderate number of CPUs.
> > 
> > Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> > current 256kB size so there is no difference on 4kB page size systems.
> > Long term we likely want to make this more dynamic.
> 
> Converging!
> 
> 1/3: I'd still prefer to restrict the 256kB change to charge
>      caching, for the reasons mentioned earlier.  I also see that
>      changing MEMCG_CHARGE_BATCH will alter the behaviour of
>      bpf_proactive_reclaim().

Dunno, it feels we are adding more arbitrary scaling for different
usecases which will be harder to reason about in the future. Especially
when this is not backed by any real life data. My general take is that
whoever uses MEMCG_CHARGE_BATCH is basing their heuristics to scale with
batching. So they should stay in sync.

What do you think Johannes, Shakeel, Roman?

> 2/3: lgtm
> 
> 3/3: lgtm also.  I like that it also handles the limit writers and
>      avoids the unbounded reclaim loop which I was concerned about.
> 
>      We can still exhaust the reclaim retries without ever
>      acquiring percpu_charge_mutex, or before the queued workers have
>      run.
> 
>      There's also the possibility that a charge initially fails at
>      a child's limit and subsequently fails at an ancestor's limit. 
>      We've set drained=true, so we never attempt to drain the
>      ancestor's other descendants' stocks.

Yes, quite possible but also something we should be able to deal with
when pcp caching moves to page_counter so that we avoid this potential
false sharing problem altogether.
-- 
Michal Hocko
SUSE Labs
