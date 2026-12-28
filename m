Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485894;
	b=tE+pbM92zYhVVekhTXOZiMRAXutnsj0y97ggPfYqPYd74oS8fCYt77xi5x3zpStSxFcz
	 NuRdc53r43+JoPFtOVUQ8fzd3iV/PMRtxDrc/lV3/xkngQKc2svcbPyBEaJvCZsdhHQto
	 t7ZAbIx2BQk7BbIxGGsdmGDCIMwQlQkSz28o9gwbAF094m2J89In5VyWziRXoRzJiXViP
	 qef/6LqB5CirCYdvuobtJePktT+qFUwegyDzN4CUN5xn4aJUrlMEkAgM1zHMMMmK1e8Xg
	 CFoE0djsj3Eq4dDNfdZmowS786vLi9ZKJyh91T4ylWT2tcpYumNstr+17yKbonoP2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
	b=I3tY2JGu59a+4dp27LsdaUZNlplyNsdfIcHQmSZpHRs0a3XII+6LB1U24qldPblDuVNj
	 DNjr2mjD6UYmWJPYo+k0R/iZqc7KDEETI2W82aoFQMWqAB2UTkXGEchLyEPYQ/BCIgFU0
	 yHCB3b1R/fwL9ksZCKFTBmmrULrLxGwCkrmABP73zpLTvCU33+Tw2iK2l55zWIFbDASZ6
	 a3U2t8/CmLotW7X7yJeMnK2U/sf8qtvIwxMAvonNRfamA0rugA3PDhIBKrigAShMvbcW+
	 2HQAf4wttczMBGcIB8bhM3l30CDePTuFFt733C+KnPhiUftZtSrycTLLN5ca326Nt/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB10y9jI;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3AE606A335
	for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 19:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GB10y9jI
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71d96a19c28so1942802eaf.0
        for <regressions@lists.linux.dev>; Mon, 28 Dec 2026 11:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798485893; x=1799090693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=GB10y9jIcKNeORA+jHh0b2PHY/3fDsDWPrNP+LUhh0tnTZQhdF/9A8Y7tDJhTXhjTu
         0odpoWT05ew/nQcFaieSRBhZP6C7OSvsvwxwjFfOYViKgTo7kf0lSf+x62rSGgLHunud
         5tgR9CEz58KB59Ncb+27qttXkMFMoq+juI6OY0oxpDofjZg2LaKo7BKHqZyoJawG6x2E
         XW3LPuzcLFav5ts93si8T9ubM/fWxRYXf7qSwrcTYBVx1CD8+8i3bDipQ+eKZCJ8O+x1
         QgMSxHCNiYycLhwq+VWyWfs/qnd8c3Waw2qCUBAdAW9EtWj3sUqZYaxz7sQRAIDWZ5jc
         0jSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485893; x=1799090693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Z6rVbA7P1JHHhWqbtsGPm7nGxnSldOkleNuIXRlDng=;
        b=zX9YvvmGRCaC6TOR979TsC+MVzyqORDABhIAThjT/b073CekJLJvK3sFd65aP/eCiT
         HbHwPlTnQnv2DHDTaoBtDmUsRopZcp08wzASq7lYOs1nQiT5UPoGwSjwGlFuswj7rI9o
         mZnKDl8SNoFxO3g94De0dDkJc/kuyIQBf+oG3xfl75UtYef7qX9nOKKX2Tnh1uYIvH1c
         Lo3JpTDiMDlcDJTRaxuByDfkHqNAFaBFhZmThEowSsR33qi7O3O+j/n9VaRRHFyhFvqw
         0xFoHCfLYiC+VYemNMTmIawBJ0FKTA9v+QQjIH7AlF5hDktpJEacHlaw3YcK8uM/XRUY
         xaeg==
X-Forwarded-Encrypted: i=1; AL+hErGykHlj6OY9g9vc5y7jcPn0nEmTuYOj+FU3eIP8D+VBDtXfcXMnAU2M+mOvgxaJAzDSxIXpIjAkYfrrsA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFla0z1LAEYaA9jCzmvk2F3TLYUp/89jDu8S0MpL8r7gL01VX5L
	Fx95wAoqHU/ZBkN216pkHi2YClfsBBY5VuRh5YnQ6T3OphYEyonylMBT
