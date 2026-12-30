Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624781;
	b=ZeyNeOUuc5PxQdfV+hELUn9JVnsBMmOZQSO6d1hc1f0Cql9zVLpdVpXjJVVTFwR+4SWA
	 4qwo527HmG2Da0cLemt2NEo0LXxPAI6xYNApLW5hgimWWA9glIXhG/nPfpVPq4nid0O6e
	 dX7VhVnn/f56LBNmFQm1FUaqVEielfXjcgnM1iumGQA46IVLsgK5iuHQLv5jpC/JktO/Y
	 emjbMY7Vtw2zbO4vWGdH3mZ1zXgq903hIHjnueYPHkIuWFBtfVBfcWPzrKlEU56wizO69
	 ZEqidr8BjtNaJBpnAKKBNNpgeptItzeqo+17yZgKXiFYGGorqCaBwf6+iaoIMvCXGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624781;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
	b=N0XAh/SSSVlwRCI1G8b8vogvkm+iK1f6+9gmHVGFPma8g14HTQ1knMNn6tHWL+kaRvI8
	 oNG2Qgxj/hyPeJ2LhdNltd2juGN4CFRr5F4ffCpOy3Y3gyjj3BlvWbmi1oIV2c73Y34Yb
	 BNQ86PTuLT7GenfKuuSPBdew71VypinEhx+qJ7pGFJ1EvkqNoIzNAOMKy6NY6l25baJKE
	 bMClAfRJkqh4WVOua6kJXMB8P+wF1tj1sQ+9BPSpnCjiUmOj2d2D6jaKS0yG6PjtTFA97
	 z/mwg53Uirjt7wH0Qc2ZYyKinUiaGMdKV08eUnmnhg5ugkA3a66cbUpGIWt951sFEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B857606A6B0
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 09:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B857606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3177843f8f.0
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 01:59:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624779; x=1799229579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9YIkhJCqzOqUCthf/G0Jd+SncYQ1TlZZ1LqrafrtctM=;
        b=CvufdK2AgIrj4nd+i4IZ3vnQo/qPnpQyF7JYi8iv30G1y2CLfl28ClxFAHDOp8tuZf
         yxO+ixc1PaPCmvlCZ6kO/tPRhq5xRd3Ol1bfMYCBt49WSGwxRigWRcqNWlsc2sPkbXg4
         FzXCgnvGUmseHxxwva1wjnOPy/XmMP3CFnHR0ipHOhWuDec8oHDcSfmUNSUOf1s8Boio
         4kyJR4Yy1vZ7nx5iqAzIefidYyE++GAK4+PCsszz40ajnLJWTY40RvdLaRsS9qHCRv9X
         oimBTH/fHvmkhcgjNIzBulKowGspyf3lFOPQKludYGGuAdEkCNvR5yMr9e8tmT8HTZRv
         kgtg==
X-Forwarded-Encrypted: i=1; AL+hErHOHmMXl10iYheYohlufaGXapWyAze/aB4vWZvnd1HXT+vuYoS0GeYj/JDY57QkRdRHhxo8ojYx7gUe2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+vv8swERag2LC/yvXMRZQqZkEwdTDleXRN2j6y1cTzDuj5NZp
	ChGNvZv8JVBvyxd4SQhtP7CCeS5jaVbfe+J4Dlvu8HWF2yDNNioWpMVQh0c2ZQ==
