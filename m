Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480562;
	b=YkVjOdYkjOQHeQAXOzJ6Y+9SAmd6G5qmdQ4oCmjIN+VrzFeJTP9e2XWyLZWHbjKHNmaR
	 d6eXeZGhWyqMvCei0OLvvRFCO+clYqeD1kcPKCN/id9CsVGAwt5wFLQm1Kx3dOZ2A9U7Y
	 OFEKPDDZ9aRGPghPzbYhg90xNwXpzVt0V/6gM5IwOL3UACLDkVoXT/uV5LU+6esi4Jqn6
	 tSFP5ALYQQpY+zNbpgVHcoataYzJJWv6l8Xz32Doc10JTN13F5qOa1p0DPE9hB1YCoSWx
	 XWGKTa5URn8iGagIBRapV6xBT+bhK50Go3IxdQ1vkxL3y2e4hzHAja6J+eycdKAzmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
	b=DkuJKOEBhQ6Ml8m3ybGbagqlNfAYO9qXj3qvLSMBX3TZsVDy4wRm0uNr08J24kvcI7bl
	 C5WjdA2Y4o64hfGRV2MNF7h4AvaHQNeI5LEBPhx8oB/ZW5BQ2TvZFMa2TJ9GsEt7rKhnF
	 q4TrP89u7NW6WUyl28TAMULGFNapFNNMQrGSU2Qw3FyiSCzMurC+YHInjhPRZMWpl7z/5
	 o7IX3QBl2dUpXmFd+gYiuFfBv2HGz0BE+UOIyvToQ8rnUgOJsjtkf1o78OiBPHvJVTk1Y
	 40p0Wy/ksu96+EYs2qfsbh8KECzBTICJEFpXh1FPRYh7Rmqpf3URNAs8EIQEAPTSl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pyFo+PaE;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5739B606A335
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 17:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5739B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rkolchmeyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pyFo+PaE
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c04a487203so11763010c88.1
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 09:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798480561; x=1799085361; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=pyFo+PaEdLP1seAN3BQT6nD3gxoAy9CLFA+HmcGod7uPWoEaT1FtyG9UfLsdQVmkxy
         nC/qQfu4fFydYyd2SEL5xQYqqmoE8X1utfoTWDWB/yycJj6dl/3Bu1fGi6m8xEhzSW6B
         hY0W3mhTStilBe/YZr0ZM96AoLBXYQgke6/eStYGiNH+WHqqwV0NRezDAtJeHCCpppw6
         lw5m5EQNW0H65cbW1o/PTf+jJM9BX14/lffmeqtMORc1I9exnmLz+sNpAtK4nTRSFtQo
         C+niX4MsCKkAlwWfnR5oPI5FsjNNtK/RM/p5CN8GfewXi6r/xE+jXUhL01WOCznqrjFQ
         Tc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480561; x=1799085361;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4roHs3tpdcEQM10WLsDNjuTnvM23Bbw8hhUPEIs3o8=;
        b=qcNRnORNLQfa4XtJv2i/klwayUQ6sRkItNx9pRsZXL+dOqCRJUZsPpma9mZYjN+2/X
         yoyIfcBoHAOwYVoCtxhcmq/ApaSBCVi3QvCACnDpX01w7mzvMi1FI5xTKGpFWiwsp9uh
         qyZMuG9sToBMDl8xGcEq/GVNOW47Q6dDPUq51TBs0kW8HpE3f6PB37pVPTmKrExjjvIu
         eQpwiuDxoGsv0PtPKQ27/f2DvuZUwaYsuNSNUXo4Yfa3TZccp2Sb64qXF5cX8zgkQ8tc
         +uekzVcmPYKYMyUBW1mXxIk/RTVtpAi8qEOogxrrBizvIYGNOu3kvNGYekmI83fNIQT8
         O4RQ==
X-Forwarded-Encrypted: i=1; AL+hErFi8e5d5flND2BffW6/hlNtbm0PBsQiAfAYCrMUAK/qjvZzjzRkjQ7MOOCRXS/cBGGCfwBdLFyYtOMewg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhwBiDxzomOY+MnUFbRd7JUq4WY486HfKuJAtcybYA3Xv2+oSu
	NQZ7PI1nmCemD+N00hEnrcOCKHrJSDzM87UYPM7RW55DexgTE9npcMnSCkkaAce0Vcay70DySCc
	OBe1RJGhwDOzRFCtqkhB0Hy4a
X-Received: from dlbqw4-n1.prod.google.com ([2002:a05:701a:8144:10b0:1b6:208d:e939])
 (user=rkolchmeyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:29c:10b0:1b7:8073:c168 with SMTP id a92af1059eb24-1c9b6883c87mr19429317c88.6.1798480561107;
 Mon, 28 Dec 2026 09:56:01 -0800 (PST)
Date: Mon, 28 Dec 2026 09:54:40 -0800
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228175443.1531068-1-rkolchmeyer@google.com>
Subject: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
From: Robert Kolchmeyer <rkolchmeyer@google.com>
To: linux-mm@kvack.org, cgroups@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	regressions@lists.linux.dev, Robert Kolchmeyer <rkolchmeyer@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

We hit a regression after upgrading high-CPU 64K page systems from 6.12 to
6.18 (also observed on 7.0), pointing to commit f735eebe55f8 ("memcg:
multi-memcg percpu charge cache").

Environment & workload
----------------------
- High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
- Standard Kubernetes containers under cgroup v2 with small memory limits

Before / after observations (6.12 vs. 6.18)
-------------------------------------------
1. Higher memory.current without a matching change in memory.stat:
   On identical hardware and workloads, system containers reported a mean
   memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
   memory.stat remained unchanged.

2. OOM kills on small-limit containers:
   - In production, a container with memory.max=50M was OOM-killed on ~96% of
     nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
   - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
     container with memory.max=50M was OOM-killed while actual memory usage
     was ~29 MiB.

Reproducer
----------
On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
memory.stat stays near actual usage.

Workaround
----------
Setting NR_MEMCG_STOCK back to 1 on 64K page kernels (restoring pre-6.16
behavior) eliminated the production OOM kills and brought memory.current
reporting back in line with 6.12. We're currently carrying this change in our
kernels to avoid this regression.

Happy to provide any additional details if helpful.

Thanks,
Robert

#regzbot introduced: f735eebe55f8
