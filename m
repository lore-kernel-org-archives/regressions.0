Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439368;
	b=xlaYC6rcr8CC+7NHiUfteIfHoFnPxWHypYoic+n4PPWO3eHaM5wJDuND52gO/yZtT6G0
	 ZUvbOsMkod11KldCAYd4i8W1fWVHrOSjhNyJhK+u6ssT05HvPST7MyqaDCv+/ot25Cn2y
	 w6NSGhsVXkfNMUGOkFie14Hr2ByXXh+lk8VIDcLeJV0CIbVz4kbZYd/rAXIXzNQcpXxqG
	 S62udJ6UJNk41ybh+YL3HSRQdha34LLSJ4Nf0KaQQZzrNrB1ZVsh/del8u8MeGNh5Ca0D
	 wyDDydILZqivMhmyUPBP1K9KP/AHgprgOG5FQRDENnknAdH17WYsgMz0JKtf4jWzRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XFa8mHNfW/QU+OXdsvpqpMN2uZJ9/uvyQYKJ0oHwajU=;
	b=CLhHJb9CgB7u6QZ0nW4EKNXCLl3RnnRY+MJwoLOPSluvdnGLGc7+f8bZmyXgchumVhx2
	 USKwPAeICBO9K+CYdUdRHWj7hqme7Ep2SZW+NH/pNpafyd40zikebSZ34dHpO+Z5lS2tN
	 S0kNlukR0VSvkas5Y9NL/Uf+AGGWbCPMy3VqGQrJv932Z++lwia1gJtC4p3iIn95t5Vb7
	 aAvz4axs5nIsI/HRp6dCYD2E8D6GQhYTO11aY2K3iY4BdKL+UiwjjcaDO016v8ctO6Mpe
	 Ck34yiOjoMr/8HCwuAX9jkPWUjgwrKlOa30msHd9ZhvfZlDqy2d4uJUx5aFP6maqapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0VBNaM/l";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F277606A322
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 02:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F277606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VBNaM/l
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so3628266c88.0
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 18:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796439367; x=1797044167; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XFa8mHNfW/QU+OXdsvpqpMN2uZJ9/uvyQYKJ0oHwajU=;
        b=0VBNaM/lp0uu9k0IDzy9IKrnRCHqJtO0EQL8cvUTcXSAkvbdnz/KaVpKtonckHTG34
         FTXNuH86U47Y4h//XAgMO1pjev3hRF7/k5OAE4XWvQ1KDoZSzz/IhCPasyNGepJwvAGI
         J7pBOssWQKIeTzl1xwemLPGfhlBo0d0TgbnlrOXi47UaMEL1aHSOmQBSeaOisJIZK/p6
         knnFGTtgY2l2Vo+wB6MWAwu7amkV17IgiUUOdE7jWRvyo6ggFvwk2dmx9FXQEaEsjYVS
         5EJptX91aimzXIy3aaq2nBwkQmFb+1W4rtOSiFKvVOxvSPLwyiNst+f3/ucOrmKSbbDR
         DBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439367; x=1797044167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFa8mHNfW/QU+OXdsvpqpMN2uZJ9/uvyQYKJ0oHwajU=;
        b=E/iTus5RVI9dMok7Pccz2qhZK5gpdOj30JFfXiiGrm1ke5oWx1oiIOpFQ5gcMObumA
         lSVyCWRvDwS32W0ELHW4gp18hXi34PHATiLoEbzFrKFcFq6VHyk1p7/HvAdWzeA+oHry
         svdKTCJSjOpKpkhTxrGQXT+k7CqTXUMsk318pK4UXJ2itMxXn3mubPFKXXoC4dTtdXKH
         hcaNl+d1yalvzl2YX33r/rP+z6RrpZiZOV+JynvR77u8iD97K6vzk3GHuCqF4f22xBVo
         6MZFgyyCxkMHwjEa3ffrwdvDtRxWq/hSaEIge0fh85vNuTZPOq063oKZFZ3QPPsIqr9C
         hcxg==
