Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346003;
	b=bkebmE6JXtDuRW2JSBtRlUuHm0c7BMmX5c0N3ZDGwJmPBz5GkK13EhF/q4GoiukX1byB
	 lfSnBU16u0KWDmAaoBoTpbj9TPOcJTL4csbIP9qMby4MVPWtbQ/RZYnSiX4h54tF8w2JZ
	 r6u4aXRTmxzAYpUY61/6d3EZ2LngCD/MJlhJlnvcOTjuM38xK543TkAXQccF3SI9ufxMH
	 COkPYMaicTbT/+lhHFar9Bo4AHI78yTJI+Ay3hqfRYn+K/XitBjM/CHuLnomjHI3CnkKq
	 SaPHXVUfxCz0dpbDockRzFS+lEHRMfhRRMjaPgaF4LD7cUyujHtdkq0S+2+p5unkkpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
	b=kMpCkAL2nlVzAg2ulj6uy3zI9Gf6uh//bD0vV91O20+dkp/p+ieOBDOJlWu5UoP7Mcdz
	 JS4DfPcD/38XjPtonwB+anoIblVOdjBc1HkgrkZNpQdEc/fASHwBsWlj9Ie6bE/u3XUn5
	 eZDmFuroCtnpRcsPdxvUARiXPIzmiwH9EfAKhD902VRD6YaLkaYkqJuL5pBisbw0StK2c
	 9sPcsA3pA2lGaQacjLeGCtBRNFQIdMWXUdiQZtDsDG1Wy65qvByoVaU9BlYGs1VELANWz
	 IOb7SWFLnWhp0T4q+NxUnTwvUdTJQN4sK+IYCY4KP+106Ei2YVN8U79NHFYeZZhtU5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP6+FRwy;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96A6606A31F
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 04:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C96A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP6+FRwy
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so4314416b3a.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 20:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346002; x=1798950802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=IP6+FRwy/P/VhkPju2zmBj3dP5PI5H2SOmBouhnONdwajaPYkhCZKdg0F76jTr+VyR
         rEfIxkmcY4dKXkGebrEmSRUWveVcO6DtZTbXS7dArXz/gTcQ1j4uCf3j71nYpy5yufgC
         NXFfitbawuV5uzrW6hujV7ZPwWt0ln6MMuytciXyg5TxT+FsCR6twMN673TtA78brczo
         Oqv8KvZknvdPhZcP+Lddykkx6unFU8Cww57/yxhevqpQJS6NrhPxkJc9EgHNLOeKRpej
         J0usJ/EwU0vEu1lgIYyb1nDTRTstOUzAUnma/km6rstaZ0jvUsLPAlFV8BwaxkHmRb35
         uAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346002; x=1798950802;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yePxMKfr5oTZ3jt1wnl/ARWAUNAduMFioaRssdmz6tU=;
        b=zrXQyiQetFAjPO2lrznsP/P0aAC6GkHVOP2J17EwZjutgikap1KXxBBDSOFD9uI1jF
         pBbb2Vsf6PKnl3eH7EsizUnDyuSW2aVp0P0/ChW5+wmMt4dAt43P9CAtpqt7xGMh5IeZ
         rQOeqi2gfUJjP34ThY7iG8ydxm9ug2z33HIiF414PW5kgEmwBerBvoCzd17GA2Jf1k9g
         eXjNCT1Mrfx4CJDtdFz9y5j2DyS7m/zaUFyThh5CKhQdA8wmSdIiCdaxqpMb4T9WYC12
         G3pFG0RZ/erJM+r/lX58MUg2F6cV5w9VknYY/w5hU7WYMtGMoYvkV0+vkATNHE0gjwIv
         gsUw==
X-Forwarded-Encrypted: i=1; AL+hErFqQKLGzVoQjn3As8fn4zgYw1zRmeoF/WT4jrBPk+eElH4t6+H3+gs+4QJYkYGLFytRgpSEeMYb1kYPzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWnfKb56XVIYhZcEqUh3xBjKGuIYBpPQlb5cVlFWn4fbRRBvYz
	JKZUSiXFI/5XCGt0x/szDHvAphjZqjynihpdJvh4lgapMbH1B4mFmfmL
