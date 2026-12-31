Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706286;
	b=TQT1Yc61A0Xy9oOMpN8YaFt9T47TcVSASheXXKgn8JZDn1NKun1hYNLgOrzBEwzUnPYM
	 Yj5Jq0OC5KX1eBAXLVxcxtZWj3XzFGLQh6AyGsBQz33BQrqGbUYVegYZdE4eMEflgVwrr
	 D0CpwJmTkwm0uwDslIAo7n2hgg3v9AdGLwgTpmcrr+i/a5xXB0lWicqorgUGjhmrqrSdb
	 +DAKb/bquhZLTep1zG3W9Tp8Kvjf9/jaYUuay7WBBNazJrm9zc6MgJpUCJlS0BHBDcNwn
	 bwxK7KBjIKM+UcCa5EMHpXrpHDLIMyOzmmfRp2h/pXJFTW0mxIy9A2lcg3AH40m4UWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
	b=Wqjh5Xta/+Fi6Pkl6mwIpFFzsDt495OIIoCJ2IauVSR3bvQQK8LeZwaMU53sQV94v/CC
	 9j0i35t8x+r48OBPRCr2PqmHwZW0uCyWhaZOOelPlIn5k+keQvJs2/fS2+qIz7EtZDNAD
	 14mbmTSYX50982kLHmIy9FcxtBsNGnvoJ4wQSU5FoRMoNZRtqGCPRiHMKOCCdjiE/SIu6
	 dXoX8eXuOE6+jf9YLnezi1rdQaQLi3aSa9dg8dOf/09wCzP+8W1Q+OjCYCMx+nIczxQLd
	 6IpO9XXSKCcxXCWs0ZOMHlCXut/PiTwHbrw22NxJeUkmLznfZD5EyGNczTI4rluvAEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cSm7pP21;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68898606A68B
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 08:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68898606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cSm7pP21
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso28044885e9.3
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706285; x=1799311085; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=cSm7pP21KrDaRgcv+otbJ6FeVPe6y1YVhZMDuZBHZCBtMc7JY4Olmw9bIbBcYph66R
         eodGhdRUfVmog3/039xFTyjYlxZk4yve+qK5iSVmt/ZBF/l1ydRksVqRmc04dsAO8jof
         6H6VG8tarVxpRKTsjE4sHnSw0cZHb21IExCmSdTxQSv8ctjmcaHGb6iJ6eN/cw1jPmnN
         MWU+DhxHGWBOiTqk8GJY7RwrB/El8thfBSgccuGLLu8q90slm83qJVEE4OxdnQ9kOQPC
         iV7ZWSArEvAn5gM3Z5DYZAY6t4ZWcCkQHhrs8ZWHBHL7FZMcUYvBGf6BVCKDKPJGi1zh
         7+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706285; x=1799311085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=A2MMBuAA0A6FbxVurJLAqb9yZ7w0vCCooEAUZ7EnFGd2DhOo0gq/MN6nqNazPZJN7A
         PITQpiTgh5FQ9zzYIf+gdEs0tYpxymd8ySNoQx+zyniT9IHHHze+m4s0KdIjjEzhgneQ
         PF4W+MZXe/pbyUJcpvEkLYBHxygEuvwhoqW5ASR3kZaXtH4cug4T1eowrkbGhKBUhT0D
         ajOfXYxxiyIr3s9l3tY1xzqjU5SXCLsGwa44+UR+IcCQSo+ttSLqBy0q6GQHq6fCQNJD
         neak7qW/amNvTVEjaDDcQXSq/Sgxioj8fnv7if15HP79GqA2ThSN95fE0qEU19gurqe0
         Md1A==
X-Forwarded-Encrypted: i=1; AL+hErEBt7SPinf7hrTYDifxfqws1X3NcOQpBCjgW6VHoGSidGV9eMlgWgnGepsGKXLUj67uMIFEtGKt5yX1jA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGdQ99krY7lEyY3bovB8hOm1IP2YvhqHNkF8vLP68aC6bvDQt1
	VsEhSECiY4PjIwc68vPHedm55OeDUBiW1RHxLLfiafk3AeYS4qjAYVJeh87DutcE/BduSafqlh6
	kTDNAAm4=
X-Gm-Gg: AZFdTZcMRPjxD7/WzAdULWDhrDKJ325qcDpKmw9cvF58hUxEfWsFnxhEEPKnfet6iMR
	5Qy7wxEKbbq99lzIT1GHI/sicFA3LRhDoq0ouC/qzJDSuEKEgpUxJO9nz1CIUizS2gDzfRg0BzO
	ncJtEk/tpzxe1QGhr/PArdMdywseFtwQWDErNlVaA4LEsb7tYfBXfUuXf1jtJ/MkD2jXIPjmAEF
	4dDiA0ANrBeI1yTygO6JX3Z6BC7tlGTH/BvrWS5kgtJVnQYIfFkIV39SrO2AtI8f0f7DZR/F7F1
	qyhqEd0CqldSQgVeIgLA1Jca38B/SO0gIpJzE2v551+ujh9qOBpYCllt7elENgUobhfXaSxmnIs
	PkB+i47h0jpFXBmtIhaB7MmMf6FiEa9yReIcr3BvLrakhMsc43dN1xeqyh8rPWTgbVtX8eWS5B5
	9HRTe+GmuCDc0HSMnjjpQn3h/vvX/hVeuhoisqmeCRXwKejIym3snj+V7PhWOkAiO2FVy7fW7Sq
	trzzOAD943m9BX+993xTbkyzgkqcooViZsvwTwz/+kX5Zg9gS6C6/kQ1zBkULD5mUqkQuf+Xq5l
	iWUkhu2bulvrVG1CdO7N4j6T4tNWcz6Z0CxJyMo5b9QowQl7k70mIvrgzYEOHw==
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr321519675e9.23.1798706284829;
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm538944975e9.9.2026.12.31.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Date: Thu, 31 Dec 2026 09:38:03 +0100
From: Michal Hocko <mhocko@suse.com>
To: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azYUa0VRsYN8Z1gg@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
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
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>

I have updated the changelog after Robert's confirmation this alone
fixes his issue as follows:

memcg: make MEMCG_CHARGE_BATCH page size aware

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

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

They have noticed this happening especiall after f735eebe55f8 ("memcg:
multi-memcg percpu charge cache") which allows to cache multiple memcgs
at the same time so the cumulative effect is larger.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
-- 
Michal Hocko
SUSE Labs
