Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626658;
	b=wc8uaR3FGQcI9CBEoE7e7D32gOAwGgaeuCNNVMpKax8YjRQLQZ0o6TdKYz4l/nvQSEM7
	 zXead4fxlbu8yLwMA5FsM2VBw8iFSeQrP/1UUYfzuD5JQILHHV76sbE17PDsMXEtwEFp3
	 /PdAPOCBEPH1ukHhS9d/UbjwQdjPiOODRG9k1igPSr9HxTO37DffXly4qpYjaL59oEsgE
	 z+Yut36BoreLs70zHqzgM/xxWoQWJhWsoZqOKDEhz1Uj8e6kZydEEMYUM748N/Xfu3GyE
	 LZYsHZK+1RpctGdBzfwMUegBi0HAYR1oSTNn9T63Z4opOzfcb1lNWdf6Ab1Vg2abR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626658;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YMfCXeLiLa/QEhmvnVNwFw9h65/4SimjxJXRPoRqWKk=;
	b=kxK7TOmYPrBWSFcZNBap3jwXx+yzeVu31y/FK4Y+gba+Pg/6oxNnDLKqIgC/fe1sXNQ1
	 C/od/eS63A3OuPX+KacPbKMYQSYbIZzmI0uvnurmpbYIDnLE4i7M7WuPQQa1Vxf4bqIPZ
	 O2fvcdB3RykNOPhuoz+yf7cltnvjcvzznV1IKAOdRrceBCQjc/HrUoM866Pv1yr7vXHvr
	 QjTR8hA5ng39g5J0XOYDwcOQFRDXjdYX/qG2V5twPl3bpxla9+BAL/96WDmh+mFf1HeM+
	 U7772DDZtWFa2MDwzygNStJIodQvIKwt7/g/qQBaiVB0fwlStKNXUWQnc2UtcAmcXIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sg09yh6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60F1606A31F;
	Wed, 30 Dec 2026 10:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sg09yh6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A5F1F000D9;
	Wed, 30 Dec 2026 10:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798626658;
	bh=YMfCXeLiLa/QEhmvnVNwFw9h65/4SimjxJXRPoRqWKk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Sg09yh6+H2c2Q1zPk94BVPCEgHil1TGnLUV+TKKkq5/CZ4tAkOFS7gWMhvUC7tSK1
	 EqCvvuSCxqSXjdetOLWtrkTJO/c2TF2O/e8/gxFvtPewM8OW629OQdUnAzxHQqx9iH
	 KMyE1NYWwHv0HBohxQh1SDwgqF9K6ZvccymiPojU=
Date: Wed, 30 Dec 2026 02:30:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: <linux-mm@kvack.org>, Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt
 <shakeel.butt@linux.dev>, Roman Gushchin <guroan@gmail.com>, Muchun Song
 <muchun.song@linux.dev>, regressions@lists.linux.dev, LKML
 <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-Id: <20261230023057.7c87a621dae0c664ae272de7@linux-foundation.org>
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

Converging!

1/3: I'd still prefer to restrict the 256kB change to charge
     caching, for the reasons mentioned earlier.  I also see that
     changing MEMCG_CHARGE_BATCH will alter the behaviour of
     bpf_proactive_reclaim().

2/3: lgtm

3/3: lgtm also.  I like that it also handles the limit writers and
     avoids the unbounded reclaim loop which I was concerned about.

     We can still exhaust the reclaim retries without ever
     acquiring percpu_charge_mutex, or before the queued workers have
     run.

     There's also the possibility that a charge initially fails at
     a child's limit and subsequently fails at an ancestor's limit. 
     We've set drained=true, so we never attempt to drain the
     ancestor's other descendants' stocks.

I'm looking at building on your 2/3 and 3/3 by unconditionally
performing one final drain scan immediately before the last counted
reclaim retry, bypassing percpu_charge_mutex, then waiting for the
outstanding drains with a timeout covering all CPUs.

I'll get something out shortly.

> Cc: stable

stable@...


