Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438786;
	b=XuYqYbbaPZ4GeUiJKS5ZVh8jXpyFLv/2QP+Lfh28Ho2Tlte0iIsihfXv0bunX170CkZF
	 u4spRgbjZa8IHgz1Yv5FiCn9rzyKOjNq0tQvOplW8XUHi+UrjAJh/2/EjwqepMQrLsbCM
	 t57lkveo6En5psUVjTSnrM2WkIPWESXUCkVPWn2I6UzIM01YJgc5Kl0sKNuLk7qSfnIwA
	 kq7cmX4do5syW/iuOnQeiI+RXN5BBTdPZ1MiGUfllZ1akqh0WkNJhLhF0uXi9+eWYd84w
	 /8dHUuBbRODqz30vonhiAwoodcUGgJZ9txtC8kR081gcNj9C/2vIznk64QKMgYGvS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tJeM1LDKpteSy7COT2AjMXymZHOIzsPPf5LLQNpuR5c=;
	b=SyHzgd1Geofg4mwwTsg2lpWSpMRmZ5GdTz+dmFE9wWaVpyFzJcErtPweTllcRimij57D
	 Hr+FbZvTXTDOey+Gqlcquz5NAjPgggIR6p4awhFUPEdTj6XZxvXljLcUHPvPmMfpHFP0L
	 GZoYYDpUmWuaIwfgvOI7F78cj2lLQxpiG9+PkSY8xL3hjsK8TD+FZF8pglDiB/r3vSPRG
	 QNc11UmTIxu8UvA6iLZWpdDHSN7ugq/U/bLG/w0m/E+sYSu1CieE/B/GKbrhnQ6YyDTzB
	 xKROMHZtegUR3RmJlVRmzzESdpWT+xAmuBiq68X2hfL+zVu3Vwhbf3mTp/8OwHJJd6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXd2T12Q;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD5B606A322
	for <regressions@lists.linux.dev>; Sat,  5 Dec 2026 02:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD5B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXd2T12Q
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so2601092eec.1
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 18:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438785; x=1797043585; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJeM1LDKpteSy7COT2AjMXymZHOIzsPPf5LLQNpuR5c=;
        b=EXd2T12QZ5X0pOFVBYQj2Z/jy9Pe8/h1wx3wuPgVEHBTi4336OnJoSbhwhPyUE9RiS
         CK7xuTuMkkPsL8dmIpGTpfTSI4ebHUqRnej2MC07sMho4RGwcCqC9bq2nOhWXkWWUep0
         og6s8seqhBErrGY2C5nbdBHxTGwa51n9+85UsMxyEpRN75mToWHbhfUJdAarGb8IIQL7
         1EHTG+J/7b3g1JaBxd53CUKyjYak35aBb3k78whYz/KVUVvdDtisbVxzPQ3lyToQ2y6a
         gimzC2RnYb0N0Mx4y7+JKbjMJNs2VZ1G6uKOFHrKawNWEu/fjXPktEW4IIKRlRQYVovL
         80HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438785; x=1797043585;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJeM1LDKpteSy7COT2AjMXymZHOIzsPPf5LLQNpuR5c=;
        b=gfnT/BdRU6tGC7Dqq64Xq6QJlVrXh1xlwfBWT4rmZ/W4TRuPzWKuYdnDJ43QC9eF5w
         PLoY2IceeSrlJaq3T3N5AXy1xsKODRUKr9LQhvQaI3QEBRkHKxrL47pI66mf9vLu3NTg
         irssv6/YMBt4V9h09Wz7/4BOOsaYYqo8y+6ReiS2gSxVeQR6KwQTnC8rQFQE0iBcxHGP
         RB81W3RX33+c0sDMgBUcCUBDZ4gJTF9i30yGQe/A+V30vDMWUkeLEmiv/EXXXDAhz3nh
         J3+O1H+KNubJoz38qSGZ8FqpYRfvdf8BtuhhiIi6Eva0reFnZRaw0I6JTv8B9xupfeZX
         RIRA==
X-Forwarded-Encrypted: i=1; AL+hErEPwF9VvLTB5bkcF430zGhQQTdYVDxzE2JZFzIJ0o2HzvH0YBB/jzbuKhmkk3Dchtw09BJQHXVps6cfQQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyj8AmdFQk8pvz7CeqF5v42aGgCl9hqd+CjtMmrjfDZAGT+RUV
	zZlQYwW9uiDyNyXt/tAtnVi30xjvAr0xJc+sONttEoS7rl1Qa3TZUB/oCn4I80Uxk7J4
