Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=EKFGpTKS2V2OCdQ2Sf0pLy3ymbJBRKrHyT5iO5EvOLpX4lIHtBNqpPJ1Pxvk+XOJcdTi
	 jyOZzj9lciu0y1fz0cAfnip+E0cJiNsCgwwbRpfLZJqkbSAkhAenPJT2z0Zx8rK6nZR4+
	 oYH3Kj/pdvV0YrfQpIRatJXGdALLI17+GjWWE+eYkJul+1Bp1VuHNK7aLghY4i5US1oNv
	 AajPLKFAKyPs5QfSKD+GM0tMiaV5MjSaG53VtF4DbrBNk8uafipNMSAzUB1UMOzgxSyTU
	 853UGbMHycIHxDS//eowSbCnnyKE1uO7sEKRW0iwCqTircYZRNWE1Jmmjtfg9wIxbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
	b=VAaV2wYosTu7iEkQiXX2mjj3Pmywp1QWkv8HaYbS64IC8rgHjk6V6fvsg2LSYbpXBmE3
	 P4zwjiMxjf3jzvAEHoNt0Ty4LNhuQoAw9RIBmACjE6BGybzfLbclRHHOwhf+G4BBa1qjC
	 AmpkVulPDtj0wwydoi08okyI8BP/P9rVXRw/Lxd4n5x5el1huDpNqDYrtOrCTgvZ7sZcV
	 lEEgUeX/Y/sWjPmrNMH17Bi8Pe9KtEzyT6xpTzkBHFEmktFwyn7VHyaieeXdSSrBQlVa4
	 SAmCmVRKSRE+G3W2qZ96ilQdXM4KmTRDzTXJo9NEzwXdEW/vgSt50pF5d8/2aLrhmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+rqaJwh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E4C606A327
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E4C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+rqaJwh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0634667aaso2741395ad.0
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873660; x=1797478460; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=r+rqaJwhq3YVRiBXW11mihatnYqnAQRzNygTAxO0K0xc5z0+9EPcYlHbQJ0Ju8KlM2
         krrNmxHBwLCXHS/Y2Z8mRghFdlEVl3iBHoB/jErWEebu7g2TXYwrm59OJpMzZ3Mi8N3D
         WSnMNFtH0YxaxONqzQiVX7ttvcmb1HyNgOxlU6dgqBg/NfIhktroWPPP2bdcEDTgYAaC
         BWKXz2CB8owBb8yJRPKpWxeIIpB2sycz8UGo1h8gPXz9mDjs4Ud/Pq+2x5gye/u8+3hp
         yzCBEqpElaBgsn1HY1VPVfB+eMPkI2FJj53DMGW6TaHCIGECvbcGfDgepys0NrKJMQ2i
         4XBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=NnMVMKxiE+Px0vrBeKcGWFpRo+YS0uGKFTjX93sKObXpM8upnF8wCd9RR6+gHiB0cD
         snNijla2jVb3+w+LaA5La4N7SVDQwaftoJVlGR/CveiNRe2nj832xMQuP6qsT1j0rs5z
         sxP7XAkhPtBzY9M1/uohAm0WNhiMwWGWrGuT4qZwfso8iLDrWuH37ql8ikxCIPySe4Nx
         W8ItNNhlxJwgeiwzug2vu9TUswYWceBMw09fr1tlXj1xhFoOGIrkos/RDkKNncBCwbX0
         wUCP6hZvgOUuHKTOslQw0K1VRzLQVlmoh1r0VffkjSeePg0qBH9akofgx95yIMiIhADV
         dHcg==
X-Forwarded-Encrypted: i=1; AL+hErE9YnNW6rCilP5WRYJn77jZEPYMnxUdfaqN5UGRqh9hea2esWatOq0qsaTJcfsNPUTH4nWeJdirS6pAXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGL4Ow7bL9XLufQXEv38BKqjThPiomMlmZVHM7HgQq8+qyIkwnq
	8kxn9Y3328vQ8+JNItaiWf2CtSc/6QzB21XRNZstaBQS6RuPoT3d1/U4
X-Gm-Gg: AZFdTZeLFng1M0Bp9m36tuag+VWgSGFlwAwTo3HF84yfLZLiSilWQipqst1X3m2nqOv
	+oySH4vdNyJGQzL/rStm9FN8pj+suCEGDp2MZ8Qghe0SzRuOJEd3EMJsshqLfhTSGlikwRD9toD
	0KQf9FOnVLFKzloMD0JtVNEBnk3Q/MOZiUx5yNPWkSr5R5sLs8WXEzAxKbgb8UFiCrEinBjr7hv
	++eXGk9/9te9e5dmokZWR39Ly2y9LEyixZLz3qJgmFLD05AUqtJAKK29wS8h058y8Jnq6foVIvz
	adJq6CliR9QXy8+iL55Bn+i+PUetdYKUl3x7JC72nniJo/5S3dTl2KMS5IaUEjOxSI88aISGCq2
	GtMRg3Iwm2ZTnvsbEwfvrTYdaXe4pOLFIOdk77DpMGf5jV6j7O4CwGggHexN0RarHk98t6UBuVH
	66xvlgqQR5FobndfY3K+Q+fFtVphvQCYAc0sO+pXr3FQ700jl+UxcvlAShWJex39zfJescEAk+C
	WEuJwGDK3IqSQ6+znugGajZgCm6gcGz5hcMj0oMwD0fyGcMflMu3dFY333BA3zII0PKhtYYlDWr
	LW1P3hy9OSPs1JRY2/L9Vhd6GZaEFQ+yJPuHbR24+Qp13eGHaDtHCRCo5Z9f6xD8jV41bw==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr9808395ad.42.1796873660071;
        Wed, 09 Dec 2026 19:34:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm28479055ad.1.2026.12.09.19.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: david@exe.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 11:33:39 +0800
Message-ID: <20261210033339.501928-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev> <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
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

The deadlock sashiko describes is real: I can reproduce it on v1, on
x86_64 and on ARM32, but not with the selftest. Its server does not
answer FUSE_INIT with FUSE_BIG_WRITES, so fuse_fill_write_pages() never
builds a multi-folio write.

The reproducer is the selftest's own server with FUSE_BIG_WRITES added
to its INIT reply, nothing else changed (no delays). The file is 5120
bytes (4 KiB pages, so EOF inside page 1). One thread loops: store to
both pages through a shared mmap, then
sync_file_range(fd, 0, 8192, SYNC_FILE_RANGE_WRITE). The other loops:
store to both pages, pwrite() of 5120 bytes at offset 100 (page 0 to
past EOF, still inside page 1), ftruncate() back to 5120. In QEMU (TCG,
2 CPUs) v1 hangs: on x86_64 (q35) none of 5 runs of 15 s finished, on
ARM32 (ast2600-evb, Cortex-A7) the one run I made hung. The stuck tasks,
from sysrq-w on a later x86_64 run and the hung task detector on ARM32,
are the two in the report:

  pwrite:          folio_wait_writeback <- fuse_perform_write
  sync_file_range: folio_wait_bit_common <- writeback_iter <-
                   iomap_writepages <- fuse_writepages

On v7.4-rc6 without the patches, the same test ran 5 of 5 runs to the
end on both architectures (about 11,000 writes per run on x86_64).

For the data loss itself, passes out of 50 runs of
write_extend_eof_test per kernel:

                                  x86_64          ARM32
                                  base   v1       base   v1
  extend_beside_writeback         0      50       0      50
  each of the five older cases    50     50       50     50

So it reproduces on ARM32 as well, and v1 fixes it there. I can send
the deadlock test as a selftest case if it is useful for v2.

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
