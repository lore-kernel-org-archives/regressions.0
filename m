Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340365;
	b=jRZWkbc/QEMZwWgEsZQc0McfaR0gzUdSGObF2qPOMF1vsb6XqrlO5zAhLoFGos8kfPqX
	 1fvznX/l6jUB9S7ub3k7uZz9ijXKJl6NJWO32RaTM6bNnc52Jv+Rongqi18dF1hOicRN0
	 Ovscx2otj4D6LdlHrIKUCYlIes/Ldp110hbtW7eiVCy9hW/qSEZnMwbjkneKC8UyEqMUF
	 V6epzgF2WAVtj1SLKj+8GtCAIJ3QbLqFofwXr+shA0aFRZjJOru5t9w6IuSxBzaE82o33
	 BhDWcT++yl0o1mlmJ1z3NokDOijHUPfhbBoYb/mhQl3zdUquoocggWYiTjSnqQowT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340365;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=fB3KJnvBvTDesC84FbKBL122V1FwbGdpCnpyURY29tU=;
	b=XWgO8cz2X6kse9g5c+HAVzNrZn7gg7yL63h/YW37M5L3DgXOKtdFRjOQFhU0PhXMnLq4
	 q/NgbeUugsrbTmwe4y6arV3CklErrExk99jp6mSSkKZIKKL2d1Qb6OO0IiTJCoPzIHNzq
	 wiH79Ce6SYwnCJtDsLB4Fhc1VcS+0Ay5AZ1IyC+l4qF6apb4P2m3tyfQicY98q6qwpmFy
	 4+jsaMOQ8kDtxJiEMhsf5LqkLbXIGSGBbnSmaKsgwn9nTOUWbcEvmvNtKiNEjsr+lwTUJ
	 0u10xf5pKipj96eR5r+lU+RN+WJMqurUbsbVxj2Rpr5Z1J+JLUz5DqjXFuahjj+94oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="aDX/1G02";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E7A606A322
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 23:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14E7A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aDX/1G02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796340364;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=fB3KJnvBvTDesC84FbKBL122V1FwbGdpCnpyURY29tU=;
	b=aDX/1G02c9uw4jtrcMujBbJ+bELau/UxTAeO4ooJdGOfsvDkTtW+v5x0VFapzkBeHcD6tP
	msfZDuCcZsWbxaEPq+Bvgc/JwaEttIF/WXx4SZBI87pqM8ZWqTXJg80DWWSSnNN4mZi6Wp
	8HG//hSa7XK1Ai2MOm2K9fP9uXjf7sg=
X-MC-Rep: binary re single
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-185-IpkIvie_Oc64MwgxGjEKYA-1; Thu, 3 Dec 2026 23:26:02 +0000
X-MC-Unique: IpkIvie_Oc64MwgxGjEKYA-1
X-Mimecast-MFC-AGG-ID: IpkIvie_Oc64MwgxGjEKYA_1796340362
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3ad0823c3so6080997b3.2
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 15:26:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340362; x=1796945162;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fB3KJnvBvTDesC84FbKBL122V1FwbGdpCnpyURY29tU=;
        b=kpIfk3jH+lzv1xxTWUkogehaL9OM+NVxiZAyL2RCQvLvmsRSkKKAWklMpP48jGQ78R
         OdaSBnW3NObomt+l6w9csIPUtLR9a4zU4T3zB6dGyi+m1skTtVh+icJSDXEs4fVBUZG5
         Ims7wRIrbil9FUGTZKYKaurrrwFa5U2GuDGhVqGd3fNxhazj5mnatUKhGqOuD7kFshs5
         v1qUytEQk49pcZJ4tAURI/SyH7f8U7MO0Yl89iAFcL8wP8tgoObOax2Et6WPSWTLq/it
         +SZtt/v28krjIYwTq/zs78loDXzz15rjFti1WFgQ6M8tj/bKTrshlVtQr9+pjwBk4njG
         rEfw==
X-Forwarded-Encrypted: i=1; AL+hErEMBLm0UHEi5AqXkolx2Cv7hOiDb0bcBz/z3ntbrp7XT8KE637Bzyd1m2gJWiCV5CN9jAnf0Ppd2eHbfg==@lists.linux.dev
X-Gm-Message-State: APuU4Z98b5qcZD+PTiA0LyX+sAy7F315MHc5qeyCc7BURF0li3ocNVoi
	22XnwJsJ+eWBnxZri3CbOudWtXeUIjPOcq4KX4BttGjyL/xHqJpSwji1zH8XpFJ8JPEHcboAlbu
	ebAuC6rKz8sKFIsVmxgiYy7qIYfCtt5GVJ+EPmPpwnLvMFZgRejj3G9hXraS2cZc6bfyFZSeNSS
	iikGHgvsD2s3mWIJfyNvtP67wGj9No3Mhlv57mJBc=