X-Gm-Gg: AZFdTZd29wYRp2E2t905l77924XcmBPFrlaSmeMSh1e70pRtEsUZ6PsDLfmdXtGsPTx
	JTcZ3+3bFmDphkcBXvZXUGizzA+b2b6a1QiHdre52YxnLkQiX2ydnLMPRnq733O/4hyOcZmzgtK
	/LQ29Prm1Er+OfhGdFQVEzj7BQPY4sCYZY45kt0KRzcnA4wcmowkCGPsx0+eYeGdU42s1lX7kdM
	jWgaQtb7vVzShWUv/SzoEUoBYAuirzXcih0TJM1tAS/3vTqgoJrQrCm4wXxs+i6QruRuWjNZOPA
	24vbWPH8M34KKIQQ+gJ/KHKKx135XgnH1+BB2LG2AIB7Ml49AKEvQdbvZeVZkj6mVm46dPaeqOz
	kypU7ULz7ys85RStso9RdKDIf/tr3/6TYcppK96NaZnMgFZXxGvU/WsGR2kXTJ4UXJqTgZ8Alyy
	Ew2vRgBJBy6pBJtaVQaFlML8CLgI80c6/D7Ad1196oNgY0uzth1NIUEE4M/n+VKYUlugueaCq+7
	lagzy19e2qgT5Wo3t4LKYCJ8AlGkehG7oKhMKzlcW5IhJdHq9Qa6jlwmwEGSDu/LKew+MXIy4k/
	7P8mIYcyYKnUu30jxvzTHhT/Vt+eVXQvU61c47suvvE/5wEpgvAGb2hylP2WIYs=
X-Received: by 2002:a17:90b:4b89:b0:3b9:6402:1e5d with SMTP id 98e67ed59e1d1-3bbbb49da5fmr14259066a91.34.1798346001996;
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
Received: from [127.0.1.1] ([116.231.106.91])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db38120sm24958702a91.3.2026.12.26.20.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:33:21 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Martin King <martin3kx@gmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, David Fisk <lord.xidious@gmail.com>, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, linux-rt-users@vger.kernel.org
Subject: [PATCH v2] sched/rt: push a queued task when its priority is boosted
Date: Sun, 27 Dec 2026 12:28:48 +0800
Message-ID: <1798345728.74227.127490358758355@gmail.com>
In-Reply-To: <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
References: <CAEB5A_91hob8ddOhW=PrO1=O7GrFmSxY3r1-_Ard6x8KHHuJGA@mail.gmail.com> <20260814183652.611e7ecf@gandalf.local.home> <6db9c47f-a1f8-49dd-9e80-f9014d75f9e8@leemhuis.info> <20260903092037.5b739980@gandalf.local.home> <20261015061915.126442-1-chaosheng.qu.linux@gmail.com> <20261015084615.05957ae3@gandalf.local.home> <179526068763.97100.12205093734161349836@gmail.com> <20261124120829.53F8ppqc@linutronix.de> <1795844918.22303.56574936672463@163.com> <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

A PI boost can make a queued task the highest-priority RT task while it
still cannot run on its own rq. prio_changed_rt() only calls resched_curr()
in that case, so the task waits for the current task to schedule out.

The pull side may not rescue it: pull_rt_task() only picks a task whose
affinity includes the pulling CPU. With RT_PUSH_IPI off, a task whose mask
excludes the idle CPUs can wait behind the hog.

Queue a push when the priority of a queued, non-current RT task goes up.
Refresh its pushable entry first, since it still carries the priority from
enqueue time. push_rt_task() then decides whether a target exists.

Tested-by: David Fisk <lord.xidious@gmail.com>
Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
v2:
- re-add the pushable entry at the new priority before queuing the push; the
  stale priority could make pick_next_pushable_task() return another task and
  kept highest_prio.next from showing the boosted task (Sebastian)
- queue the push only when the boosted task still cannot run locally
- add David's Tested-by for the November 28 version

 kernel/sched/rt.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..c61cf34544e9 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2510,8 +2510,18 @@ prio_changed_rt(struct rq *rq, struct task_struct *p, u64 oldprio)
 		 * greater than the current running task
 		 * then reschedule.
 		 */
-		if (p->prio < rq->donor->prio)
+		if (p->prio < rq->donor->prio) {
 			resched_curr(rq);
+		} else if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
+			/*
+			 * The task's priority increased, but it still
+			 * cannot run here. It may be able to run on
+			 * another CPU now, so refresh its pushable
+			 * entry and ask for a push.
+			 */
+			enqueue_pushable_task(rq, p);
+			rt_queue_push_tasks(rq);
+		}
 	}
 }
 
-- 
2.43.0


