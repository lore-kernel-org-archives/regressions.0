Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796375760;
	b=EMkwDIIfg+RG4uVOU9UN7t130Zot+GvEcvd+ADWFrZ0QAL5T5K8W5Pwvi/ALaNuzypa4
	 +Fis8KrrUAODgy8H+t0ywCVegV0sKokhHD5wa4YLJledbit+dHfx904U2MREwSTwx21iB
	 IDxT0XpgaLtPNoOD/SgB/EoaIooC86NvYGmivRvrxtxYYzvkC91FvUyvRIbSYl6o1P8jR
	 DBF38hpAttXrlurdFIE6F3iKmBqoobv9CTnCqtQfAr/gCAOfA6ttY+reCoM5FF+ZC6G/H
	 fHafJak6Lhg2utjve2Cg4WEFVob6aXrRCPuAyNfytuAG2s3AoMo2f/5+eqmR7+26Unw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
	b=TPZCqosr1JhzQlfgA/Sbk3Sh/zFqJvuSoQdfDRZ4sfWhTF3UOlR6PjAC94DZjm75qJPO
	 QX49LA0hTyX4x8UuhHW8kW9YjZkK4+zBtYCl3tH2k2YjG11TuCuXE7zA2z1LJCSi5u3gD
	 mH/6oQ1KdRh7Dap5xfX7mzbVjAf+yqqkrBKkxsztE1pRgWtcNwzaJHqSebYJafDAqopcK
	 VZeQw8cwuexDZ2ujF/aJJmeqnLivwYSGDZRhqFzWJSnLDWDU17Gq8/tv2tYzB6j8YXeyu
	 aQQnq4n3IVbGBygDFPaCmqGsjGyPpP1wZUjEMTWkVxGeyVQiBd3d7G2tCoTdZt+w1zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GUMbC41f;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE68606A32C
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 09:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE68606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GUMbC41f
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso731220a12.2
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 01:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375758; cv=none;
        d=google.com; s=arc-20260327;
        b=TM3ErNg+QsZskPoonNoaJj/NFL2uP7/VT4RQqbfXy0vgelkGpZHTA2ZmS4hTJlL4lN
         +HwJe0BlT8JCSncqy9rrpV3zsMcaPf6Msxt2wv1GIO1HdgXSCRp4V2ZDixitwkdt60Fd
         YOnyt35nNaUfKMxQbZNmFc2FXtUhPdDGyqIHMcUIGpG+l6Mq/02B4qE3f3ek/HoMsHzo
         DG95B/0a9D2M/Rfam9Rg0Hx8+ETfMH6QlVUgc1Zy3if6FQM0HfUP1JvvhNVWrwIp+thK
         zkuJkNvR/7vW/zseFcvqOA7xXU9vknElwA9e1vLXfHTpN/FjTG5cb9qbz40bkZAvcbyO
         qF3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        fh=gI8SEA4VzI8/8odXqVvmccjaEqtQuhlEb7uOw+rv2Fg=;
        b=HpchZFu1nwGboQ+vsVBCn9CB9uG4lyHfbRebxw4YSdTqgKmT2tdpq/abKnl2fBDU4f
         9RGGq6kiD+ZubsmDgZrb0hcTR4IZcF1MPu9QrAZiw4Tz9hAtK1eK0zrk5SkjyEoGwLOg
         dxq1xibAZ8IsZ9CQokP7PpT2l64oHmbHVt7tdBD/oPr+HXkGfjt8ve35kjtlKVncdC04
         Xw3h4sxsTRjhTDiGKTEycVgpI6kBodHnMR1Ea0xCGo/WCSKTblG3sid6W4CMEX2vnP0u
         WmuNB0t4toOnghiFlHDL8rAPeFt1NLY2/BhEraqMY4q3IrPjnBwHstKVYSmDuYrWP3zz
         /Evg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796375758; x=1796980558; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        b=GUMbC41fsKNYgI0fxnIb8U1Wk4fzN8LL9FdJh0mv/ZqaWJNdCTFxc3BBZzUESHKtci
         tZSr8WA1m1sDfC9ttxZGp8M+aitbAmtJIx/FjjFDHgLmKm/E39dxPoZIU3v9ITc12ugg
         KdLW8mrPzYqKcg+sUd2qKuVLsDHjoBwtBm4GHFFjELXhW6XKoLBU6sBF4+5hn1gOonkp
         EVBMqejlFQ7YFEEHF26IdgVffW7jMxQj9LUX58+3u2t6lHLuq9CKh9Nz6o0bixnJ9fug
         vqcFQOiCAYMLNyWtaF4YY7N6VGnFT3oyyEQgJKmktIce7ld8EKBMs1texQxbNgZ2Mxe0
         jdiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375758; x=1796980558;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xiBwjJSTDFT+M0o4cBUgywMcXH0Ji0bX10Z7OVlyZM0=;
        b=LJ20RGYQs9LH3yUPzoSP09Js4z92DwRddCPe/RBToPHSUKNr4kiXmsqBVwgIR8djGZ
         C9BKTD1drBAONbigIu9+9mBfqzh10ZCkMLCw7KDEUH8rAz+TlGbuy0YVQyG8t0MZdODU
         fQ6FTarsfUgR5zoD8yW5RO/rhHZAXF/YYT8xUus9fXno0Yn0uC7mQDGQqTej2D02aWmV
         U/TW/gCSlGeflF6FbPvZ9fU352kjk487x8K1LWFU/n1yGLluh7Ky33zXZr7vz8tbZdaH
         D4855Tp8nNrhTtzu644grW8YJtK9kMNUHiKlI0aja5pJ86XuRhFTbEL4OCX2V2OMzCjx
         cH+w==
