Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620483;
	b=Be3rr2fDSUyjIBw8mrTiLooM4VfbHXEBFfpK6ejKu7pKUlCdmR9Nv64RO/MuB5Qolw7m
	 bmUZHsVg7mzcgANlQKV2zSuC/Ba5pRT2KXsC4tXpHrJL1NXAcEr8ZAnYYhXJMSpHHIH19
	 PNXlBYDaVCJPKs303aMqVu3WDdWQZXRhULZGC7IhUZL8tuvee1uwyJPw1Kg3gnFbQHboV
	 1o16GGl99XkEq3eNo1IdlrN2+zuA1bIPyH1ZbitlqjzdNODHHcgDqpP5Zb2QEDQXeqO4w
	 27pYAJY6+vGSPGWy+k4Z/ICuN/sJjA+P9TZuZKWvzLHuFTd2iHzsHgdSjo1YCTh4Zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
	b=wGO6OysZE5DtbgxOSEX/qtQp2EvnQNh/xy0o/FzBur51evE3MKed355QlmE194Lkz5yv
	 HdKC0+OIv6C2OcqePnOH5BCS4NoN/4D59zijc7drH8e9Npl0dluLEiEN9CmLBKlrwKWxh
	 SsIxdkE0+jZIJBCaFYMJD2yv7jNWKkpgqD+cL80AWVK9q2knqt67fJsm8QINc1fQ10vZD
	 Blkm9WtfMicE1mvXQgD2IVy4ECiJJMLGMXtRqH/UotW8DOjRM6FgRZzlj4GdXqpfU0KoW
	 Ud/FAmc38AFTZfbvJXj2+YfsGIXOcW6QlXR70V7+URxtq6tBgUKitHVM5sDzetOBh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I5FeGTEb;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28974606A686
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 08:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28974606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I5FeGTEb
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efdb556955so3720485f8f.3
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798620481; x=1799225281; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=I5FeGTEbH/X24m64T3TtE8xKTylr9iQe4XlYOeaqH1Gvuxoz7mkYhs7R0iIo5ZafBi
         myUHTFA1F0qixesaWB2lguhJVfBu0nqv/ImYWlQ2fxH/QX6UUd6nINdKNuLKpGWbkXbk
         F4z3R+nOOjsYi+E9Eq9Hzry4mXyYAkgCg7w+Z+wr4/ieKRtVCAQC1m48E+bH1MAd1m56
         wIak5EMkKVRQyYbpAaIaP0wZvA+CqJ71JqR1FRbsbDkh+VJXg5kHqaxKclWvFU3rS+v2
         7Qc7qiJnJcUg++pqJQzrRgKLIu+bA1gXzSzavpEbvwJFc1tvDHUOidbJ4Qs1FVf9eYb4
         L85Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620481; x=1799225281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=v7BT6YU4e8qio+VreOLGLdCWx5OFJNYjDFh6bWtSoGxxp4CroOjRiNdHOY1/nFGSxp
         0oMNFwEozCjJtPhkQPSq9INV+YEogs7xgsfyxo9rkrkh2NBpZqmrROvDrypb2s8y2QJv
         rFo/2Kwhl+lBfmIvm+La7lyZYbGnvV8LCjdPgoTV6PDxww8FMly1Z+VoLaA7Nj9+oH2i
         ieuSeIe81ArXIdRyjj7fHUiO9SP5Z8YunmU/31mVWOTh83f2F2PSGMzbsDwjSY3h8080
         jUlKL8OjUuBJ3UTUG2602A5DX145JBhmicKgZsnJizBPwwF3ilsnnrVFLUYAX1sujiWQ
         Z+Zg==
X-Forwarded-Encrypted: i=1; AL+hErFBmilrQLrrd5DEBaMGDnycBJxWMH+oMeGVzMk2o1FlCK1aXboOs7WQWG0FVHbkfGp/MofjpuDu6nSWkg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeZZQNWfwCB0BpXaO6xHgpbobZVPFifMgqIqWUnWsbWf3E3jXP
	6lwUx1BISfAFVrdH1uVaJ+RBpZEbzTGOCo73T6hifypMAR0PqHBsD4bbM53NgjZ70qU=
X-Gm-Gg: AZFdTZd8q9MZUH3Hu13qvJzdixvn7K8DOnCYzVBsnLC99im99Z3E0p8pVF7HoJol8tD
	dYBGTo4w5kGfmCl2JgAFRlEGT1BOGo7Q0uuXeOb9NXGBBXqCYw/Rq06K6yyAgUTecDnpvh1GBQU
	DQoCINxXaUNjnIy2QeApCnQqPJEERoeOPGJpbWhUEUCQbjK78IkVgsVyVu4dDkrgkA0iZUczcFX
	ZlBIqbc5JC7nGbR49vYwKU/AGiRe4wQJDLrsV57Af/ZA8LWR4BGF987Bz/qW7Rwno3KB6cX/HSk
	wB1A9fWCPRSQOZr9KizSr67rCWs2mFmwxo9r3TDoR2efg12P+xLxijftHDiHGmnKK4QkoFJvN75
	ZtyJBlc9nVrAfo5PKD1GwopMLnpWab4C+sUXAqbafNtyUEWMoK48Ccv550foXJ+2KYTCvL+yuoO
	0+EtIfvNM1D+x+mxNhaBrratL4OoxZDgdLe9esfqcKCbWJR5pfV3438vyuC41vZy+jOo6ykqUDW
	V0MqKP2sIfEolljLGMbiCXCu0lBC4BDC/EZxxKzZ8uzHtyBfeJjZWHqQbhF4T4iN6PX6o1vbqSo
	kRWNLP1nG7Dgh/Xwu4cVfbjr7yvJaoRMWMEtJeYkhgvIGo7S2RfyBNkzgmRSiQ==
X-Received: by 2002:a5d:618c:0:b0:4ef:f93c:85dc with SMTP id ffacd0b85a97d-4f00def13fbmr35484037f8f.38.1798620481448;
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm52293372f8f.8.2026.12.30.00.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Date: Wed, 30 Dec 2026 09:48:00 +0100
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
Message-ID: <azTFQIUd7w98h04r@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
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
In-Reply-To: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>

On Tue 29-12-26 15:10:42, Robert Kolchmeyer wrote:
[...]
> Thank you for looking into it! This patch helps a lot (reduced
> OOM-kills by ~80% in my local testing), but the significant disparity
> between memory.current and memory.stat remains (this can have impact
> on Kubernetes pod eviction).

Thanks for testing! I think we want something like this even if it
doesn't resolve the problem completely. It makes what happens to be
timing sensitive misbehaving more predictable.

> Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
> resolved the OOM-kills in my local testing and also pretty much
> resolved the disparity between memory.current and memory.stat.

Was this on top of the patch to wait for flushes or without?
-- 
Michal Hocko
SUSE Labs
