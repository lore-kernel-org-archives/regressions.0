Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=29dvVjjhZynKkYQfhCRiuvtZgiYpbmKpeMz0/EmtHxZq91K2sOOpqwD/EnMnm93ugq7j
	 lstjZcVnomj4nbfANf8vSgLlQRZAlEr4oPWloq+DGFe3AWXbrbNJGlJ1W7wgW6LE6Q+dp
	 uZVhNc9bEP0PitSD4KRcGJy94fMcJfCVuq1EIM/Ip5AA/D2SHy4dZ49U7fJ2y42Q1cvyR
	 uS92RCgcGpZszPRWhLLCmqatU2IMFK5BXQyUwrtVMNxNiF5gEx7aww5OYzGsW7OzpntWv
	 WcPzgod26iEEeamwIvnU3wutwmGycK2UwJ34MCbHSeMS6Zk6ZjDy5UmytXr/dAHWJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
	b=xg8w0MmIbTki3koBzcct/YDYtGRCWhYXdJ5qsVQb1c8yrM1XtH9p8EiDv6PNOJIN8zXC
	 VnGKPhsVG6RQjAZCU4wB6gsksDUOwqKgjqz8mi8bcMhHIwoXu2GocuK8iHQ76k9qh6B/q
	 kylr/8jgVmbrDEMW1ldNKIjAEV3lurVnT94oM3Fp3Wv022z79pcfbF5sGEK38zGQs2wLR
	 QUxCU0bs1TKqdZL9DvlkCL3dbOH2GKE7cMXPasN1B/AEYFvUWtqE8PZA8uzDU/wodovOZ
	 3IaOv4ZM1qfh4pJzYuSNtjkD9ugv3KuCjpi/UoNaHt0RpQIzLmaeJXDXuI4jjgs6XaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zbkm1K;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CEA606A6A4
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9CEA606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zbkm1K
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so54112225e9.2
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=A7zbkm1K+0d1aQvjEq0Oc51mrhVkDvwi0BzSsQop/i06ix69GbqOPSswuGqiPcNZxf
         R4OzF2h6nYq9cHLANSPf6p86ExeVPJtZ4W1J1mNMwalLFNxV2n6aAyq+6mBVRQ7/A/za
         Xz69dH1FsVF+lnH7LAmKu7szl4WoLBCWZ5aH7RowcEJMUnCt8C2N0VIfZVwpVCuPt/jA
         WLDECVUiQTLJP43KrGZTgzZEfM0+KOOMnezLIYvLdTPxLONmPIbt5YAcYSdeVl0Yl9gY
         DTUxzoplXftgf5mWfKpCXSBknBLn8bQsF35+PLCCXk3blUtwSimeHZ6pW4elT1MYSh7L
         KQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=k0Ceqm+iatZpUteyl8qmBT4KZFPkNkwJtA96mCLw+UpISKsvAGlCwzfjZf7DHJZHvW
         6/YR/eMxW6uO3GHMCv8uiiJL85EpUMcJ27lgZjLBYIenwzdiQmNwIApfjCX/PBeVWAa2
         GsLRttG0JIYWagI8R1uLJhfN28hGb9huKiLT+lgRrRGlsxYct+8BYiUXli5/uSMiAAPk
         eN/BQIRKlEuNh6q/MDr/8Ck89t44hoBP9kwtpe30e0wA3+j/uyudPTIOWsicO4bBT7k7
         1zhN4Yxy8+r2+nLDYrCbHjfpci8+o+I5I1wLMaMxh3g9zFKC9oYqbnT54kdCKEGgERCh
         /yLg==
X-Forwarded-Encrypted: i=1; AL+hErEA+1TCfxS2u0Auxv+IEYkwwEWCsWtJiQTOZHg7e90qdanPWJNPmUkHsFjJde10EQuw2d5t5egfELUrwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFl6CGgrUwXcc1tIhLGBRok0XliPVJAxrOgJVsUBb2T/dcwNqpV
	2jV/dFPloF4EHvb+lX9Z1VuEGzoRkh4hWuZhWHB5eOsuI1o8yUgBVXQk
X-Gm-Gg: AZFdTZe4aHWpySOt2ahrmqz+08ERzC1UjUOT7y0czXlqNW+tKxeCQR/10a9TY9qsWBi
	QwQPLGpS/A6F2ER1xZc2fpLJi/uckEtMXHgk8bg3KRcrUJES4lO7J32pg9Idv3NL1WNw5jUAPQ9
	FDD6Q7UFuo3LlnGW15BAhzqzXxzNeeFLt61pFKjxvil+vuHdHO7DCD5Z7OwmuRAgCzI+YtruYwG
	Rqz5/Kh+usfGtXOBzDgUt5RBphxEGEaZ/0pcrs3H+tBuL0ukzgH6gNcgU55f/7x51pjBsr2JYQi
	SstTfMc2vf9xs6mHsr5JBmlgd11wFNbPz5G5FLkTJykjaoQOVgNB7eMTL5ox9Daqbt04308Dsjt
	v37L2v0XzuOGlB6d6XHOafIcC1nDJ0qujdYT6sgFPhDtTH6vVo8ZoG9622fNjbRP78ItCovHB67
	7O1pxU10UvF61WD2PzdunzduhwvqhVWcVMs2UYUm46G2F8d58kIc3n+fc0sQv5VABVM2KrGttgD
	zlIKzugbymuomMsZ1WZ2pPuS0SoueTK/Ho7r3f0+pFjFnGQiBN6uVBEKItiAyys4nuWrd0S89/m
	ZUpuHzuvW6JRoTu1vVrQirtx+P4hnSvXBVk3eES5rAyfToSBjdsim/M++15k2dR852Y2vv+8Rq4
	ZPP8VP1RLedRNEL1P5hVOPUQmXcW7IU1quRel4qxZJGtW9Q1rGR1mhfV2+yI0HGitViSdQlZ4aQ
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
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

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0

