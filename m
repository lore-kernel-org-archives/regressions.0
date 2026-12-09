Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780438;
	b=BJgM7Y/vKE/YeH5ldM2HnHIo5ZUKUPnwAvNJj6z3lYCx+9/9MpWIY4DxZbO9bxtZK+jK
	 XR+EcU7/O78rT5fyKcHcylczA1Y65DWvGJ4X35UnhwqpyW+p4iYu9cGPYZoiSjBejHHy6
	 4tOzlwLRECcbFhtxH1E6xJ6GIWwug+i1evSiLTxFwZDDdjD4D0MP7GSwjJHQ/v9rhuaR6
	 WUjBG+ny9jseF1QZLNZ6ITJFcYPNsfsoj7C32R9aK6JNP0cMqHmTO5mw9hUN+mW2wK9O4
	 vOwha1rdirDXSZZ1dIhQuyu1e7gLFBbBSoBrzIxirznw9AwT/5g7c1+Qz4Zk0aCQU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
	b=cRiKbnD3X+t7a/H3BIk9lKDWAJB90pyff0ktsPlXwbpyiV7gTigZ6LzmW9k6oCxlomO+
	 r8+P7h8WywYGA6ugZBb8hFPYtoSdT8T09/wtd1HjUPT1YTd9IxoDtI+cr6hioMVp9QcNz
	 rWzu1pR+5WyJG+SJJ3Tvk/CJyFn9LDTX3NMBsRHulQOGDHCjhwybQYu9RU49Q4eb1yUCT
	 gVBaVPPcQUqtiufKCUFoNT1WeYctlRzV+UdTpBrUViOjmlWsajFjpFCALdIuMUyr7Lhj3
	 HZd7GsfS1TUHh8pbXqiHIQa2Q0ySf6hC37isq5ZkmEJ8MFwjWfFAiOQtxl+GPcaOpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoDRJCyy;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E29606A31D
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 01:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoDRJCyy
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso277893a91.2
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 17:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780437; x=1797385237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=OoDRJCyyGhVDAxOTtlkxyWpwMiJu46MF8wMc/C0l43sf9lHNqK/C/PN0wEEYKTAeDs
         cF+SDb4vbcfihTs+7FqM4WJWP07l2DgszGxgqZzcVfOOrH6frNqUHMLv5l8L+PIvxkOz
         dyVzMJOTXDkWWv3HrE0sjcTkCLAnjf8ohZbF7vXJo/IEhC0pr1JxmD6bia6bbtfLjI6l
         CKwNEKhDi4DqlFkoi9vVGWf6alQa91OgmXtm8YSAburIlwTX4/1MHjFSc9+WfiBgIugP
         /flltiPR71iigr7+YFnjRibhqKpclTkTb04jGe2NW/dPF7v6h5s1kqAcUktSKIafiv3w
         QkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780437; x=1797385237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=snY51c6tNwRV1NkCM43cGA3OHehWXPyxDoRWH/sikzg=;
        b=10dUqnpsS7K3s8Xui0E0/+dV7zB9fbMVAFlZapQOlYjDGE7jSNDPD8hjYOUHqW5buB
         YpQq6H8obA6D/q3gLbwdiqBlIIRPftjLyIw370jc+U3ZKZaRU8tEaIluprT/nnjmoWmQ
         epaO07LkSnc37PVupOCm7DKWWc3QZfAAtMu+nOCxef1el13O+UwlWsoYblfjqxP7SzqR
         r1SSmV5kOfnKv/U2q6AA7RiZRwpWexg22ovi6zJRhHfbIcfDcSi3suDvfumC69RLmDbu
         1VeQruMo8n44zGEnh1tErFVOrHNksv7X79oy7z89QHKXvDwYRwapIPp3pn6y+yFxFBzc
         cEog==
X-Forwarded-Encrypted: i=1; AL+hErGMPF52TgAOUftpFAd6h+lW+waJjo22heKQjt5QV9CJ3PEakSjVt5+6EfB1R5vZ9l0kti43vlEPPjnkUg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF7gtikE8cT4K6M5MQndXDHpZSC+U/ZXdJHJ5KR67FAe35GXA7y
	TpcedhEJiEPwTnhvGr+ZCfRXBpTfYtgxeOTjoSORLo0tfPRX3JMOxsHw