X-Gm-Gg: AZFdTZceu5/b51vRkNiciWm9OoVPRbmRsSSAf60YJckz5NoRxQrQARM1E2qqKs2833k
	Gnp0b520d9kBl7jSxOl+sHlsk4cghQOr6K3zZrifOXIitOXlXBHD6qxVIbTQA/Li7fhUhw64V6O
	86QKljFBuZtybLkRjbDbx9tvlFMX3rsZLLLIT1KrGfIr6jnoctoo3TkFJ4Sx8q5Q2e3a+oijlV/
	hkE4UnV1NhXiZbnETM=
X-Received: by 2002:a05:690e:812:20b0:67c:7f7:206e with SMTP id 956f58d0204a3-67f724ae594mr95484d50.77.1796340361717;
        Thu, 03 Dec 2026 15:26:01 -0800 (PST)
X-Received: by 2002:a05:690e:812:20b0:67c:7f7:206e with SMTP id
 956f58d0204a3-67f724ae594mr95474d50.77.1796340361309; Thu, 03 Dec 2026
 15:26:01 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiri Vozar <jvozar@redhat.com>
Date: Fri, 4 Dec 2026 00:25:35 +0100
X-Gm-Features: Aa3M54qoswrcZWKDrWXP5oh93ZbtqQc3LJgb0C2e9q84kgh1gYZhNqwJNZLPE0s
Message-ID: <CAMgFczAf+kRMSxM3BLzFMquuhGhqxRbjWDP9DKiuNQaJrt0T2g@mail.gmail.com>
Subject: [REGRESSION] sched: 333238da9a19 makes 1-CPU TCP loopback ping-pong
 ~25% slower (lost wakeup preemption)
To: Vincent Guittot <vincent.guittot@linaro.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: p7_XRT3v5WYJ3yq0x6R1Lb-d6rHR2k_yP7pBgPhIIyQ_1796340362
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hi Vincent, Peter,

