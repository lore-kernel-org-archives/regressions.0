Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657359;
	b=QY4Ki51XUqo4IdvBvQOE1wZQJm/G7/AKsr0F98Ysy6StvAGXyouNjXyQc8ul6vsqYLbf
	 HnJb72Sz0w8GhuMTgrgyk8c0WrG+xIrT6b/xFvTHRaD6oJ6LVMgFcqKYAiBBwlnsmEYC6
	 s331wtAVdSY/L4yNN9hg9Y/JU6SHoE1yMrNRt5Kgw4NUMbHlPrJKmPayOrGUHyZLA5IiC
	 qYAjDyIGNOE97GpRd5IS059BmWj7j6SZNbIgH4CTKFtVsGLKisqLicif9MWlc0zQA/Jvl
	 bePFZXJLL4pTZ1az/mCdxiQmNZCi6nm94Je4Lm/MEu2uPBf26lkROPNnBwGMECnBHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=kiLAOmELYG+B1AoT87iNsEFx4GCz9Uma8Rc1ZmS6D4Y=;
	b=TmGW9VpxjkTEpmbgW3PzQlLrVZfWco52ni0z6DVAm/0vC87FXbYo7MJ5udF+0SUcijCb
	 OcpFIt4rm7nAn+4tlMffVuG3pp8yMzKhcqROUTn6WEacE14Ry6fDxAbCS/QZfpDzoRvcF
	 7qGviVRDyNSsJpiIIfn5SIisZN8BbiWbjfEl+1duEyM7dYKunI+fz5+agsUaXjkl/EcRl
	 STn80R6PyMRfCIXGVtK8hwHkrjxIzyGvkzs3tDx8GhBpB2av9uIrfqcv2jgXkIR1Lo0O8
	 43ogEj+ipIm4+g4ZQYu1y2IPB/O1YdEnxZprufOuQnlXf+esZ9u/k4UBTpQgoc3CPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rws0QyNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F563606A31F;
	Wed, 30 Dec 2026 19:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rws0QyNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83281F000DB;
	Wed, 30 Dec 2026 19:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657359;
	bh=kiLAOmELYG+B1AoT87iNsEFx4GCz9Uma8Rc1ZmS6D4Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Rws0QyNIx6A2Qh+j4cjj6mYd6t5TUqVA9UM82fYbD0rO9BCgVNJKNqjspRMPEaVau
	 mjAPphI+tcCKJRnC5fnC5548dM6AZKn3IrbfIuJEOjKve29khpBreIQe2GCa5TsumA
	 FHzJng9Iex9+fANXtOI4026f3PlMgjBri1wl+o8gKa84HnAZSHBKxwTw+K8BCrqtc7
	 JT5kXr4bSy/SxLHNHr+tVRf8wo4iYKylvBjbbN4Klf+5qIyOj3NYTyhWI0baU5SZ/5
	 PFikI+9v9EplGnrvMdhETnSTdUJkjyvJAbIa3w3qL9TaQyvnXUAHeprmkD6eyymmqo
	 PzAGgzh3ZvZHA==
From: Roman Gushchin <roman@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,  linux-mm@kvack.org,  Robert
 Kolchmeyer <rkolchmeyer@google.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Shakeel Butt <shakeel.butt@linux.dev>,  Roman
 Gushchin <guroan@gmail.com>,  Muchun Song <muchun.song@linux.dev>,
  regressions@lists.linux.dev,  LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
In-Reply-To: <azUDW5FXYgqZIZiS@tiehlicka> (Michal Hocko's message of "Wed, 30
	Dec 2026 14:12:59 +0100")
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
	<20261230095927.237372-1-mhocko@kernel.org>
	<20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
	<azUDW5FXYgqZIZiS@tiehlicka>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Wed, 30 Dec 2026 19:02:38 +0000
Message-ID: <7ia4h5fu3835.fsf@castle.c.googlers.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Michal Hocko <mhocko@suse.com> writes:

> On Wed 30-12-26 02:30:57, Andrew Morton wrote:
>> On Wed, 30 Dec 2026 10:59:25 +0100 Michal Hocko <mhocko@kernel.org> wrote:
>> 
>> > From: Michal Hocko <mhocko@suse.com>
>> > 
>> > Robert has noticed that their arm64 systems with many cpus cache
>> > excessively and this is especially noticeable with smaller memcgs. This
>> > causes a bigger discrepancies between memory.current and memory.stat as
>> > well as cause early OOMs.
>> > 
>> > There is no specific reason to cache 64 pages. This turned out to work
>> > quite well on typical 4kB page size systems. With 64kB pages this is 4MB
>> > which is a lot even for systems with moderate number of CPUs.
>> > 
>> > Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
>> > current 256kB size so there is no difference on 4kB page size systems.
>> > Long term we likely want to make this more dynamic.
>> 
>> Converging!
>> 
>> 1/3: I'd still prefer to restrict the 256kB change to charge
>>      caching, for the reasons mentioned earlier.  I also see that
>>      changing MEMCG_CHARGE_BATCH will alter the behaviour of
>>      bpf_proactive_reclaim().
>
> Dunno, it feels we are adding more arbitrary scaling for different
> usecases which will be harder to reason about in the future. Especially
> when this is not backed by any real life data. My general take is that
> whoever uses MEMCG_CHARGE_BATCH is basing their heuristics to scale with
> batching. So they should stay in sync.
>
> What do you think Johannes, Shakeel, Roman?

I'd redefine MEMCG_CHARGE_BATCH to be the same size on arm64 as x86_64,
as I initially suggested. Andrew's approach is fine too, but having
different granularity for charge and stats IMO makes things more
complicated.

MEMCG_CHARGE_BATCH being the same size in bytes on all platforms just
makes sense IMO.

Thanks!
