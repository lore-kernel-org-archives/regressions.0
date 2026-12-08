Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729447;
	b=jwR8eqHCCI6c/jSwr9d5TZxfJEaHJmlhPFq56VjFgTUXZtteBQXIsFcYRzHkQkWwuW0H
	 H4/7P54wjYxplEFPKzmZtZ2rum7bkkLbwayW8o6hK4Lo/I7AEO5NLWdNErvc+WoE2DkkX
	 yp1XNz8mMprjN6eR8c6MofPg7+ARNV5JDX8w5qBPKgk3yALsLpwDq4TqBcldNL4loIGuD
	 lElj9v1gHAteHnJq6FGCEJWpiGlbmgtwvzks2kJwD8czXP62s3fwSVjUCc4Kt9t4eDjbr
	 7v1+RMiuxAk5kkCGBHK1HNJ4MMk7XFKrZIx1iAGeFsDu5wLgxhzwoCfvfIa60lNLc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j4X8c9dL6oLT8zvKk5q/tJ5d4vAjSZl82lkAZtEJRqA=;
	b=4Mzv0DLKGor+/pqf5ZZMGMvyXN1j1OblhmtmzIu1i5YpK0WXz0L1OpJBJwespQo7PJgt
	 ITjpIDwOx1h94YUzOWJ9ipw2Ydaq+eBaRPZ+C0+AixsrMZ7Pymdv8p38Jd7ryhiLP0Ct3
	 C7GIlNvqbJ+8M8ewzOKKRyr2vcLlGkjuFJYQVHCL7nCnzR9nehmqKBw5lNKd1Tgl5FfQ2
	 kHb/Buzjm40bng3+HNkUJi+CiNqV8vFrbH6C0qgkBt29uhp0w6jI1/rVrx3tp+yq7PmXe
	 +yZ1uUPWEj64WQGLITu6vddzwNZY600frVXMdadyfhuHrMVlfvw1G9Q/G7nrp5ywUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="E/cIWoxp";
	arc=none smtp.remote-ip=91.218.175.35
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A27606A32D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 11:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E/cIWoxp
X-Envelope-To: regressions@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=r3xxdqwnxL5DWsRf48Z9GnWdJQ5to9shjp7y9WBI2EA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729444; v=1; x=1797334244;
 b=E/cIWoxpMxkMu+42ITJ1bn6XucXkfcHuBaoBxJhCrEg1CEfsT/a3t1NhT1SHt5GyfLFclkhl
 BaGKRvjc5gRE6rHF94XqkH9Jc/tMjTtkD9NMLjt30M/fHSo3QNhbMy9Ij5PrtckZ6svjDisMcZ2
 /9j9eWftPtVq2dcs6mbszo0Q=
X-Envelope-To: regressions@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 966b886b585b5fbb;
	Tue, 08 Dec 2026 11:30:42 +0000
X-Mizu-Trace-ID: 966b886b585b5fbb
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 11:30:29 +0000
From: Hao Li <hao.li@linux.dev>
To: "Garg, Shivank" <shivankg@amd.com>
Cc: "cl@gentwo.org" <cl@gentwo.org>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, "pfalcato@suse.de" <pfalcato@suse.de>, 
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>, 
	"surenb@google.com" <surenb@google.com>, "harry@kernel.org" <harry@kernel.org>, 
	"ming.lei@redhat.com" <ming.lei@redhat.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"vbabka@kernel.org" <vbabka@kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>, 
	"Rao, Bharata Bhasker" <bharata@amd.com>, "roman.gushchin@linux.dev" <roman.gushchin@linux.dev>, 
	"Salunke, Hrushikesh" <Hrushikesh.Salunke@amd.com>, "rientjes@google.com" <rientjes@google.com>
Subject: Re: [REGRESSION] slab: Redis loopback throughput drops 40% after the
 sheaves merge, list_lock contention
Message-ID: <axedPCTwTkIIN72L@fedora>
References: <7c4f1dab201fbefbd318058cd9c7640b76af4d5b.camel@amd.com>
 <axKEh2zzu2ijU7RU@fedora>
 <0f8ed7b18f5c807816a8a34e811e6c5693863179.camel@amd.com>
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
In-Reply-To: <0f8ed7b18f5c807816a8a34e811e6c5693863179.camel@amd.com>

On Sun, Dec 06, 2026 at 10:28:41AM +0000, Garg, Shivank wrote:
> On Fri, 2026-12-04 at 09:37 +0000, Hao Li wrote:
> > On Fri, Dec 04, 2026 at 08:18:18AM +0000, Garg, Shivank wrote:
> > > Hi,
> > > 
> > > On a 2-socket AMD EPYC Zen 6 system, a Redis/memtier benchmark over
> > > loopback TCP loses about 40% of its throughput with the slab-for-7.0
> > > merge (148f95f75c51) and has not recovered as of v7.4-rc4.
> > 
> > Hello, Shivank,
> > 
> > Thanks for sharing this performance report.
> 
> Hi Hao,
> 
> Thanks for looking into this.
> 
> > 
> > > 
> > > Hao Li's slab parking RFC [1] recovers most of the throughput, but the
> > > refill side still contends on that lock. Pedro asked in that thread why
> > > the slow paths are hit so hard [2]; this workload may be a useful data
> > > point.
> > 
> > This is interesting!
> > 
> > > 
> > > Kernels:
> > >   K1: 41f1a08645ab (just before the slab-for-7.0 merge)
> > 
> > I took a look at this commit and noticed it already has both percpu slabs and
> > sheaves (i.e., an additional percpu cache layer on top of the sheaves layer).
> > So in theory, this commit should have the best performance.
> > 
> > >   K2: 148f95f75c51 (Merge tag 'slab-for-7.0')
> > 
> > After this commit, the percpu layer is completely removed, so in theory, some
> > performance drop is expected here. Because of that, the data from K1 may
> > not be the best reference for comparison. Just to be on the safe side, would
> > you mind testing commit 9d4e6ab865c4 (e.g. naming it K0) as well, which
> > represents the state before the sheaves mechanism was introduced? Thanks!
> 
> Pre-sheaves scores are similar to K1.
> 
>                                score         imbalance
>   K0 9d4e6ab865c4 +tcpfix      35.1M         4.8%
> 
> and tried some other kernel as well:
>   v6.17           34.94M
>   v6.18           35.02M
>   v6.19           35.58M
>   41f1a08645ab    35.36M
>   148f95f75c51    20.74M
>   v7.0            20.17M
> 
> tcpfix = 026dfef287c0 ("tcp: give up on stronger sk_rcvbuf checks") to
> avoid client hang in warm-up

