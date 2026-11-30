Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010700;
	b=5TzroC4x29xxAAQIQt/rdEREAY44RCjj1YllGUqWGPn+2MQbe9qA8zYHOqkyUpY+xcpd
	 5DGr//C9gH1OgkMAg1si6pd21Stf9dPIDrlsengzkCqAbGYs6joJt4nQ+faWB6Dw+4QDJ
	 a4rm5yUK411afDDgmuktwzcDnDZAgCrOySwvV1ai1ucaM0dgXBO0cooj0WhiuQVJ5iTNk
	 R43Y4XumfnfsSyeP92JTwMd6KpKn//GQbgsHnUx5k7FdJ3Huseoy6lleqO0gq3o9Pt3Fa
	 hDyMXWbBfqH0e8q/5rIJzXEiTZFMDSQbklzVsEKUvVZnp+q1x4kH2y2a4zQTHwsMjMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
	b=T/uFFDdGRbrTB2oH/QdblQqOgXqe46xJwrp080cf0L6gM67Kuof5G4V7KvnDSacCqR1p
	 LBGnm+jkTLvhwopFZxuOPZOqvqMbPmXnhWzD5YyIU8nHw5R+KCU0xWqGCxJBqsY0rGA4G
	 /vlTtgPgCNYa79rgUGmtThyWOzxMUVc1eo03jndxvnPs5pMaKku0YvHQZvXehUWlUfcui
	 CZRVrDhvbHOhE9+1WxvTVjodSLPhnb/l9cDCfrk/32umXqaVGI7sj4UOdzt59ZsrQcy2d
	 Lu7F9/dp7jxq0vZpfszEDRs3FrQVWxHSmkMcgEK96N6LgkqWtTP/ylgQbi2SFMXtYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zy+rfYDR;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFFC606A325
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 03:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFFC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Zy+rfYDR
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a070755c8cso4668847b3a.0
        for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 19:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796010699; x=1796615499; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
        b=Zy+rfYDRsHZT9dgrzUoTl1P8UJqoLhbheVrZ2yGzXuPZfWiUDLBCfWjlf7pwr7Hwe7
         6n7dR11pEhwucXDhWdc72C8Lh3cyg5w5pLp9WfLc0zpM+ldEsbArGgvbS5DD9PaLEBZJ
         emmBkP3BL76waHQ6UM50Ce4iaeg4CDEOup1B3uGVhk4x3FQn7/ShsS+wNJWqbTpeHS0N
         LDR1bKg3TpZV8g1Z3LlkiPqknNOfid7gs8/uiD6WacRexgC/7qviEOsN9Lgfg45bp6HW
         AJQwPhAxmcnQUIz40SlEJH9zLYWRc4wTundBWoR7nsu7e3rlO+jWxB6VeSo5AekY60UO
         94KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010699; x=1796615499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaWVJx9kji66tRmbwmLIvZxHgbX83uOpE0cjbnsQUcw=;
        b=Avwg1jBVI/fv033fAewCoknZ4V9I/ia82ZvSgJn8cRBvfEckRRES6a8c9w8DKtJGpN
         anDE9Of0xDJ9n+LfKlW/ZQcV6sfzsv8RTA1eut84NqvRLxnTREB+F/ybM5EDxXIk2Psq
         FeirJcytPAEzLheCK9d13pOMfGcU1MwnGWmIl/n+aScrSfQcTCRYC4jsupvW20U8cYP+
         QDtUpYGgWcGGRAkdd8w4IJUyQ67wWxK6aYyuL2QRgqRJN2q967L8eLEDhxM1FWGw7RE/
         Htupy9uDlJ860pC9iR3qtJ+HTLGoH1SLRzvOIW1eDp7eG2ZiU9kD0i7J1oWgGE1+HYyd
         4Zsg==
X-Forwarded-Encrypted: i=1; AL+hErE5hEGpnfVb6145kWcKbt5IgZNkYoUAc1d1KGQ4CiOngt3/Buqwitqla6JYejHg1SGfhcCP3HGN3FhkHA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+hESsx2EDvotNlFwL/D3D9yJLaYWKzjPKGb6EIGosQMKz9FW1w
	IAXeOOyAjo/JnVYQMbQ4qnns5LZbgUdmJKKqAF6csWhmPBdcv1PGtnp+xBMJLCJ46fk=