X-Forwarded-Encrypted: i=1; AL+hErEjwH2A0AC9LBt4FFK8Fv9no7W2gpTU4V7wrwbrlkER6hWTebZtNXLvr3JXeNYLH0AujWxxRaYgAebGdA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8giHDvfFkRX7b+TvDbF39Hp99uJ6J7T9z3eq6COnrOwZitCDdd
	RmqY2rRPFRcz1GzlOt+Q/uS6ci73alKjDNPCtfGDZyR5AGhc5Qnv4wYHmpHt+cJlnEkGSsLVLDJ
	SCoEqPm1dJxCx8zS+TXpRigRd2hwhxBV3qDHVgWEssg==
X-Gm-Gg: AZFdTZeWtvbR7GFrtSg3nZ88G45znW1AbvFPK93Q3Vkm5QKh0X5+xtZyZTuugSzLyme
	vAKjL/F+we+0fzunZ7y/5TvbLjvi21JaBohiwPHn2WxoYpcYrXU5D6OdKi1RCfN+L1re5VAWEss
	P+U/lk7c09yUfRfa8i9WTWxPzMhDIWWYfqyCECeBh4n9r5K+WnZLv60prGxcEw6YWbymm4I02tB
	QblTkDSJhXfmt9dvXyrk5K0668z71XRvlRklYASMjzbHPal85LsB+wCLS6X+LS7oEmOE4H/Laar
	Vh22qhf/6ASAzPxdiH0CLoBU3limSIAprdt/8vWBEx3rVQB3EIlWEiIyXleNmRofWHt2OoO3cOo
	Md0rIMYwo/utuy/xKzUgHmiJkx7VYt/ytmXxgZKD37WV+TaeeJXST+i5Yc+fEpWOu7f1WbQ==
X-Received: by 2002:a05:6402:e9b:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6bcc0c4eb6emr870965a12.19.1796375758312; Fri, 04 Dec 2026
 01:15:58 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
In-Reply-To: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 4 Dec 2026 10:15:46 +0100
X-Gm-Features: Aa3M54r5-XR_S58lvKh0eoxokBskipCsz6pz1P3uXwFz7QTOYAvHgXzsG0-_Qo0
Message-ID: <CAKfTPtB+n6vuozMZYV+fBTgFDvP4z0K0o99GfKvzWoyj+jbZYQ@mail.gmail.com>
Subject: Re: [REGRESSION] sched: 333238da9a19 makes 1-CPU TCP loopback
 ping-pong ~25% slower (lost wakeup preemption)