X-Gm-Gg: AZFdTZcik7V+qoirx4QlIsq+VRrEDMCSXeYxSUzfwCx9qOBD7029SJwKjgLSNC5Z2vp
	h34vkPRnqXDUCG8wSqc4x9QI8aCj7iIf/6vbjYuwOAH0NY/VcJZzNsDJ8WmaFL91eBgEcx4T/VM
	hZ2qqPaI/Cxn8DP3ceBMWidWtsVX7t8VM9gsHQOzQm4gkI+8emtWx0nubFfJlPJYj3ibN1iK8Bo
	YD+pMR9SQeuG17TqFozNsxc98RNYATXH+LHGwOgs93DTtSlZsluv+E87s1TBXoUX3xgye67kZAV
	xhWPG3s5VNCjl4wPXcA/1sR7tdHgdpEzlan8+VPM35EgpwLncTUxK9HRLuXI68N8ydfIsKhpHns
	bBSHd5qNSA2L7Jjjl+lnvF+Ke7ohPcqXsYi/swm2I9Ckuzo1Yaq/6zO9GuTawbHspg+2/JDsXPa
	C5nzkrHuqv+Cq6qflih4F3vuNdjLBke7HbQKFy3moEdRaJM1Zem+u5l9k2MkPsQAyAMHYimna6T
	ONpzpqH1kgZHsRZlMm5UBFOXghzrc6/nm4LzwwsfdWjn+MY9By/B9JAfy+FPPX1FyDIGfsa0CGf
	pgUkgH7rzRfzxp0ZdGNkBoYpJvVm+L4FByKmc5FJgK8iT6I6zdS24FvuFFEkD92g
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr417947115e9.26.1798624779514;
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:39 -0800 (PST)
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
Subject: [PATCH 3/3] memcg: do not skip draining completely on contention
Date: Wed, 30 Dec 2026 10:59:27 +0100
Message-ID: <20261230095927.237372-3-mhocko@kernel.org>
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

since 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining
code") drain_all_stock bails out if there is other caller trying to do
the same. try_charge_memcg and other callers will not try to drain more
than once. If the initial run bailed early while contending caller
ran under an unrelated hierarchy we end up reclaiming or even OOMing
while there are pcp cached charges still lingering.

Fix this by returing early returin from drain_all_stock so that callers
can decide to retry later on.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Fixes: 6d3d6aa22af3 ("mm: memcontrol: remove synchronous stock draining code")
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/memcontrol-v1.c |  3 +--
 mm/memcontrol-v1.h |  2 +-
 mm/memcontrol.c    | 16 ++++++++--------
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..332b3ea6c99f 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1457,8 +1457,7 @@ static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..98ad73ed298e 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -18,7 +18,7 @@
 	     iter != NULL;				\
 	     iter = mem_cgroup_iter(root, iter, NULL))
 
-void drain_all_stock(struct mem_cgroup *root_memcg);
+bool drain_all_stock(struct mem_cgroup *root_memcg);
 
 int memory_stat_show(struct seq_file *m, void *v);
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 9b568475fc9c..51f6aed05df0 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2408,14 +2408,15 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
+ * Returns false if bailed out due to contention.
  */
-void drain_all_stock(struct mem_cgroup *root_memcg)
+bool drain_all_stock(struct mem_cgroup *root_memcg)
 {
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
 	if (!mutex_trylock(&percpu_charge_mutex))
-		return;
+		return false;
 	/*
 	 * Notify other cpus that system-wide "drain" is running
 	 * We do not care about races with the cpu hotplug because cpu down
@@ -2452,6 +2453,8 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	}
 	migrate_enable();
 	mutex_unlock(&percpu_charge_mutex);
+
+	return true;
 }
 
 static int memcg_hotplug_cpu_dead(unsigned int cpu)
@@ -2906,8 +2909,7 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 	if (mem_cgroup_margin(mem_over_limit) >= nr_pages)
 		goto retry;
 
-	if (!drained) {
-		drain_all_stock(mem_over_limit);
+	if (!drained && drain_all_stock(mem_over_limit)) {
 		drained = true;
 		goto retry;
 	}
@@ -5056,8 +5058,7 @@ static ssize_t memory_high_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
@@ -5114,8 +5115,7 @@ static ssize_t memory_max_write(struct kernfs_open_file *of,
 		if (memcg_is_dying(memcg))
 			break;
 
-		if (!drained) {
-			drain_all_stock(memcg);
+		if (!drained && drain_all_stock(memcg)) {
 			drained = true;
 			continue;
 		}
-- 
2.98.0