X-Gm-Gg: AZFdTZcXzx9u+O+oEZ2X9zbSKVOQR6oxHcxeEX4UMIHpcgh3U1c3BpluUGqDOw526qn
	zLUyUzfP7hxp0IE+S7hiQ9QXNra5UEo+QYWcZLVjBgLk6uP+vlvE3mR3/hXNz6PLlFWB0psuia2
	AHHatV20MBEwsvc9N41sczsjBFfhaL9SEgQ4gj1spMx2ZCwmH/YR6AIRYiwE6WztOl5JYwLI+a7
	eV4ooNAs7y+hEuYhzJN4Wn3IR97plNeUO9hOIDGdpPV+HFwyhrlgFkUCrRMJLZkj0x8cmTDae83
	kMkVzuV0E3V47pHIHiDLqvl7hr9KKJPLKUmxFJsSfE6P+dXS4NUeaSVfJvgySnDJWdcYGnc2qnC
	Zds5dmhiseMHoC4yY/GiiUjyFmwBAKInXNB068mbGvOJMgg5tnn4sGlG+bAQT7dBvuERseV79iR
	B55ZjdpPtnwZTeSam/SXwBLMgqfIkiwmT7KKkbf9R/yXhy/DxoJRRH48QWJ5PR/yYIDo8n23veB
	2hazg3ytOg28ONAC1TE/rWB+C5Z4PSW+BqPQJvTshCG2xjp7teknsNx6BuSCYB+sLWUaLLTbyN5
	9HcZAp7ZIpWHFPjS6vKP7g3Z6RgDb+7i62bje9o6mUQKIG8F7w==
X-Received: by 2002:a05:6a21:a97:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-4014cf529f1mr34164048637.62.1796010699057;
        Sun, 29 Nov 2026 19:51:39 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.96])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm14253910a12.27.2026.11.29.19.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:51:38 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: stable <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Muchun Song <muchun.song@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>,
	"Oscar Salvador (SUSE)" <osalvador@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 6.12.y 6.18.y] mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback
Date: Mon, 30 Nov 2026 11:51:30 +0800
Message-ID: <20261130035130.2441486-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <2026-11-28-1-daily-reply-0008@kernel.org>
References: <2026-11-28-1-daily-reply-0008@kernel.org>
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

[ Upstream commit c7bde43f6daf70e05a64fbca7efdf6fa93e057dc ]

vmemmap_restore_pte() rebuilds restored vmemmap pages from a tail-page
template derived from compound_head().  This is wrong when the current PTE
already maps a page whose contents are not tail-page metadata.

In the rollback path of vmemmap_remap_free(), the first restored PTE is
backed by vmemmap_head and contains head-page metadata.  Reconstructing
that page from a tail-page template overwrites the head-page state and
corrupts the restored vmemmap page.

Fix this by copying the full page from the page currently mapped by the
PTE.  Also pass vmemmap_tail to the rollback walk so only PTEs backed by
the shared tail page are restored, while the head PTE remains mapped to
vmemmap_head.  Add VM_WARN_ON_ONCE() checks for unexpected cases.

[ backport to 6.12.y and 6.18.y: Neither tree has vmemmap_get_tail()
  from commit 622026e87c40 ("mm/hugetlb: remove fake head pages"), so
  vmemmap_tail and vmemmap_head are the same page in both.  Copying the
  page currently mapped by each PTE would plant a fake head page at the
  start of every restored tail page, and comparing against vmemmap_tail
  would never skip the head PTE.  Instead pass vmemmap_head to the
  rollback walk so vmemmap_restore_pte() skips its first PTE, and keep
  the existing tail-page template for the rest.  The VM_WARN_ON_ONCE()
  checks are dropped because boot-time gigantic pages run HVO before
  their tail struct pages past the first vmemmap page are initialized,
  so PageTail() is not set on them yet. ]

Link: https://lore.kernel.org/20260525025213.2229628-1-songmuchun@bytedance.com
Fixes: c0b495b91a47 ("mm/hugetlb: refactor code around vmemmap_walk")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Acked-by: Kiryl Shutsemau <kas@kernel.org>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
Applies on top of the reverts of 4b7920465ee8 in 6.12.y and d73f79d1a2c2
in 6.18.y.

 mm/hugetlb_vmemmap.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 1394c13c1516..cc813ace1cf2 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -235,6 +235,14 @@ static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	struct page *page;
 	struct page *from, *to;
 
+	/*
+	 * On rollback, the first PTE maps the head page to @vmemmap_head, a
+	 * copy of the original head page.  Keep that mapping and restore only
+	 * the tail PTEs.
+	 */
+	if (walk->vmemmap_head && !walk->nr_walked)
+		return;
+
 	page = list_first_entry(walk->vmemmap_pages, struct page, lru);
 	list_del(&page->lru);
 
@@ -324,6 +332,7 @@ static int vmemmap_remap_free(unsigned long start, unsigned long end,
 	 */
 	walk = (struct vmemmap_remap_walk) {
 		.remap_pte	= vmemmap_restore_pte,
+		.vmemmap_head	= vmemmap_head,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= 0,
 	};

base-commit: 1c4b910d87fa5fa5ec787909eda8601d72b367e5
-- 
2.54.0