To: Jiri Vozar <jvozar@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 00:26, Jiri Vozar <jvozar@redhat.com> wrote:
>
> Hi Vincent, Peter,
>
> Commit 333238da9a19 ("sched: Update time before requeueing delayed
> entities") makes TCP loopback ping-pong between two tasks that share a
> CPU about 20-25% slower. Our performance CI found it in two places:
> Fedora ELN 7.2-rc6 -> 7.3-rc5, and the RHEL 6.12 backport of the same
> commit. Reverting only that commit removes the regression. Tracing
> shows that the waker is no longer preempted on wakeup: it blocks in
> read() instead, so every round trip needs two wakeups instead of one.
>
> I don't think the commit is wrong; it computes the requeued entity's
> lag correctly. Please tell me whether this is a known trade-off, or
> whether the requeue placement should behave differently.
>
> Setup
> -----
> - Machine: 2 x Intel Xeon 6740P, nosmt (96 CPUs), 2 NUMA nodes.
> - Boot: isolcpus=nohz_full=rcu_nocbs=72,78,84,90.
> - Benchmark: libmicro "pipe" TCP mode, two processes ("-x tcp -m mp")
>   or two threads ("-m mt"), 1-byte messages:
>
>     nice -n 19 numactl -m<node> -C 72,78,84,90 bench pipe -s 1 -x tcp -m mp
>
>   Isolated CPUs are not load balanced, so both tasks end up on CPU 72.
>   On a normal boot the tasks get spread over two CPUs and there is no
>   difference.
> - Sched features: defaults (DELAY_DEQUEUE, DELAY_ZERO, PLACE_LAG,
>   RUN_TO_PARITY, PREEMPT_SHORT, NO_NEXT_BUDDY), base_slice 2.8ms.
> - Preemption model (kernel default, no preempt= on the cmdline):
>   lazy on 7.3, voluntary on RHEL 6.12.
>
> Results
> -------
> usecs/op, median of 3 runs on the same host, lower is better (nice 0
> gives the same split: 5794 vs 4514 for 7.3-rc5 rebuilt vs reverted):
>
>                                      tcp     tcp     tcp    unix
>   kernel                          2-proc   2-thr  1-task  2-proc
>   7.2-rc6 (Fedora ELN)              4673    4504    2086    4570
>   7.3-rc5 (Fedora ELN)              5838    5693    2104    3058
>   7.3-rc5 rebuilt, unmodified       5723    5572    2073    3053
>   7.3-rc5 rebuilt, commit reverted  4527    4379    2064    3382
>   RHEL 6.12 without the backport    4978    4782    2393    3321
>   RHEL 6.12 with the backport       6075    5744    2393    3241
>   RHEL 6.12 rebuilt, unmodified     6057    5693    2403    3281
>   RHEL 6.12 rebuilt, commit
>     reverted                        4880    4732    2404    3255
>
>   TCP 2-proc / 2-thr: +25% / +26% on ELN, +22% / +20% on RHEL.
>   "commit reverted" = only 333238da9a19 reverted, same toolchain.
>
> In 7.3 the update_curr() sits in enqueue_task_fair() ahead of the
> ENQUEUE_DELAYED branch, since 68e37487810a ("sched/fair: Fix flat
> hierarchy"). The "reverted" kernel moves it below the
> requeue_delayed_entity() call, so it is skipped for delayed requeues
> only.
>
> What changes
> ------------
> 1. How the CPU changes hands. I counted sched_switch events from one
>    ping-pong task to the other on CPU 72 during 2s of the 2-process
>    test. R means the sender was preempted while still runnable; S
>    means it blocked in read().
>
>      kernel                      R (preempted)   S (blocked)
>      6.12 without backport              96,407        97,169
>      6.12 with backport                      7       184,512
>      7.3-rc5, commit reverted          151,404       154,088
>      7.3-rc5                               853       252,166
>
> 2. The wakeup decision. bpftrace on enqueue_task_fair() and
>    wakeup_preempt_fair() for wakeups of the ping-pong peer on CPU 72,
>    over a whole 2-process run at nice 19 (the CI setting):
>
>                                    7.3-rc5 rebuilt   7.3-rc5 reverted
>      wakee was sched_delayed               3.2%            72%
>      wakeup set NEED_RESCHED_LAZY          0.5%          98.6%
>      delayed wakee re-placed (lag->0)     99.9%           0.2%
>
> My reading of the mechanism, for two equal-weight tasks A (running,
> waker) and B (wakee):
>
> - Without the commit, B has just blocked with a small negative lag, so
>   it is delay-dequeued. A's reply wakes it from the loopback receive
>   path, and requeue_delayed_entity() evaluates B's lag against a stale
>   V, because A's runtime since it was picked is not yet accounted. B
>   keeps its negative lag and its old vruntime and deadline.
>   wakeup_preempt_fair() -> update_curr() then charges A and moves it
>   past B, so A is no longer eligible. In a nice-0 trace of the
>   reverted kernel, this update averaged 4.3us of vruntime against B's
>   1.9us lead. pick_eevdf() returns B, and A is lazily preempted on
>   return from write(). B replies before A reaches read(), so A never
>   sleeps. That is one wakeup per round trip, and the pattern sustains
>   itself.
>
> - With the commit, V is current at the requeue. B's lag comes out
>   >= 0, DELAY_ZERO clamps it to 0, and B is re-placed at V (equal to
>   A's vruntime) with a fresh deadline, V + slice. That deadline is
>   usually later than A's. When it isn't, A is still inside its
>   RUN_TO_PARITY-protected slice. Either way A stays eligible and
>   protected, so nothing preempts it. A carries on into read(), blocks,
>   and has to be woken by B's reply. That is two wakeups per round
>   trip. On the busy CPU that costs about +17% instructions and +27%
>   cycles per switch, and +20-26% time/op for TCP. From then on every
>   wakeup is a normal one, with the wakee placed at the waker's
>   vruntime, so this pattern also sustains itself.
>
> On both kernels the wakeup preempts exactly when A is past B after
> the update. There are no exceptions in 6.0M traced nice-0 wakeups:
>
>                                     7.3-rc5 rebuilt   7.3-rc5 reverted
>   wakeups (nice 0, whole run)             3,424,085          2,579,611
>   wakee was sched_delayed                     10.4%              72.2%
>   delayed wakee re-placed (lag->0)            99.9%               0.2%
>   preempted (A past B)                       17,229          2,523,946
>   not preempted (A at or behind B)        3,406,741             55,622
>
> The commit does not change that rule. It changes how often A ends up
> past B, through the re-placement of the delayed wakee.
>
> Unix-socket ping-pong is not hurt by this commit: on 7.3 it gets
> about 10% faster (3382 -> 3053), and on RHEL 6.12 it is neutral.
> Most of the -33% unix gain between 7.2 and 7.3 comes from other
> changes. We have not worked out why the unix case reacts
> differently.
>
> Questions
> ---------
> - Is this an expected consequence of computing the requeue lag
>   correctly? Is the 1-CPU synchronous ping-pong case acceptable
>   collateral?

Yes, This is the correct behavior and this is something we discussed
there as well:
https://lore.kernel.org/all/CAKfTPtCJVBpZNm7bVUSQZ01Q-iStNZvdz6BiNw1NN9+7y0+=mA@mail.gmail.com/


> - If not: should a delayed entity whose lag gets clamped to 0 on
>   requeue keep its old deadline instead of getting a fresh one? Or
>   should synchronous wakeups be handled differently here?
>
> I can test patches on the same hardware, or rerun on a vanilla upstream
> build if that helps.
>
> #regzbot introduced: 333238da9a19
>
> Thanks,
> Jiri Vozar
> Red Hat Kernel Performance QE