X-Gm-Gg: AZFdTZcnM/BZP77/8MtZb80bj8qHY0UOPM5r7GhCddhb5QyeyefuPvuNs3VtULid4yl
	UJ4QIyefH4nKp7RM3gXuWsLYmsoq5OmUXtuvSmZZnf7v+CGALKaVuKDk/PoLkvA+tLnShJsI22r
	AJ9tf8QdMtBl05fTkE/m6NYV8PHorA79I0wpOHpg7kviDVtoeJZ/2LDHjVU79vMglkKYLNHAMqa
	MmDNW7aYI9kjKlQpCho0HtRwraXGQY6f/raGpfc+ZSBvVTqswmLwqUQr5w0MKbzkcXoPC33jJeM
	wlW1LbkGmbZqT0bMw7hTjHiWxleq7FgPtCuHUIWqRsWraiS4b5ef5LA5bOIK2G5NQTtsxvVHQxE
	jzWzn5ckmTR5Wss8WxAFhiQNx635eSy3q4ukleQEqb3/AsVIdOgEKuJxJFVgqO1EtOHYOgw3EQR
	80a+VFd/wIBWtJWFu7QPra4WLMIVS/IaQmcH5IEeTzDj+tWNaJlzXKT7tQ7LOPXqTG+cF5EVohE
	+0LmvY/zmr6Bnl/jcvjGf6K7lIzR1sZwGSYLXHI/ScZp0yzBe1M3OnsrqqvwG4QmH5ntaQ0I0Vz
	ElOc6p4tFjuZ/1OjZm2A8pvxp7/KVAAcNGc942pLg98AN60cYD102Hx48mhPqoNpVaKtBFxOdK2
	zkAJLhWB31ycTNvPDKQMPTQps5dCqTGYc1OI=
X-Received: by 2002:a05:6820:200e:b0:729:a8a:f38 with SMTP id 006d021491bc7-73ac515391bmr15208867eaf.32.1798485893331;
        Mon, 28 Dec 2026 11:24:53 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm27914152a34.4.2026.12.28.11.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:24:52 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: boris@bur.io
Cc: linux-btrfs@vger.kernel.org,
	regressions@lists.linux.dev,
	dsterba@suse.com,
	mason@kernel.org,
	fdmanana@suse.com,
	johannes.thumshirn@wdc.com,
	naohiro.aota@wdc.com,
	George Gaidarov <gdgaidarov+lkml@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] btrfs: zoned: remove used-up SYSTEM block groups again
Date: Mon, 28 Dec 2026 19:24:06 +0000
Message-ID: <20261228192407.618242-2-gdgaidarov+lkml@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
References: <20261228192407.618242-1-gdgaidarov+lkml@gmail.com>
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

Since commit cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space
earlier") a zoned filesystem collects SYSTEM block groups until the
sys_chunk_array of the super block is full (21 chunks with the single
profile, 15 with DUP or RAID1). The next one is used without being in
the array, and after a clean unmount the mount fails:

  BTRFS critical (device nullb1): unable to find chunk map for logical 21475065856 length 16384
  BTRFS error (device nullb1): failed to read chunk root

That commit keeps an unused SYSTEM block group in
btrfs_delete_unused_bgs() if the space info would have less than
system_space_target() without it. The target includes
bytes_zone_unusable. A zoned block group that was written to its end
and has no used bytes left is all zone_unusable, so its length is on
both sides of the comparison: it is kept unless the other SYSTEM block
groups have more than its length plus bytes_used free. A kept block
group leaves the unused list, and in normal operation nothing puts it
back (a scrub and the next mount do, with the same result). Every block
group that is allocated or removed writes a bit of the chunk tree, so
the SYSTEM block groups are used up one after the other and stay.

Never keep a block group that is all zone_unusable, it gives no head
room. Commit a8b70c7f8600b ("btrfs: zoned: don't skip block groups with
100% zone unusable") did the same for the other condition in this
function. For a block group with space left, take its own
zone_unusable bytes out of the target, they go away together with it.
Regular devices have no zone_unusable bytes and see no change.

Test on a zoned null_blk device (768 MiB, 4 MiB zones, single
profile): one 100 MiB file, then "btrfs balance start -d" 130 times.
SYSTEM block groups after 10, 20, 30 ... 130 balances:

  kernel             SYSTEM block groups   in sys_chunk_array   mount
  before the commit  1 1 1 ... 1 1         1                    ok
  with it, for-next  3 5 7 ... 26 29       21                   fails
  with this patch    1 1 1 ... 1 1         1                    ok

A filesystem that has collected SYSTEM block groups, but none beyond the
array, gets rid of them at the first mount with this patch.

Fixes: cd5e2d2f2ea2 ("btrfs: allocate additional SYSTEM space earlier")
CC: stable@vger.kernel.org # 7.4+
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
 fs/btrfs/block-group.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 3c8230e629f08..173bacaa001e4 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1649,8 +1649,9 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		    (block_group->ro && !(block_group->flags & BTRFS_BLOCK_GROUP_REMAPPED)) ||
 		    list_is_singular(&block_group->list) ||
 		    ((block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) &&
+		     block_group->zone_unusable < block_group->length &&
 		     space_info->total_bytes - block_group->length <
-		     system_space_target(space_info)) ||
+		     system_space_target(space_info) - block_group->zone_unusable) ||
 		    test_bit(BLOCK_GROUP_FLAG_FULLY_REMAPPED, &block_group->runtime_flags)) {
 			/*
 			 * We want to bail if we made new allocations or have
@@ -1667,7 +1668,10 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			 *
 			 * Also bail out if this is a system block group that
 			 * system_space_target() relies on to ensure head room for
-			 * mass deletion.
+			 * mass deletion. One that is all zone_unusable gives no
+			 * head room. For the others, their own zone_unusable
+			 * bytes go away with them, so they are not counted in
+			 * the target.
 			 */
 			trace_btrfs_skip_unused_block_group(block_group);
 			spin_unlock(&block_group->lock);
-- 
2.56.1

