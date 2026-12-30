Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625580;
	b=NMfO63rYJhYHv859EvP1YuRyUa65xHJNFsEIQ3jcyIPQATXNPwDjzG9iNPZvDwt/N035
	 6NJPL2Lqt2QpJV0wyTHwr5/hc7CnM0ZW9fxG0Zl9lFIC/NQrjG4vnhryU+M+ikhLKs+1x
	 Twru72qHpiGCjr6dvRqAYCwZynQMjSC8fb2i1CDx/a++4T4DOMUlf8Gw1PWMTbq0D8mJ8
	 7asx2vvD65cdxrS8J57M2DtdTa5rTob3Y/Muz0vmDY0StRblcZ6VvOFyHWxdt/V1QUbdg
	 W8fj7fLfnLQh81M3lANLycDHxgTVKR/g/1DbGSNyuoHG/XYLU3V+Gyb4203RQxdgEbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
	b=mGAmRcqjjgEf9PEiruoCoyyX1ikWtHgfg7h9v6wXLPXcAa148o8EVPEYSrMg+clYuTd6
	 HFmYSgCH9XBpArXdTUvlyFSrYvBzb2M71BUJU8ix70l2cInCmWp1y7nsGhVQceXYYuRP2
	 7n1CH3w8VxAEN9lKnXqt81hKRtKx72blD8pg5aKtYacfP4LnU1c3GPJk8JM6waM5v+h/2
	 YvlhDlB18uBCsZA1++mimPXBV6paCr0LKu17iu3NbCPViqpkz6iJFgZKp/C8Co+VCoZ1D
	 mySN1WHjPPhP8Nb5cXhGI4Ngqu/w2Os/Ng+9BKHb40NQnetYBiSAqQDkqdQGqUywhNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RCWPrvUm;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746C5606A31F
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 10:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RCWPrvUm
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4184646f8f.0
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 02:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798625579; x=1799230379; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=RCWPrvUm4OsLrTWOJsV4e3feV3uMS0QMRPJJd0+wnRo1nUR/zD9hyYQdDs8GQ6M3nl
         4k256BJllFsanrGX0e0ptlLUbVfFRV5mYZYkJDedd5OaRdbE0Busn0nJoDvTqFJT7ISY
         TUj7jOp0m+B0esCEut75jZ5WEixVvev3GZc0Datzbpgojxuf5a5nfL+opEoEE+YTWAJ7
         SJBnQa3yKZ1UgQHl+4NBl12ynAMEJkeU87ImjAhASjVfYgiF3DxCwU8r1xAGtcJSPlQ8
         zFw3OCOit44jT1zVBfiJGzVonpO0ZE6hhiG9tvwCqWQO67bqSo0rAallvxggJMoO9Jck
         sLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625579; x=1799230379;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+iqbUkyOyjqueIYapSfObFtzPJFKXNdA0CaFJJkTngI=;
        b=ADV8Xzp/ySZPnx+UPmHK+imE5KNCrvNwdaMNhM4Ai/tWrG4J127GAdpQuPZvupWCBD
         qDpwSWMf6vHPwdsOJ3HF0K2C3Qz3JVFROPg36u9CPwibA0Ml0eDKo4+N5HMtNLCTIZbc
         Dgl25k+H79753UVWm4sckJw1EazXC+jbT82hb/GLLz9oTmSV93SrhvqMBv7QnbDTJIfb
         syWVwJQsWVdk4Yy6f4VzP4JFpSAYX8PhTZAs54ExWj+jyJTG8tNBEaAA0RQxqlKLJtRJ
         kA1OZNMAuygQP8vjYPUC2S2V8wNfJa/cYHPEmYc/k+Xnd7FzjxGYKK/bAkdWQFOF2SdF
         d12g==
X-Forwarded-Encrypted: i=1; AL+hErGecMcfwWQZOEYDmRebNs+V15KownmSr4ygRg7a+sjiyMfXvLSACLReW75OmrQ9NF7rp0buSgtuf8uZJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHBIQRki0ph2Eiqbq8SUXHUCBhy1zWgTjhKL/iywhviMMc1Iz3z
	TO8PnicHO9shtlK9zOEfDIJcMCTYdhdVenUQxze8oYYTlIUk6hqx1yk0E4Yf36lXveRPKue8sFV
	GqJMyxSU=