X-Gm-Gg: AZFdTZfzR8qe40r5P2pcRIOoj8Npj+BK4FYYF1byLx+EgbKwhta4k0X7InmOmR3zKmG
	eoJqnQrS5HwrA5PqIYwxpgcjsvvMwWVZf3qP1YB/wfNN9LznPw/5gieU788MppQqA3xAg65SjQr
	f667jf1g5rKnNMcjIcS/3pe2RJubWFJjF9TGSBq3zv7wUZLCwpCnBbbRDztZLQM733WotexyIDf
	EDegsJ6WNE4JSGlPnal5F6JojFg1sS2xs2yz1z3EFNlN7waZ2Gr966vVqW+JJ9Fyv7rVFrdX1Vp
	K6NXv+qkkrAmwzTFkLF49qs3tVWeWtqgCf6fW3cKL1H9ojN+Fzu8t8AEH7LaiuaFdHBk+La3woM
	dZk5ezmExC+ShxsjybZKiEB0Ztp1/8iHOuW5AY6Z4Vg05jqwDLQR4y+KL3HpsIIhQkX1CYdNuNa
	U2vKxmRLyGKdpHPjFh4zA9jbaaiu7xLAGDotxFGQKkNWE/C3Hhhh7Md4xbsbfWaS6AJQhWs1VG/
	/68iB4/fckBsxP+G8HEpQFAaZjdqgaYyl0GvKXmM4nV6uOFvzI8VlHrhUzHU7Qf7XWlaIk7lGW7
	aItSRzITyBPSBtwfX+mLBQXJRoNaFHBCmPPGnytFXQvVXnzXAw==
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr1490484a91.25.1796780436850;
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fd2ddsm653117b3a.8.2026.12.08.17.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:40:36 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id CA7D9413607B;
	Wed,  9 Dec 2026 09:40:33 +0800 (CST)
To: Michael Walle <mwalle@kernel.org>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Wed,  9 Dec 2026 09:40:28 +0800
Message-Id: <20261209014028.233661-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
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

Hi Michael,

On v7.4-rc6, writes to a MX25U51245G are lost without any error, and
I tracked it down to this patch, now commit 68d7115d77a8.

Setup: Zynq-7000 board, the flash on an octal-capable spi-mem
controller with spi-tx-bus-width = <8> and spi-rx-bus-width = <8>.

The MX25U51245G (c2 25 3a) is a quad flash. Its SFDP is rev 1.6
(JESD216B, BFPT of 16 DWORDs) and its 4BAIT DWORD1 reads 0xffff8f7f.
Bits 31:20 are all set because they are reserved in JESD216B, so
bits 23 and 24 now look like 1-1-8 and 1-8-8 page program support.

debugfs shows:

  protocols
   read       1S-4S-4S
   write      1S-8S-8S
   register   1S-1S-1S
  opcodes
   read       0xec
   program    0x8e

The flash ignores 0x8e. A full chip test (erase, write 64 MiB of
random data, read back) gives:

  erase:  OK, reads back as all 0xff
  write:  mtd_debug returns 0, no kernel message
  verify: the whole chip still reads back as 0xff

Reads are not affected. The BFPT parser stops before DWORD17 on a
JESD216B flash, so 1-1-8 and 1-8-8 reads never enter
params->hwcaps.mask, and the 4BAIT read bits are ANDed with that mask.
The page program bits are taken from 4BAIT alone, with no revision
check.

Since these bits do not exist in JESD216B, I think they should only
be trusted on a newer SFDP revision. As a fix I tried ignoring 4BAIT
DWORD1 bits 24:20 when the BFPT is JESD216B or older, the same check
the BFPT parser already uses for the octal reads in DWORD17. With it
the write protocol goes back to 1S-4S-4S (0x3e) and the full chip
write/verify passes.

Does gating on the BFPT revision look right to you, or would you
prefer another way? I can send a patch once we agree on the approach.

#regzbot introduced: 68d7115d77a8

Thanks,
Cheng Ming Lin