X-Gm-Gg: AZFdTZdblqqsl+Fgszc8aehL5cZo66OkL+AcJvZ7Sw0iV9q0owUpBVyDXJU5cWPqxtw
	09eHiHQdqXNLIwsCSEwrtKHGKeOppL/HbTiYZcAYZ3T/j3/RO4by65nt0huX4TGgt8sh/WqRGgU
	tE0Gfj9WVe5xSjjtwd1GtWbJXnTzxwgey4i0xyISlyLcRnFtyyQqYGUfaetENiylVRu940L9ahi
	sBjod9VOjh13TU2/TW6zrXU3tc8BzF1Aa8Dql/wmib88T6km+zJrysR22qjOF62khAiHhXvW/YW
	bjEz99uXtTU4hOb+lSN2mu+UBryLwAFZ3ce+NBuueQlSkLXPQ7qsrjaxwtZnzJTWPJgC3wIqsob
	7oXkS7v2d42rJm8eXOd318ckhPOT8XKusAqhM4ubItWq0PwvES7wJuoViyAV+/ag0vl1hqCTTa9
	lBhrdSQ+0+hVNSLGBjR+HyAd+hRnGe091FMDLGlkLxldWLuY+9V3mD2aacs0Jo662j4fuNF3nvT
	Hz0LbeXNdG5WGh4db9gaSOtmv19hYS3f6HWbLBfRFAur50bqE6uBYBYqmVoCUn/DnTPtRaMWpa7
	wLEdIlHSpQDoPs67FXYNLDsQS+cJsmZon04DtA+Q3bux5BHcZuwXK8dl7ah/eZYZXAghrw==
X-Received: by 2002:a05:7301:1a:b0:386:959c:11ac with SMTP id 5a478bee46e88-387520b1bb3mr3749622eec.6.1796438784734;
        Fri, 04 Dec 2026 18:46:24 -0800 (PST)