X-Gm-Gg: AZFdTZdJGWf2CkCAYKWmQLYJA8tkGLoMotsbqJy7K2e+NflsV29eJ9j1CDcVZXZIlZa
	k5b7ZguSflLCWb3E+TvvhLcok1j7VAei7f4cnx/93087vJCbayz/nxqBo5OtgKArKT/pCZhvU8a
	vPKTc0XcGED920pHTqoNlmHtmfVMafxVfVoV1VtsAgQw9s5GgMRVX3NLKXPDI7QVuZLXdYzjeOL
	p8qqonDkpf3NMoIYbe8HoledRxSOYCPk8fZAUgUerAZEzV2UwQ1Yb8WzxX98LLD7OrmoEuevFyY
	y8t0J/x8QEmMGHRtSVfYGHysul82N7mj4IAPpFR+vnBvxM9YqBE/erCGXqkMNI2A5VufYp4fIBJ
	JFxQtKRNVUFtVBN3zE+TcwrfCZxGOTS/4GsXZupmqFbkIPr/vxCwhGroRna+idWgQttzjd5Dsir
	y17gkz6neS1OuqtnzMHOLcxhX21/LEHKPw4fkfLH+9X8b4jL7kNz3VDtb7YGn4yAOtXINubRfgW
	+fDUl3569+269r9jAEgi8flCDQgYxTxPHJPr2diDytzss1R18hnO3TUVmXSOQUm4WSYtSE/vss3
	8VeZXZzOLJdYFw2MHiljp3QsWYMZAZQQyCAL22PaISX/qW25BxjuubgUxeYBag==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr41354571f8f.24.1798625578793;
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm64133900f8f.37.2026.12.30.02.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:12:58 -0800 (PST)
Date: Wed, 30 Dec 2026 11:12:57 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTZKV97fZa93FeN@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org>
 <azTK3GA1F9AVwcYs@tiehlicka>
 <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>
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
In-Reply-To: <20261230020437.500495fe17cd3269d24bdbee@linux-foundation.org>

On Wed 30-12-26 02:04:37, Andrew Morton wrote:
[...]
> > > I reproduced Robert's oom-killage and when looking for a minimal
> > > backportable fix I came up with the below patch.
> > 
> > Minimum backportable fix would be
> > MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT)
> > sugested by Robert.
> 
> The reason I didn't do this is that it's too global -
> MEMCG_CHARGE_BATCH has acquired a bunch of different uses.

Yes, but they were mostly tailored to the caching itself.

> On a 64k-page kernel this would also reduce the thresholds for
> flushing memcg statistics by a factor of 16, reduce the amount of
> reclaim attempted by high_work_func() by a factor of 16 and alter
> both the frequency and the calculation of memory.high throttling.

Yes, this is an example where flushing was tailored to the caching.
I cannot really tell what kind of effect splitting them would have.
So even if we want/need to separate those I would rather make those
change on top rathe than separate them right away.

> In particular, calculate_high_delay() does
> 
>         return penalty_jiffies * nr_pages / MEMCG_CHARGE_BATCH;
> 
> Some of these accidental changes might be desirable, but for a quickfix
> we should separate those out - changing only the charge caching is the
> more conservative backportable thing.
> 
> > Now making caching more dynamic is certainly a noble goal. It certainly
> > makes more sense to cache aggressively when we are far from the limit
> > and the limit is large. I would much rather wait for Joshua pcp move to
> > page_counter first though. If merged that will change things
> > considerably.
> 
> Agree.  I wasn't planning on getting into dynamic sizing.
> 
> I have a 3-patch series (2 are cc:stable, one kinda gratuitous), doing
> final (lol) testing at present.  I'll get these out rsn, promise.

Sorry, our emails crossed and I have already sent 3 patches to address
other feedback from your review.

> Geeze there are a lot of issues in there :( Every time I fix one, 2-3
> more pop up, many quite serious.  I have another 10-patch series which
> fixes ~8 of the ~16 issues I've found.  Again, rsn,

Yes, there are quite some tech dept lurking there. There is a big pile
of issues in memcg/memcg-v1 we are goging go through early next year.
-- 
Michal Hocko
SUSE Labs