X-Forwarded-Encrypted: i=1; AL+hErGLA4MxWTNB9m9EMpXttb/LbY8QGHE+SIYva7ZVqLdf+aOo4LKbuZij7qyJvCCOgsCtpoxdYBYUL0nsLQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+RzkOupUrO4mucQhwDzSpA/uARZCfLSxw7IsYS7I0WyQ0sk5AD
	QUZ/dn/D26ypxGXkEi2GlSVVz7NA/zHeF4kPiUo1BY5XWv1SeRzD2RANlFX34uuoiPNs
X-Gm-Gg: AZFdTZfSlWSFDx7y+XJaVUbHPgshrlI9ihGlaHexPJr9hAoiwjMc2tkMG8vQHYunC8R
	4e208bQwxjeYTiAPPyzKaADEWmfZeHbQDRc0AIkn0+QO5sFke5KSCoT/ioe6o5f1jefYuj3W99j
	K8rjLn04lxOMmOT5colhWQfTd503CjoE0B0FCMZQZewZ/sQfXeniloUe/NHh+CibAcgq6ZQwt1x
	FaquVCbVxe9ViJGDqQDMRlvgsYGHSU/b91KFPwwGsBThUJatLYpyQWQis0jVllVXQ2dqynAYOLq
	0GwWUFZtpz0X7hMVampOiFUcKSRA67NBJ7qWxDdbGHylLeujoKJuMbhLLS77wHqwHASuQcCimPC
	e/zRXqBmXCsj62hcKKiVNtgeRrEgDBkjKHYAIZ7/dvGz4zOZP+xLdRX+WqGoQkT2h5vtVeeij0K
	Jd6vS89SHaeWRGX0ek0Wh1AcvnnqauLzH/htrwH5Ngneh5te9UCJG8lfa8H7RTy+L8pH3n797wC
	not4RhGc7zwE4JM3Xg8XwEhcom+WHhghSPpjhAze1kkJNP6b5r2Excktp5eE6TfhHUkLwqER7zd
	e7LNaR/JVPsvHye4wf5b1v/csben1jLGMtdpdaHVPqC8gkdCElHqodFOXukaauVUNck7
X-Received: by 2002:a05:693c:820a:b0:387:48ee:da5 with SMTP id 5a478bee46e88-38752173a51mr4152791eec.34.1796439367186;
        Fri, 04 Dec 2026 18:56:07 -0800 (PST)
Received: from cachyos-x8664 ([179.182.114.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm13276390eec.8.2026.12.04.18.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:56:06 -0800 (PST)
From: Rogerio Lucas <rogeriolucas@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Christian Koenig <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>
Cc: Rogerio Lucas <rogeriolucas@gmail.com>,
	Huang Rui <ray.huang@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] Revert "drm/ttm/pool: Try harder for beneficial orders"
Date: Fri,  4 Dec 2026 23:44:57 -0300
Message-ID: <20261205024457.1581691-2-rogeriolucas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205024457.1581691-1-rogeriolucas@gmail.com>
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.

With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
beneficial order no longer fails fast when compaction cannot form a
block. It enters direct reclaim and the reclaim/compaction retry loops,
for every chunk of every new BO.

amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
system memory. On a Radeon 610M with fragmented memory, the compositor
enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
cursor and window switching stall. Seen on distribution kernels, with
kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
gnome-shell cgroup spending up to 514 ms of each second stalled on
memory with its main thread running in reclaim and compaction rather
than blocked.

With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
with the TTM flags took 12 ms at the median and up to 321 ms with this
commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
page in 128 attempts.

Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
Cc: stable@vger.kernel.org # v7.3+
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Cc: Huang Rui <ray.huang@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: dri-devel@lists.freedesktop.org
Cc: amd-gfx@lists.freedesktop.org
Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 1bf37023..48a7d5b6 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
 	if (order && beneficial_order && order != beneficial_order)
 		gfp_flags &= ~__GFP_RECLAIM;
 
-	if (beneficial_order && order == beneficial_order) {
-		gfp_flags &= ~__GFP_NORETRY;
-		gfp_flags |= __GFP_RETRY_MAYFAIL;
-	}
-
 	if (!ttm_pool_uses_dma_alloc(pool)) {
 		p = alloc_pages_node(pool->nid, gfp_flags, order);
 		if (p) {
-- 
2.56.1

