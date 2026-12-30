Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624781;
	b=eEY+g+jQDbs6oG7GyPgT+tg5Kz4YQ9/v4vCfupwH+nLLQVL6TCu7pmJyLT/Hw7np5wkC
	 NlUcktPOIPPnNfh76gldJGGZ85ujsbxk3ZxZTo8yDxyBUsbW0px1JzKDO9y3IL2CtdLH4
	 PxGQKLVSR1c2+JBDf6+goBNriJxzVcajp6gGzJdN6huq6BXh+Ql4KQVx58ogur0yeR6i2
	 sRHq/X9ggHz8zs9Z88N55FSzwSlBApRHEpC7Xk5MYJIi2yVZUHAtWfTlwYWDJxs90Q/Vn
	 zwSqmUrQ5taOLSfpMILGCWRpP9mDyM1yJLpKA5d5i4eIKIG59S5sBfF9kkFlBfwzOPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624781;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
	b=GCWYqRLoh7XSq4BJn5z+gEjfLZybBxXKBkTDS650QpZ4yYeyvmM9TNWlqXKXyBXZSGYr
	 syuAcspUOKxC59RSLs1Yb9WGYwUla1h8teY5l6atSDzg/d17zblNa/mzjOm0AwPcZUx6J
	 E/h+zNTv4yQGm//xnYJHvsYXqi99F0srUDiBeBHsPf2nbdXzX5KvdBlvtNBGI+98/yt5Q
	 j2+wXzoFi++qaf1335TTNKXzeT82TQNW+gvFwCORkdl/36e+NEkTyUFRwAJzNefJTaKq1
	 6ztX5T+Qatgr625ThDbZq6QZuAiiRRE4O8DrinRgpTSIarDKFnn1BTTVxFPf1VhyVGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE5C606A69C
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 09:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE5C606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso5075050f8f.3
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 01:59:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOjb5XVR+ZvdTZZ5ppTVF6UqPqMnA60NBkw35rPF+sw=;
        b=C4XVLmS7X87r8pC/VoY/ODDsshl0j0oqOA7yp9aY0g4+JUC2EhA0Rgjt9cZaLtg1vy
         n9utZ1A+wXSTZPKH3pSGE95o1NEl05tL1UlqHzmFIezycNdZ/NTi2QNM3SEw2nxsOG2R
         hkQxQXRNBdv2/ImpVc9SD1kNs7j3heT0m7m8EoGhnl3HCoOKj/vZfwbsdMsDHGfXYfw/
         5l/0NnPLPEvkdiApw6R+UrQpzArIGfkYw/LN37dNhOFxoyEEZvTv82H3wBTJQ03vaLp2
         HcGc0uqvPBXH3hDsA7iQhHKQSpDk9jfr8acB894jpUCZ7Lig8ESmEnHhA2Q6QKj/rflp
         /SOg==
X-Forwarded-Encrypted: i=1; AL+hErGSXu3TB6+aD0dZBa3byK2D7nmojgIPQliWA9o2JE//xqOFrPuy7KYMhS5yaWnrvLaLr3HRbTrVAaCGKw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFN4pRzohrgBcXaDQewyB1zYaEaRkuYRcQVaSziDCJIoN2mshiD
	/fjFBF8exbjLHg3a1yuT0Z+dq/RiJyOjy8ttsq/i1BqFJXnkd1rK7YJ3
X-Gm-Gg: AZFdTZfE2W6DVtUgrzEyvD7izU+chxd/NpTxdCdFLVRpiBNviN3013l5mLR2LaLhUZ2
	ItZlKxHCEzj811E2g9KWJF3JBIV0o6qOdVaS4s9VidDrQQ0M9cyhT8PuCg55l/KgXYi8xfClXNp
	JXkfSY4oigVhwi/MEetULPhXXI7vAIOPcwXByV9hWSJj/xgHLTkCddyC5fSUJsVmql/Zk0gJZrE
	HnVJ2etdaUbrWr+YkL0wy/1YnG4VX9Hq5tk6JO4emWMZKp9+hNhw141bSJx3zisEUAwBNugyF/6
	aQFC4ozCS6RAexDGCDrXQYDc3gIW9nz/zO02b/lfgt3K5LB59goBAgIUco18lBUhinN+T49COd4
	roX4vBSLp+2pOKZVRh/MOm9uTpovKIm4wcX01PsXbyeleeIEAxTpM9cWKc2KeZN/IqxnjLbndte
	egyvZtsRgWcjyTiOuPyPPwkOUgLoR6grBalDTMzPdo/tdcJOgw9NzgM4iHl55gYm1qxrI0/9c/2
	+feUHcmJIGfFahndBiLXDF2SqeyqfPetX7TgV2BhWMt9+MAsXShR99q1x4FaezaKQ9Hq+a5MkjU
	B6OqTjUlXAYrBhYoriPqVsdec7iU97xD343AwGsg9Geehwvp8imrRO1BN+vsxKIi
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr402291665e9.6.1798624778414;
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:38 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 2/3] memcg: make memcg_wq WQ_MEM_RECLAIM
Date: Wed, 30 Dec 2026 10:59:26 +0100
Message-ID: <20261230095927.237372-2-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Michal Hocko <mhocko@suse.com>

memcg_wq is used to drain pcp cache charges. This is called also from
the charge path which is a deep callpath of memory allocation and we
are going to wait that draining work so we shouldn't go through a system
wide WQ but rather use WQ_MEM_RECLAIM to avoid any dependencies.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 7e6406805f3b..9b568475fc9c 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6028,7 +6028,7 @@ int __init mem_cgroup_init(void)
 	cpuhp_setup_state_nocalls(CPUHP_MM_MEMCQ_DEAD, "mm/memctrl:dead", NULL,
 				  memcg_hotplug_cpu_dead);
 
-	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU, 0);
+	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU|WQ_MEM_RECLAIM, 0);
 	WARN_ON(!memcg_wq);
 
 	for_each_possible_cpu(cpu) {
-- 
2.98.0

