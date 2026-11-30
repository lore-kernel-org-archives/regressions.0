Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048174;
	b=18rhjKd9ePtyKbPhfVPxm+DQ8iV1ton0HdIkICF1gPdvyFETyf+2Vmc4qzFBCryq8NgA
	 GZ2hIXVsjg7Nrc1oKP3rLuvUHk7IemE7uhVR8EsOPTEcuM+hkLypmn6sgBlv1gWnIkUfk
	 iXRVCyVdR+tuUn8aHJhG9XKaXClCfBB+XVZw9vI80qC/9Ewpvpgx7Flxx1E4Ydp42N24l
	 sM+LPt+7BZJWAG8o7Y+zqRuCX+h16fGqq9QnCwQKXncRVpQxAzkSNV5G1lm9SYoIbqiUk
	 jtIyCK7uMG67YP0Q34j2BmFSPIionIshBBz1/Lh4svtxwyMKJT1xbRsvrQw5PKhiLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048174;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=w5JpH/Uk8xdjdlixTU2h6qvqF3wUUbO4X4WTzlanac4=;
	b=zMFcoRAHQr3tczxF22pYDmQwH+hb1XIkhS/VBeZhvs/r8OkLDsq7So+MCo1ZwyE/kTrE
	 Qk3ogJX3d8MA+zhbOjUlzFH7P1YvbP8to9Nu9DWNwPMCFcoZH5hgSszqv+LL8vD4cINoF
	 7weN2dIFi3XMjISaJKVDuUP9f5dAigwzgUR3Cub+DNeawrhxLw8V4Sdeqs8NUIHDmp911
	 ihldkCzfOoivx6dq5dDoaq3A1TzIi/FWc0ting+hx1IxGwxuQi7+NcoxVOcok8fMlrrAy
	 8XEbYp5qdpnXmfXiu7OKlf0mqpgME0qbyVn30YyiE8Dl71RBogtycd4TtkbdLwpU6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=f3vDGhle;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46C8606A329
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 14:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46C8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=f3vDGhle
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C56C5A8426;
	Mon, 30 Nov 2026 14:16:06 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id B406B6000F;
	Mon, 30 Nov 2026 14:16:04 +0000 (UTC)
Date: Mon, 30 Nov 2026 09:16:03 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
Cc: Martin King <martin3kx@gmail.com>, Peter Zijlstra
 <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Thorsten
 Leemhuis <regressions@leemhuis.info>, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-rt-users@vger.kernel.org
Subject: Re: [PATCH] sched/rt: push a queued task when its priority is
 boosted
Message-ID: <20261130091603.51ee966b@gandalf.local.home>
In-Reply-To: <179526068763.97100.12205093734161349836@gmail.com>
References: <CAEB5A_91hob8ddOhW=PrO1=O7GrFmSxY3r1-_Ard6x8KHHuJGA@mail.gmail.com>
	<20260814183652.611e7ecf@gandalf.local.home>
	<6db9c47f-a1f8-49dd-9e80-f9014d75f9e8@leemhuis.info>
	<20260903092037.5b739980@gandalf.local.home>
	<20261015061915.126442-1-chaosheng.qu.linux@gmail.com>
	<20261015084615.05957ae3@gandalf.local.home>
	<179526068763.97100.12205093734161349836@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7ndbo71er68wnhbz7n6f3gtsc9tsk5ye
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: B406B6000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18JJXlJP/WgbXYwOgNswq3RsSqcmMWPXpk=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=w5JpH/Uk8xdjdlixTU2h6qvqF3wUUbO4X4WTzlanac4=; b=f3vDGhlewVAkcMaP3zEvYTbyxJGi5CvzWPj+/vj54DhpfE2GYCgTkv/JJIc/ciEOVykVa6vqvpz7hGgxhPIprfDiuKkspt3PO4+UBIsnrmUoBCG91gw0MkVVaedEj3zaAyynNI3sSskwd01I6R9zBj06SnSrZa03QPRp8/PzNdE=
X-HE-Tag: 1796048164-847616
X-HE-Meta: U2FsdGVkX1+pc8zMrTBI9j4aXw5fgKIv/qW42SevGtDApl6ofpKg8Mbyl9VXc/uuqEem2IwrBRkWIMnXz5OpctfvRMu0qg713zF0yQ3FgSoY7Lz3D2gibB3rhImjAAdPQ4BktfcfcXFpKT7tFLqoezwA3M47KNuxT9T0HTVHGC95bWgwX3+Cf1nUF2GvgU680FXG5Hv1A9kK13j1t+/Uq7C7k5VEiu4HOKaLMmX1VHMDs4S+tG6Ntu8BTBnzJTpAkUmkbUeC42kHDibgfLAEtxDAXjycLv8EQJciJ32MtPjxpHnzq5QDvV0qnZLUmcdFQwUl7QsVXtinvbrMErEhdkaIPP4OQIp5

On Sat, 21 Nov 2026 19:31:27 +0800
Chaosheng Qu <chaosheng.qu.linux@gmail.com> wrote:

> diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
> index 85303add7..db93bfff7 100644
> --- a/kernel/sched/rt.c
> +++ b/kernel/sched/rt.c
> @@ -2499,6 +2499,19 @@ prio_changed_rt(struct rq *rq, struct task_struct *p, u64 oldprio)
>  		 */
>  		if (p->prio < rq->donor->prio)
>  			resched_curr(rq);
> +
> +		/*
> +		 * A (PI) boost can make @p the highest priority
> +		 * pushable task on this rq while it still cannot run
> +		 * here, because the running task is of equal or higher
> +		 * priority. If @p's affinity excludes the CPUs that
> +		 * become idle, the pull side cannot pick it and it may
> +		 * stay queued until the current task schedules out.
> +		 * Trigger a push for the new priority.
> +		 */
> +		if (oldprio > p->prio && p->nr_cpus_allowed > 1 &&
> +		    p->prio >= rq->donor->prio)
> +			rt_queue_push_tasks(rq);
>  	}
>  }

Nit, it should be an if/else statement:

	if (p->prio < rq->donor->prio) {
		resched_curr(rq);
	} else if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
		/*
		 * The task priority increased but not more than the
		 * current running task. There may be other CPUs that this
		 * task can now run on. Let's check for that.
		 */
		rt_queue_push_tasks(rq);
	}

-- Steve
