Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377066;
	b=HjQnIAMnDp7WSacImWXdy9f+zv0sXVieHM1vxEnMyncAUa7ORhevi+WzxAitc4+AukgK
	 ev0dmMuYvVR0BHgYlB9LGbO9KI5HzM09L3ht3nfWNM1Vkzs4sAKOfYUx/GAB54tLZ6GoL
	 O+u7S/xFGpSk9KNHK62wUfUWD0//LmpuG4txJOFDO9fK3IZU+F7aMBcg9seFqpfvVllVE
	 rJDJwssDfZ9QSJUr0rYzHHSTgSDney/T4Xv1OXcbGpYjTIQQUcDd2jsdgV8euKVYN4EFB
	 Vw4U3q6fzMY4sGClIL8NqIWbRbz2i6DOAhgzlxpQW7l1flX5q5tBoZ0Sv/SMwMp84lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377066;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uI2/6QSUQRW6l3fsS8lzkNQ+Fr2bBEP6WMA/r7zueh0=;
	b=UdrRxIzEOlaOnPnnMXUi9A5gbBdDsuIj3s7wb9DNs1alLHOeUSsk/Y5zUwptouLhGtP/
	 E2QhZjxY81KBue5aCSZJ2umcpo35IiriJd0nsHFARM9G4noxzE15g9yEGLAzst6USusyj
	 p1BOtbtlaEuRs8HlgwZmj8nV54gPSLnlDq0S5wECu1/O7rVdk9CAtIOL5XtVettbI8EAY
	 jAFUSy8tTQAYSUUkrP5ic92usUZaFemwIcWwuFCZ2P5z/ia+27wiSpy+NsjVxJyqTNBNI
	 ghDacZwkvvlOABDBMadEB30ZT0a2FJ1wcwlTt/cpoe1r/8Hr0WQYMjpgFUaUbbCgkpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ACaTqmJH;
	arc=none smtp.remote-ip=95.215.58.98
Received: from mta1.migadu.com (out-98.mta1.migadu.com [95.215.58.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849F7606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 09:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ACaTqmJH
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=CfCR4wa43wlzRuEFL+H07uX8KcxZ0PS4odM27S18Zzo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796377063; v=1; x=1796981863;
 b=ACaTqmJHRKj7DWs9YJzZ4fjg1eHftx8EIlaleKBwpPAvU6RaLEiiXbIly+oGlSelce7qkCJs
 cY+Bpnz0bkBT4yin7+QHzeJwuihOkcRX5COIY4iJ7bYb+fNmfmlKMds8ZDEPcYt6CQ50HrQHPbX
 tc+VjKqhNP3HoJnr/nsMMP4g=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 371cb120b40dccba;
	Fri, 04 Dec 2026 09:37:43 +0000
X-Mizu-Trace-ID: 371cb120b40dccba
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 09:37:35 +0000
From: Hao Li <hao.li@linux.dev>
To: "Garg, Shivank" <shivankg@amd.com>
Cc: "vbabka@kernel.org" <vbabka@kernel.org>, 
	"harry@kernel.org" <harry@kernel.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>, 
	"cl@gentwo.org" <cl@gentwo.org>, "edumazet@kernel.org" <edumazet@kernel.org>, 
	"pfalcato@suse.de" <pfalcato@suse.de>, "akpm@linux-foundation.org" <akpm@linux-foundation.org>, 
	"surenb@google.com" <surenb@google.com>, "Salunke, Hrushikesh" <Hrushikesh.Salunke@amd.com>, 
	"ming.lei@redhat.com" <ming.lei@redhat.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>, "Rao, Bharata Bhasker" <bharata@amd.com>, 
	"roman.gushchin@linux.dev" <roman.gushchin@linux.dev>, "rientjes@google.com" <rientjes@google.com>
Subject: Re: [REGRESSION] slab: Redis loopback throughput drops 40% after the
 sheaves merge, list_lock contention
Message-ID: <axKEh2zzu2ijU7RU@fedora>
References: <7c4f1dab201fbefbd318058cd9c7640b76af4d5b.camel@amd.com>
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
In-Reply-To: <7c4f1dab201fbefbd318058cd9c7640b76af4d5b.camel@amd.com>

On Fri, Dec 04, 2026 at 08:18:18AM +0000, Garg, Shivank wrote:
> Hi,
> 
> On a 2-socket AMD EPYC Zen 6 system, a Redis/memtier benchmark over
> loopback TCP loses about 40% of its throughput with the slab-for-7.0
> merge (148f95f75c51) and has not recovered as of v7.4-rc4.

Hello, Shivank,

Thanks for sharing this performance report.

> 
> Hao Li's slab parking RFC [1] recovers most of the throughput, but the
> refill side still contends on that lock. Pedro asked in that thread why
> the slow paths are hit so hard [2]; this workload may be a useful data
> point.

This is interesting!

> 
> Kernels:
>   K1: 41f1a08645ab (just before the slab-for-7.0 merge)

I took a look at this commit and noticed it already has both percpu slabs and
sheaves (i.e., an additional percpu cache layer on top of the sheaves layer).
So in theory, this commit should have the best performance.

>   K2: 148f95f75c51 (Merge tag 'slab-for-7.0')

After this commit, the percpu layer is completely removed, so in theory, some
performance drop is expected here. Because of that, the data from K1 may
not be the best reference for comparison. Just to be on the safe side, would
you mind testing commit 9d4e6ab865c4 (e.g. naming it K0) as well, which
represents the state before the sheaves mechanism was introduced? Thanks!

>   K3: v7.4-rc4
>   K4: v7.4-rc4 + slab parking RFC 2/2 [1]
> 
> The cache-aware scheduler (CONFIG_SCHED_CACHE, llc_balancing) was added
> in v7.2 and changes the scores of K3 and K4, so both settings of
> /sys/kernel/debug/sched/llc_balancing/enabled are shown. K1 and K2 do
> not have it.

That's a very helpful point as well. In addition, I will take a closer look at
the detailed performance metrics in the report, and if possible, I'll also try
to reproduce the results locally. Thanks!

-- 
Thanks,
Hao
