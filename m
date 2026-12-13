Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201644;
	b=chn47CQshdLWuk7CARRVtFFEUk6Z+9oa6GjxSPkzQ+JagSV06+iEVoyvVf+QApPknzNW
	 JlqzcPY1A1488IXBoqURwwWXKxk2OFF/KBb+EnvpfbsE8uC6UeMuFByYgqKqWzP0pMNgV
	 Z+sJyVxlqAiqlIKwbu88KyL7DtqilwPk/X6L7x0+gjkRaJMbin5mP2bieYLtAalElR2it
	 OKPbvBG1aEGquCsVZBQ+fNb90Z1Qp+5ge1Z0Zd2pmyahcCI+Q8I0MjbrCkbvKt6jbj+df
	 p94nRi9xgVQbxc9Xv0sZvTmCEN35lHeYCPJQYBBuAJRhajCRVn0Z59i03WbzzZgNm1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
	b=OCVbjP/frEJxMQ8GhO1oHkhQlb/MtbZ4Pao7lH6sB71gHWj0LJ8yyAS5yYKnnWdxNacz
	 tgY3M7ap/2CiW543FbBOczhAeEWCxoragsS2lhLjfpr5xv6PRt+dHJHzg2lqBct6GIriv
	 CloLCwWlCY+2MDnRA4+vs2ylNW0yHqvX8MDdpV94Y8Gsiq4zXcil3pxTNxQ/9tMg0xT5j
	 Axf/apeEQBuGpj943i0Dvrhug6ZpnfJHPjrj6bgDqZI8wTn3iQKNaC1tyFENeJX0i7ucI
	 7ud9yiipghJ14bwjdmBcAbDNscBApnWRdJfgg8yksIo61p8vcIMGLeNWOZSYvnISLfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTI3MmAL;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448A7606A327
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTI3MmAL
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e717f7c9fso27965381cf.1
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 14:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201642; x=1797806442; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
        b=VTI3MmALib7MBlRo3dqrSQnBRjyUD4+VtnSIGik27DhR2XZd4GXEaFbvn9powLOuk+
         3JCXx6fEQucJ2NpPvpP5GsH5gK4WRT6KsZljgLVl5gmyWkB+L0c0vai80DLOX7irsI6A
         3W1TfMePXbVhsUmzZZZOz6YGqa7PpZ03/zq3oHew1PF8DolGUH2CP2mvVI9poCfO3ip1
         ZYHq9hZ0+DVTrVJzRdJmDSS9BjTt02mUrnION7ry1UdXV3alV1hA78e5F6dvq3lKZayU
         Z3sF/iMCdBHVoTeMZMpVclpLThvyXG9CKVVNq2z6tlMg6ce92BS5r1bWR2ZeqGoSUmgD
         Wn/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201642; x=1797806442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BpXgKmoaB1Tlw1mmRw1KkK3EQfIgBSQsSyuHlGhWPpk=;
        b=BAc37/qAwz7o0SQ0H1m3ISdecR3ajeKw/1+Cn8kL8WqlRLKRu4Covv7u1OofMO432z
         p29gMTMydpA66E8BqehLa3glbQuCHIZHs1PPblnPEuT7y9bMmT+0vb1/wW0+bw74bOX6
         U/HiOv5cWjtHU97OkhouxchWB6dCRhnJK7hkKgqvm1Y9ikW4+RTeGDOkoka7pamHM61x
         M98nJ7IAU4BPkuUyTY2raYbXO5p82ONcZR56OnB+gwqoISuj/6TN6iMT3qesHgNYOnuU
         qiZyDMndfEKmr8bWjOx5en9+B5YqnNiDi0Jhab7p4ymfEL5EEaN8ovHitdgMbrtEOeoQ
         gBSA==
X-Forwarded-Encrypted: i=1; AL+hErFFEQ4ztBwKNJN4TrVm22y8lWJp+c20tw3BcTpgHKDLzwoZHt9a25CmiqvRNjCPm3AcqQoLZj73SgQ7kw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+b1os2BSajunsrKyC/rTT+NhDyB8UJZ8xJVC84LV47AnqyV8Hc
	Rx5TXRmUSjIVZISPZNBmx+Hr47cNkVLPqdgHd6KD49cl6TruOiBe2iOX
X-Gm-Gg: AZFdTZeJdq7H2R1BvuRmDQYIQDuddCNgg0aroh+IpS3xBuClOLsLkmz6+5FCjsXrNAV
	+sOkeabo62Xe8qxbpOR4fH/OkpDkSgOMwKufvUFQ9v5PeXersmwiW9/zTXVvxF3fmSNuDghSkx/
	gf8iTa3A5f3OMa6lg0ZEAaRy96elOU12SHMtPdQAYJp2S5NuIzpHL4kUJtQ56/+WyJKekS/ecXz
	hzBSEXq2UeFr+Kiayjiewe+ldEUmY61uMtT1LtaQgWJ/NNqZQiUonK8udy9154qroC2Rd6Fpy55
	5XYc7C5KtdoHUQsjfyRs+y8WuQvN+fLiKnafmHxm3Dgi43Yj6r6h3bohkOXa8DySB5djntfd01u
	PEar5tjCSNsnip16RkBdnTqs0N8ekJOdysN0fTmadXtB8tI0g/nViF9m1CqQaVRSnrA8N83Wl2L
	FjcbTj/Vk5U1Bi0R9QrPSaojTZ3Cl6t3roFR9+1lKlYFeuMtgA2sI0ZcBAPWQUaKemUo0Zlvfkm
	NDUZTF9pOftJQVa/UZBZ9qCqXtPC8BSZrzL21wcpAcnExyK/1j9LqmjZdqxYqLpV5/YngoQbQ6W
	jcGKXTvVOFQKC4UXgWeijLr1+EJOt69KfsPeGX1o/TrL/7JDCuwZOi18Lve+ZP8XaB4d8PvtLSa
	Bwz3KatLNQZVo6yoFvIzCR3QGw66hXtKpA7Uc6tMs
