Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621004;
	b=xYC3eR6KA4LT2wfzVdVZssyOUTBzLUoYU7WauUeeaPQoHXWFI5wnPHKsF6wBmT/wLstN
	 9DuXVCr2/XVLHwvybTwckCMtePMwTGp9b+mSVf994v4jwL32RjGkAPRdkOf/MjrzyocHn
	 zKDupEjRTVFhGauAi3sWSz+NKsd/E0bieNBOD4MFQnkjthMvgX+/v3udeSN3WL832OFCq
	 9/xsWWLFYS/Cfz1VIV9c7hob4tAROxz3j89ySjCCyCHxKM65vX67LnV+tdZFKmFaNW3XO
	 9Im0kLK3y9n8UA4T2EynKD9ej50tqpQMi2VtG585rsUOr+Y8NIqVeUecXqzLh3KMlMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
	b=CkJ3z2LoWZzPfN5V6d61qsO788zUopQA8/LzY4G9kRTv2xtwfcK+G5JDt12dLP1ETAi1
	 ZM88yoQ6CSB7eQdnXjK3Sclct1N9ZptXpN8o2MLbof7lojog+m/v0SMzrnAMqtScxMWzC
	 AHMRcpbNeh0BMOqoLM1zpYmLzb/kfViS+kZG+/u3NGpjhJlcEFKPSmEdKZjEnLEsH1oW7
	 VE1BrzTC0grtpiJRK2fQ+ASR/OdDy2MJtVpT1x/8zC6h/DfnRuj7HkBE+002WSwqeAlkY
	 1mHIkCULsmDr0ZCnTQr2OhGTA3Zi89MvZlyxnXoZAF2qObEdsLyoTYHrnJhDWU4nveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=E4oPfptW;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A70606A683
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 08:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=E4oPfptW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff4679153so5977414f8f.2
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 00:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798621002; x=1799225802; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=E4oPfptWfD9Ac8CH9g7r3wOJEinfIdKXclYCOSv6FsnGA0fFx//CkZdCnJMcC6x9ea
         b/HFMYGwVabAnUmeACni2rYUcwZSmvQT395EawAROjOcI3PvkwmJo/Rog3CYMzxT9tFL
         0SZgMaC31I03VzlHSuydIAiNleIhQuoXYFHO9skdMmgoGo2KhXvxBx4bQbEjQ+WYx7Ex
         ZwxYPxk75fvj5+c3gFlDW5LyxYe1xQujfT+n6PfRuE4aV/qupZXbXvOLxDYx4XJ4qfCJ
         4f2zgN3pqfgXG6InRuoHZ1SQPI9o6tPVmD4initsv4kjrGdKDVfJ7kMsRTOp3U3iTsGC
         b+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621002; x=1799225802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=Zon/NccyZO8MuaQRoFYRA97Uo4RXHClWmQ6bSzv5bHnnI0rWfpMDKeNrP5/9Klm0Kr
         hg1Vnkqb3v7916kwy9YG5FGoFoKUyCr7C+U5QaXuoXReY5S2nmOSDNuFxmOWSaDlbV2g
         UUZmPUVtftg/STO7q8JV8kHRa0aiZ0CL3uhoHG/4n24U8T61KO6n5sddiM/M3KcDRyT0
         Dm5xcSv7FChbMz0ulEW48CAd3cOVVngvKvv1RbE0U7bgzQmNjM9Y0Nc6Mf+VvxsakxI5
         EShULPwSL790vCEvQUlye/ayDv2N3Umlbh4FxPd0pM7BjAAZJmL7v2Z986ljcMiF8pCX
         19Bg==
X-Forwarded-Encrypted: i=1; AL+hErH+YjoSTHeY3PdN8JanG7OSZbhsPH6WTxT2f8o3k7A5jicUCs/28CF3Jwkqf5n2ZntBeeoeJ+hKYPHO2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaUDCY06w1m8dNDq9uwwWu8g7mNsz07lD51F6D7h1HBpFTys91
	nqbDmg88zA+ewTmshpxrohvMv0dExgt58WOaBpkvzjnYGBu0jCX13ibTDrRaxe856HwmJ3RjuNy
	kaeMidZ0=
X-Gm-Gg: AZFdTZc9l0OwlZ9sP0APqHZMHw4eBZTkLAPMX2M/ZaWxHvXbWUdblJuDHXN2j1kwJP2
	sFwuriCMBSbyY9+FDLw87GyUpXpDClOx0qinoiFyeQQJBFKRkUBXeux9RpoB4COKlO5sEBB9++q
	+DNDzelguAPWf+lASPfE6O6xZvs4H3HxG1VOUTF5tKlQAsvFXgCUzHrwHU+WMxOZfHSTqijWSrJ
	E3H8fPeImEeFF5aCutkvIB7LmE5C2cEcDkUR50xippTA2X0bUWJGLtqyabPJsradJFPqds5+76m
	iEcEA8mvbnF+kE5TJ4XZDx3tTypjaKgybYuRebjKs9s9zu77vXN6yV2K7+LXvJL1iLZ1MDc/U8Y
	/PFsIUxHNcLiFyQKwYplB3FMM7EXe8CshuSnkke6Hx0IHEJ1Sit5NUsR8qgkgBde3dSniYfCdbh
	ZoaMAGimkcAOIHEnSttgzgR+cw4d5Z1wA9ZGqKYFjJK2nBZZ5Ql6mJcUhqFtvZPrNak//xW9rCh
	/o0jXVbm8vrLiUdADppJQZAIWAF7CZLFaRdKJsaW5qqaNyRGRK4EbP6fHxRShZ1o9ojM9gdbGoa
	6ZFNHMxkDggq6jlIXmLxJ7Pv5leniO47ahg6aTbBWMkfQPviTOJbORVb9QFqCg==
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr38974371f8f.55.1798621002542;
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm3625816f8f.57.2026.12.30.00.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Date: Wed, 30 Dec 2026 09:56:41 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTHSZzrhf1JJouI@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
 <7ia4qzezreo0.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia4qzezreo0.fsf@castle.c.googlers.com>

On Tue 29-12-26 20:54:23, Roman Gushchin wrote:
[...]
> Michal, wdyt about redefining MEMCG_CHARGE_BATCH in bytes rather than
> pages?

most of our charges are in page units AFAIK. Slab charges shouldn't be a
majority of userspace consumption in most cases. So I am not sure this
is going to help all that much. Or do we have any evidence that internal
charge "fragmentation" is a real thing?
-- 
Michal Hocko
SUSE Labs
