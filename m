Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680828;
	b=BR/xZ4kMoz7Z6NrllME7YNF2YC4bKOa9EqYQVtkinCMRtd/PRlM+tLqFDD5DLwEGpNpL
	 fleuPfv/ZSoG6aOx2I/MTu+L6QxpaV15XlCNZy5N9xAFAwbamHdCbI/Arz9o9T+HGb8Gp
	 SZ0P7N7+/DItjupeP+pZqGC4627BxTMYHPnobwiEBB/xM+YQL29U/BjBcSMgfsfrkuJ5/
	 QBUDsy0cjmuDR9M1Ur8z+DMD5OgHgGh6QIbhCruhj/KpRLVgjOWsvqPUjC5MELzgtt1oP
	 ECssaGFL3ue2NPiMRUyMWNjs07HeRgxHIAHEh6FV9t5GVIljoxk6fzK5/Yve20xrfCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qas2eE+Spi3YsXP6WIf/U3UkxRAyKSRIS0eGi5XaX/U=;
	b=ciQDhoBLv7OklSrg3ojBUYUtbUbTAsZHHBdPpWcOxETBToTR4kZ3ownDzS/Zli2jIVLZ
	 N3yjWV43u+gFr+LVaTimHr+6Ooo/RU6R93f5KLUR9Dx0vSwTKYg1Z4mN9pYTKHTkBPUJl
	 g9RVq06wVjlxO4ythZesYa03LqTUz7CMsroaVjfBNXfAOgW1Aqs4aK5pLS9zV87U/fjFC
	 u2i5WHnTW49Y4W/WqqAR5tgicqUHQ7zeEik/dooLo0pEweDgm5qFABvyQ29HpOJvIS25F
	 KLfdKWbLpgRCx4AlWYuQmXJwg5eOW+obc+alJbRUmjUTyBa8iu+41HfjRh1l9gpXS0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EfYPhPTS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FC5606A31F;
	Thu, 31 Dec 2026 01:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EfYPhPTS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F0931F000DA;
	Thu, 31 Dec 2026 01:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798680827;
	bh=Qas2eE+Spi3YsXP6WIf/U3UkxRAyKSRIS0eGi5XaX/U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EfYPhPTSwnQojnEoNxyh3vIzaBEWObTQ8U+EtL5ZW+pudIrJ+bI4pbTbjVUBPIDNf
	 eSAFYLolYtaIoLyICn++W7YvHfhaga8zahsYsP+AwW0ETXXytjpEUkfIY5ji7uYFrp
	 hvlQeOFdlaDgGllZKdLx6eNX3rEpf8v9xF5mFIa4=
Date: Wed, 30 Dec 2026 17:33:46 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: <linux-mm@kvack.org>, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Roman Gushchin <guroan@gmail.com>, Muchun Song
 <muchun.song@linux.dev>, regressions@lists.linux.dev, LKML
 <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-Id: <20261230173346.7dbb7f2a18f90f268d453bdb@linux-foundation.org>
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:

> From: Michal Hocko <mhocko@suse.com>
> 
> Robert has noticed that their arm64 systems with many cpus cache
> excessively and this is especially noticeable with smaller memcgs. This
> causes a bigger discrepancies between memory.current and memory.stat as
> well as cause early OOMs.
> 
> There is no specific reason to cache 64 pages. This turned out to work
> quite well on typical 4kB page size systems. With 64kB pages this is 4MB
> which is a lot even for systems with moderate number of CPUs.
> 
> Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
> current 256kB size so there is no difference on 4kB page size systems.
> Long term we likely want to make this more dynamic.

Some testing results.

The series addresses Robert's report.  Heavy and broad stress testing
didn't turn up any surprises so the code is robust.


There are a few minor issues which required weird source-level delay
injections to demonstrate - they're robustness concerns under extreme
load, not described here.

The remaining issues:

1: When a reader polled memory.stat while other tasks updated a
   cgroup, flushes rose from about 10/s to 160/s because "memcg: make
   MEMCG_CHARGE_BATCH page size aware" reduced the statistics threshold
   from 64 pages to four.  The extra flushes cost time, while making
   some small allocations visible in memory.stat sooner.

2: When BPF proactive reclaim was called with 32 MiB of ext4 file
   cache present, one call reclaimed 113 pages before the series and 57
   with it.  The first patch reduced its nominal per-call limit from 64
   pages to four.  Users seeking the earlier amount of reclaim may need
   more calls.

3: When a task faulted in 16 MiB with memory.high=8M and
   memory.max=50M on a 64 KiB-page guest, median completion time rose
   from 8.07 s to 68.00 s with all three patches.  The smaller charge
   batch caused much more frequent high-limit handling.  With
   memory.high=max, the same allocation took about 14 ms on both
   kernels.

1: and 2: are caused by the global nature of the MEMCG_CHARGE_BATCH
charge and are fixed by the split approach in
https://lore.kernel.org/20261229123532.bd718769c9f2c443fb01e0f7@linux-foundation.org

3: is a serious regression, partially caused by that global nature -
~40% of the slowdown is attributable to this.

The remaining slowdown occurs because reducing the charge batch from 64
pages to four causes much more frequent calls to
__mem_cgroup_handle_over_high() on return to userspace.

calculate_high_delay() scales the delay in proportion to the number of
pages charged.  However, the two-second upper limit on that delay is
applied independently to each sleep.  Once the cgroup is sufficiently
far over memory.high, a task can sleep for two seconds every four pages
instead of every 64 pages.

I made some modifications to this series

- Patch 1 was altered to constrain the MEMCG_CHARGE_BATCH change to
  just consume_stock(), refill_stock() and try_charge_memcg().  This
  fixes 1:, 2: and 40% of 3:.

- A new patch 4 fixes the remaining 60% of 3:.

I'll send those 4 out now.