Commit 333238da9a19 ("sched: Update time before requeueing delayed
entities") makes TCP loopback ping-pong between two tasks that share a
CPU about 20-25% slower. Our performance CI found it in two places:
Fedora ELN 7.2-rc6 -> 7.3-rc5, and the RHEL 6.12 backport of the same
commit. Reverting only that commit removes the regression. Tracing
shows that the waker is no longer preempted on wakeup: it blocks in
read() instead, so every round trip needs two wakeups instead of one.

I don't think the commit is wrong; it computes the requeued entity's
lag correctly. Please tell me whether this is a known trade-off, or
whether the requeue placement should behave differently.

Setup
-----
- Machine: 2 x Intel Xeon 6740P, nosmt (96 CPUs), 2 NUMA nodes.
- Boot: isolcpus=nohz_full=rcu_nocbs=72,78,84,90.
- Benchmark: libmicro "pipe" TCP mode, two processes ("-x tcp -m mp")
  or two threads ("-m mt"), 1-byte messages:

    nice -n 19 numactl -m<node> -C 72,78,84,90 bench pipe -s 1 -x tcp -m mp

  Isolated CPUs are not load balanced, so both tasks end up on CPU 72.
  On a normal boot the tasks get spread over two CPUs and there is no
  difference.
- Sched features: defaults (DELAY_DEQUEUE, DELAY_ZERO, PLACE_LAG,
  RUN_TO_PARITY, PREEMPT_SHORT, NO_NEXT_BUDDY), base_slice 2.8ms.
- Preemption model (kernel default, no preempt= on the cmdline):
  lazy on 7.3, voluntary on RHEL 6.12.

Results
-------
usecs/op, median of 3 runs on the same host, lower is better (nice 0
gives the same split: 5794 vs 4514 for 7.3-rc5 rebuilt vs reverted):

                                     tcp     tcp     tcp    unix
  kernel                          2-proc   2-thr  1-task  2-proc
  7.2-rc6 (Fedora ELN)              4673    4504    2086    4570
  7.3-rc5 (Fedora ELN)              5838    5693    2104    3058
  7.3-rc5 rebuilt, unmodified       5723    5572    2073    3053
  7.3-rc5 rebuilt, commit reverted  4527    4379    2064    3382
  RHEL 6.12 without the backport    4978    4782    2393    3321
  RHEL 6.12 with the backport       6075    5744    2393    3241
  RHEL 6.12 rebuilt, unmodified     6057    5693    2403    3281
  RHEL 6.12 rebuilt, commit
    reverted                        4880    4732    2404    3255

  TCP 2-proc / 2-thr: +25% / +26% on ELN, +22% / +20% on RHEL.
  "commit reverted" = only 333238da9a19 reverted, same toolchain.

In 7.3 the update_curr() sits in enqueue_task_fair() ahead of the
ENQUEUE_DELAYED branch, since 68e37487810a ("sched/fair: Fix flat
hierarchy"). The "reverted" kernel moves it below the
requeue_delayed_entity() call, so it is skipped for delayed requeues
only.

What changes
------------
1. How the CPU changes hands. I counted sched_switch events from one
   ping-pong task to the other on CPU 72 during 2s of the 2-process
   test. R means the sender was preempted while still runnable; S
   means it blocked in read().

     kernel                      R (preempted)   S (blocked)
     6.12 without backport              96,407        97,169
     6.12 with backport                      7       184,512
     7.3-rc5, commit reverted          151,404       154,088
     7.3-rc5                               853       252,166

2. The wakeup decision. bpftrace on enqueue_task_fair() and
   wakeup_preempt_fair() for wakeups of the ping-pong peer on CPU 72,
   over a whole 2-process run at nice 19 (the CI setting):

                                   7.3-rc5 rebuilt   7.3-rc5 reverted
     wakee was sched_delayed               3.2%            72%
     wakeup set NEED_RESCHED_LAZY          0.5%          98.6%
     delayed wakee re-placed (lag->0)     99.9%           0.2%

My reading of the mechanism, for two equal-weight tasks A (running,
waker) and B (wakee):

- Without the commit, B has just blocked with a small negative lag, so
  it is delay-dequeued. A's reply wakes it from the loopback receive
  path, and requeue_delayed_entity() evaluates B's lag against a stale
  V, because A's runtime since it was picked is not yet accounted. B
  keeps its negative lag and its old vruntime and deadline.
  wakeup_preempt_fair() -> update_curr() then charges A and moves it
  past B, so A is no longer eligible. In a nice-0 trace of the
  reverted kernel, this update averaged 4.3us of vruntime against B's
  1.9us lead. pick_eevdf() returns B, and A is lazily preempted on
  return from write(). B replies before A reaches read(), so A never
  sleeps. That is one wakeup per round trip, and the pattern sustains
  itself.

- With the commit, V is current at the requeue. B's lag comes out
  >= 0, DELAY_ZERO clamps it to 0, and B is re-placed at V (equal to
  A's vruntime) with a fresh deadline, V + slice. That deadline is
  usually later than A's. When it isn't, A is still inside its
  RUN_TO_PARITY-protected slice. Either way A stays eligible and
  protected, so nothing preempts it. A carries on into read(), blocks,
  and has to be woken by B's reply. That is two wakeups per round
  trip. On the busy CPU that costs about +17% instructions and +27%
  cycles per switch, and +20-26% time/op for TCP. From then on every
  wakeup is a normal one, with the wakee placed at the waker's
  vruntime, so this pattern also sustains itself.

On both kernels the wakeup preempts exactly when A is past B after
the update. There are no exceptions in 6.0M traced nice-0 wakeups:

                                    7.3-rc5 rebuilt   7.3-rc5 reverted
  wakeups (nice 0, whole run)             3,424,085          2,579,611
  wakee was sched_delayed                     10.4%              72.2%
  delayed wakee re-placed (lag->0)            99.9%               0.2%
  preempted (A past B)                       17,229          2,523,946
  not preempted (A at or behind B)        3,406,741             55,622

The commit does not change that rule. It changes how often A ends up
past B, through the re-placement of the delayed wakee.

Unix-socket ping-pong is not hurt by this commit: on 7.3 it gets
about 10% faster (3382 -> 3053), and on RHEL 6.12 it is neutral.
Most of the -33% unix gain between 7.2 and 7.3 comes from other
changes. We have not worked out why the unix case reacts
differently.

Questions
---------
- Is this an expected consequence of computing the requeue lag
  correctly? Is the 1-CPU synchronous ping-pong case acceptable
  collateral?
- If not: should a delayed entity whose lag gets clamped to 0 on
  requeue keep its old deadline instead of getting a fresh one? Or
  should synchronous wakeups be handled differently here?

I can test patches on the same hardware, or rerun on a vanilla upstream
build if that helps.

#regzbot introduced: 333238da9a19

Thanks,
Jiri Vozar
Red Hat Kernel Performance QE