X-Received: by 2002:ac8:5dd1:0:b0:55d:535f:fb28 with SMTP id d75a77b69052e-55eab5df91fmr77643471cf.65.1797201642066;
        Sun, 13 Dec 2026 14:40:42 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bdf413sm21788976d6.20.2026.12.13.14.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:40:41 -0800 (PST)
From: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw v2] wifi: rtw89: fix firmware offload masked write values
Date: Sun, 13 Dec 2026 17:40:20 -0500
Message-ID: <20261213224020.18879-1-sviatoslavsvii@gmail.com>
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

During packed MAC initialization, the masked I/O wrappers position
data within the register mask before dispatch, but firmware offload
expects field-relative values.

Move the shift into the raw masked write callbacks and pass the
unshifted value to firmware. Convert the offloaded set helpers'
bitmasks to field-relative values, including noncontiguous masks.

Codex GPT-6.3 Astra identified the defect. ChatGPT GPT-6.2 implemented
the reviewer-suggested revision and ran callback and build tests.

Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
Signed-off-by: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
---
v2:
- Move masked write shifts into raw I/O as requested by Ping-Ke.
- Adjust firmware set helpers for the field-relative convention.
- Shorten the commit message.

v1: https://lore.kernel.org/all/20261212220316.2818674-1-Sviatoslavsvii@gmail.com/

Validation: extracted callback tests cover 1,256,370 nonempty masks
and inputs, with zero modeled mismatches; direct raw writes and forced
fallbacks pass 1,256,391 checks each, including empty masks. W=1
x86_64 builds pass for the RTL8852CU/CE built-in and all rtw89 PCI/USB
module configurations. Hardware retest used a diagnostic backport
on RTL8852CU with firmware 0.27.138.1: both v1 and v2 match all
21 selected register fields in two samples each, and associate
and exchange five ICMP echo packets.

 drivers/net/wireless/realtek/rtw89/core.h | 23 ++++++++++++-----------
 drivers/net/wireless/realtek/rtw89/fw.c   | 16 +++++++++++-----
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index f567954ce..45f86fc7a 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -8400,6 +8400,9 @@ rtw89_raw_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
 	u8 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read8(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write8(rtwdev, addr, set);
@@ -8410,6 +8413,9 @@ rtw89_raw_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
 	u16 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read16(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write16(rtwdev, addr, set);
@@ -8420,6 +8426,9 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
 	u32 orig, set;
 
+	if (mask)
+		data <<= __ffs(mask);
+
 	orig = rtw89_read32(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write32(rtwdev, addr, set);
@@ -8428,33 +8437,25 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 static inline void
 rtw89_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
-	u32 shift = __ffs(mask);
-
 	WARN(addr & 0x3, "should be 4-byte aligned, addr = 0x%08x\n", addr);
 
-	rtwdev->io->write32_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write32_mask(rtwdev, addr, mask, data);
 }
 
 static inline void
 rtw89_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
-	u32 shift;
-
 	mask &= 0xffff;
-	shift = __ffs(mask);
 
-	rtwdev->io->write16_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write16_mask(rtwdev, addr, mask, data);
 }
 
 static inline void
 rtw89_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
-	u32 shift;
-
 	mask &= 0xff;
-	shift = __ffs(mask);
 
-	rtwdev->io->write8_mask(rtwdev, addr, mask, (data << shift) & mask);
+	rtwdev->io->write8_mask(rtwdev, addr, mask, data);
 }
 
 static inline u32
diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 21b548c63..0c8564da6 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -13374,7 +13374,7 @@ rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 		.type = RTW89_FW_CMD_OFLD_WRITE,
 		.offset = ALIGN_DOWN(addr, 4),
 		.mask = (mask << shift) & dword_mask,
-		.value = (data << shift) & dword_mask,
+		.value = data,
 	};
 	int ret;
 
@@ -13394,7 +13394,7 @@ rtw89_fw_cmd_ofld_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 		.type = RTW89_FW_CMD_OFLD_WRITE,
 		.offset = ALIGN_DOWN(addr, 4),
 		.mask = (mask << shift) & dword_mask,
-		.value = (data << shift) & dword_mask,
+		.value = data,
 	};
 	int ret;
 
@@ -13424,19 +13424,25 @@ rtw89_fw_cmd_ofld_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 static void
 rtw89_fw_cmd_ofld_write8_set(struct rtw89_dev *rtwdev, u32 addr, u8 bit)
 {
-	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, bit);
+	u8 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write16_set(struct rtw89_dev *rtwdev, u32 addr, u16 bit)
 {
-	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, bit);
+	u16 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write32_set(struct rtw89_dev *rtwdev, u32 addr, u32 bit)
 {
-	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, bit);
+	u32 data = bit ? bit >> __ffs(bit) : 0;
+
+	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, data);
 }
 
 static void

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