Hi, Shivank,

First of all, thank you for running these tests! I just realized I made a
mistake earlier. *facepalm*

I just checked the git log and noticed that on the K1 kernel, although
sheaves had been merged, they were only enabled for maple tree and vma.
That means the skb related caches were still going through the percpu slab
layer, so sheaves were effectively nonexistent for those caches.

So it looks like there isn't really a fundamental difference between K0 and K1
here, which would explain why their performance is so close.

> 
> > >   K3: v7.4-rc4
> > >   K4: v7.4-rc4 + slab parking RFC 2/2 [1]
> > > 
> > > The cache-aware scheduler (CONFIG_SCHED_CACHE, llc_balancing) was added
> > > in v7.2 and changes the scores of K3 and K4, so both settings of
> > > /sys/kernel/debug/sched/llc_balancing/enabled are shown. K1 and K2 do
> > > not have it.
> > 
> > That's a very helpful point as well. In addition, I will take a closer look at
> > the detailed performance metrics in the report, and if possible, I'll also try
> > to reproduce the results locally. Thanks!
> 
> Thanks for this. Please let me know if you need any other data point or
> want me try some patch.

I also tried reproducing this issue on my own machine. Since my system does not
have as many CPUs, I could only scale up to 96 servers and 96 clients at most :/

With that setup, I saw roughly a 3% throughput difference between K1 and K2,
and perf showed spinlock overhead at around 3% as well. Even though that number
is relatively small, I suppose it is expected. With lock contention, reducing
the number of contenders doesn't decrease it linearly, and instead it drops off
sharply. So even though the performance gap on my machine is small, I'd say
this still counts as reproducing the issue.

Here are a few notes from my analysis:

1. As mentioned earlier in the thread, the regression comes from
   commit e323b52cf00f. This commit actually removes the percpu
   slab layer from the free path, while its preceding commit, 17c38c88294,
   removed the percpu slab layer from the alloc path.

   Since removing the percpu slab layer on the alloc path did not affect
   performance, it looks like removing it on the free path is what heavily
   impacts this particular workload.

2. Let me paste a snippet of the data from the earlier email first:

>                                     K1           K2         K3        K4
> native_queued_spin_lock_slowpath    0.26%        49.6%      51.0%     7.4%
>   __slab_free (from tcp_ack)        0.00%        19.6%      23.2%     0.0%
>   __refill_objects_node             0.00%        13.8%      21.8%     6.5%
>   __slab_free (from refill)         0.00%         9.4%       0.0%     0.0%
>   lock_sock                         0.21%         6.5%       6.0%     0.9%

   The perf report in my local reproduction shows that tcp_ack acquires the
   lock via kmem_cache_free() -> __slab_free(), while the other contending path
   is sheaves refill.

   Essentially, the sheaf refill on the allocation path and the slow free path
   are contending for the same list lock. The free path likely falls back
   to the slow path because of cross-numa-node freeing, since the clients and
   servers are running on different numa nodes.

3. In the percpu slab era, cross-numa-node frees were absorbed by the percpu
   frozen slab, or by percpu partial list if a slab transitioned from full
   to partial. As a result, freeing almost never needed to acquire the node
   list lock.

   With the current sheaves implementation, cross-node frees go directly into
   the slabs on the node list, which requires taking the list lock whenever a
   full to partial transition occurs.

4. Looking at alloc_fastpath=501674273, free_fastpath=298845067,
   free_slowpath=203233941, and sheaf_refill=202831496 together: suppose we
   allocate 5 objects. When those objects are freed, 3 of them take
   free_fastpath back into sheaves, while the remaining 2 take free_slowpath
   into the node list due to cross-node freeing, acquiring the lock when a full
   to partial transition happens.

   On the next allocation cycle, sheaves can only supply 3 objects, so
   sheaf_refill has to pull the other 2 from the slab node list, and has to
   take the list lock during refilling.

5. The reason the parking patch helps seems to be that it reduces list lock
   contention through lockless operations, rather than reducing the amount of
   cross-node frees. That would explain why from K2/K3 to K4, when throughput
   increases by 1.5x~1.6x, free_slowpath also increases by 1.5x~1.6x, scaling
   proportionally.

I ran a quick experiment on my setup. When the clients and servers were placed
on different numa nodes, free_slowpath and free_fastpath were close to a 1:1
ratio. Once I pinned them to the same numa node, free_slowpath dropped to
nearly zero.

If this analysis holds up, my guess is that with NPS set to 1 (giving node 0
all 512 cpus) and all 128 servers and 128 clients placed on node 0, a large
portion of the performance should recover. Would you mind helping verify this
when you have a chance? Thanks!

-- 
Thanks,
Hao