Received: from cachyos-x8664 ([179.182.114.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm13276390eec.8.2026.12.04.18.46.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:46:24 -0800 (PST)
From: Rogerio Lucas <rogeriolucas@gmail.com>
To: Natalie Vock <nat@pixelcluster.dev>,
	Arun Pravin <arunpravin.paneerselvam@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Christian Koenig <christian.koenig@amd.com>
Cc: Huang Rui <ray.huang@amd.com>,
	Matthew Auld <matthew.auld@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	regressions@lists.linux.dev
Subject: [REGRESSION] drm/ttm/pool: amdgpu APU stalls in order-9 direct reclaim since dd8dde5745ea
Date: Fri,  4 Dec 2026 23:44:56 -0300
Message-ID: <20261205024457.1581691-1-rogeriolucas@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

Since dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders"),
TTM allocates the beneficial order with __GFP_RETRY_MAYFAIL instead of
__GFP_NORETRY. amdgpu sets that order to 2 MiB, and on an APU most BOs
are system memory. Once compaction cannot form an order-9 block, each
new BO sends the allocating task through direct reclaim and the
reclaim/compaction retry loops instead of falling back to a smaller
order.

The code is unchanged in current mainline (2076c0591c1f) and in v7.3.5,
v7.3.6 and v7.3.7.

Seen twice on the same machine (Ryzen 9 9950X3D, Radeon 610M driving the
display, 96 GiB RAM, zram swap), once with each compositor. All kernels
below are CachyOS distribution builds and run tainted (S, O and E in the
November boots): clearcpuid=umip on the command line, and out-of-tree
nvidia-open, vboxdrv and mt7925e modules. The RTX 5090 that nvidia-open
drives has no display attached.

1. 7.3-rc4 (linux-cachyos-rc), KDE Plasma Wayland, after 13 days of
   uptime. Zone Normal had no free order-9 block with about 38 GB
   free, and window switching stalled. In 8 s, kwin_wayland,
   plasmashell and Qt render threads entered direct reclaim at order 9
   about 340 times.

2. 7.3.5 (linux-cachyos), GNOME 51 Wayland. The mouse cursor freezes
   for a few seconds at a time. Measured with a cargo build running:
   perf record -e vmscan:mm_vmscan_direct_reclaim_begin -a for 15 s
   gave 87 events from gnome-shell, every one with order=9
   gfp_flags=0x386dc2. The gnome-shell cgroup memory.pressure "full"
   grew by up to 514 ms in a one-second window. The compositor main
   thread is not in D state: it runs inside reclaim and compaction,
   which is why blocked-task tracing does not show it.

The 7.3-rc4 trace, recorded with perf -g, ends in:

  try_to_free_pages
  __alloc_pages_slowpath
  alloc_pages_node_noprof
  __ttm_pool_alloc
  ttm_pool_alloc
  amdgpu_ttm_tt_populate
  ttm_tt_populate
  ttm_bo_populate
  ttm_bo_handle_move_mem
  ttm_bo_validate
  ttm_bo_init_reserved
  amdgpu_bo_create
  amdgpu_bo_create_user
  amdgpu_gem_create_ioctl

Measured on 7.3-rc6 (linux-cachyos-rc) with a test module that pins one
page per pageblock of zone Normal, so compaction cannot form an order-9
block, and then makes 64 order-9 allocations with the TTM flags without
(NORETRY) and with (RETRY_MAYFAIL) the commit. Reclaim and swap are in
4 KiB pages:

                  p50       max      direct   kswapd    swap
                                     reclaim  reclaim   out
  NORETRY         0.1 ms    9.9 ms   0        59258     0
  RETRY_MAYFAIL   12.1 ms   103 ms   73184    605287    113491
  NORETRY         0.0 ms    22.8 ms  0        3992      3405
  RETRY_MAYFAIL   12.5 ms   321 ms   70817    1241209   96777

The retries got one 2 MiB page in 128 attempts.

The difference comes from __alloc_pages_slowpath() in mm/page_alloc.c
(same code in 2076c0591c1f and v7.3.7). A costly order tries direct
compaction first, and with __GFP_NORETRY | __GFP_THISNODE it goes to
nopage right after that single attempt, so TTM gets NULL and falls back
to a smaller order. Without __GFP_NORETRY, and with
__GFP_RETRY_MAYFAIL, the same allocation restores the default
compaction priority and goes on to direct reclaim and the
should_reclaim_retry() / should_compact_retry() loops before it fails.

I found no earlier report of this for amdgpu. The same kind of stall
was reported for xe in "Limit reclaim to avoid TTM desktop stutter
under mem pressure" (March 2026). Patch 01 of "drm/ttm, drm/xe: Avoid
foreground high-order reclaim and defragment sub-optimally backed BOs"
(v6, 3 December) adds a beneficial_reclaim_backoff flag, but it is a
no-op until a driver opts in, and only xe does. That is a 35-patch
series under review, and 7.3 is affected now, so the revert follows as
a reply, as the minimal fix for stable. If xe wants the retry, a
per-pool opt-in would keep amdgpu APUs out of it.

The revert is built into a linux-cachyos 7.3.6 kernel and booted here. A
perf trace of kmem:mm_page_alloc at order 9, taken while a VA-API job
runs on the amdgpu render node, shows the TTM allocation with
__GFP_NORETRY set again:

  GFP_HIGHUSER|__GFP_ZERO|__GFP_NOWARN|__GFP_RETRY_MAYFAIL|__GFP_NORETRY|
  __GFP_NOMEMALLOC|__GFP_THISNODE

That only checks the flags. With zone Normal showing no free order-9 or
order-10 block (MemFree 3.4 GiB, 48 GiB available), the same VA-API job
through the real TTM path ran four times in 3.03 to 3.21 s, with no direct
reclaim event at any order, allocstall_normal +0 and pgsteal_direct +0 in
every run. Two runs started with 0 free order-9 blocks, two with 61 and 240
(the job itself frees some). There is no control run on the unpatched kernel
in this state yet.

On the same kernel, with cargo builds running (load average 16 to 20 on
32 threads, MemAvailable 27 GiB, no free order-9 or order-10 block),
the gnome-shell cgroup had no one-second window with a memory stall of
150 ms or more in 34 minutes, and a 15 s perf trace of
vmscan:mm_vmscan_direct_reclaim_begin showed no event at any order. On
7.3.5 the same measurement logged 26 such windows in 3.5 h (worst
1007 ms), with 534 allocstall_normal and 168 compact_stall events
inside them, and the trace showed 87 order-9 direct reclaims from
gnome-shell in 15 s. The two loads were not identical.

That kernel then ran for 7 days of desktop use. The same measurement
logged 15 such windows, 12 of them on one day. None had an allocation
stall (allocstall_normal and allocstall_movable +0 in all 15, and 4
compact_stall events in total), and each came with system-wide io
pressure (139 to 715 ms of the same second) and file refaults.

#regzbot introduced: dd8dde5745ea
#regzbot title: drm/ttm/pool: amdgpu APU stalls in order-9 direct reclaim

Thanks,
Rogerio Lucas
