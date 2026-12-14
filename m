Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211368;
	b=cFrKopAGWZSFMzhzxbUa5UJV+SeaUhoC8M6yhONycBEfU+iCFhY6Hem0gW8k8D0SCCOI
	 9uIC9Of18Gtpy9BoewgK5wKAxUbLsQMjYqxogJSXzwSsBPZ4bngWTC2+HY/8KrOev9ATj
	 0ONFe+OI9SR1bstSROj6OXrl0yGZiWwWz9hN6jAxsQX9pzWZkbt9CwScYdopGPM6lNo7+
	 WVYbnWdNGkb6Kv0Wz04bLAL7D26uBtvdsogYlkFJuMQPRnEZxIitGRaacxqweZLwL7gWI
	 hIvG9+ulU6ogrHnkyJjjlGZj77Cw2fIjOL3YLnpIEfhG+P5tCVl9TyVcTllm5klgJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
	b=pQ2Okt0uSjLmikgV2o+NxFGMdyOwMpPdYBnaj4NgWCHcUq0Dt4wXVXGcp3ozh42kfUD9
	 pUqgiLd0SQRtdTzVUmZ1ieSOpD1qUa5p/+YKFZkVO/wdk99ZasS93THfWg3XB3jcZCsL1
	 ZEGcwLJfgPLkVoez418RwuhB8+6TYUGwzcwwdAUF2/GoXCqMPqjkGFJI3oC3VNRBj3eHH
	 3RE9044Jr6DUG2Tz18++ME9sWR/75GPUYLG5hImBYQnAKO9/2rgo1BU4i9Z34U9ejn+Vc
	 n5FgmdkmWHxO+Fn/oAlzniJ+/XLXN7+41/idOXkNfLk8FwS+5exkcxaNmRxcsBcaJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td89kEqO;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52252606A329
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 01:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52252606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td89kEqO
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eafee7931so15565821cf.3
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 17:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211366; x=1797816166; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
        b=Td89kEqOYKpJQakyRYWjGnAC7xo6amF8SnOucF0lEYsb4u5I+HbyWx23IEZ8haITDZ
         bpJLt9ycF0/gU7ajYvLOUyk7LfYaxAF37uU1kTxOTA85JNUW8/miow9+I2oOkl4mP49s
         XvllCDH0Vip6skSdv1ZgOZPa6jLz7fXtZedAbe8j5ZoqHE/OE61nkP14A8DCPlPWa7dZ
         wy0+cAkGhG33A1oJECL+LHDHNsNeaZ0jtR7OZzjdHQZ+l9QJT3yKU2y1dVhcysKLflMY
         nRS7AU0Hk5HAGEw0E31P9PJF/L3uut1BSvi1ZCHF9wrT622NakEhe4TDfhC/4VnO+CBB
         dxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211366; x=1797816166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDFEHguQTzlo49Xh2X63zbM2ML4j/O7HEnHzn7nIxuM=;
        b=bVmqk3KKncqxeCQg/L4GwpsuTQR/Pd1DluIzDxtxMhEGxDy9q2FUmJoijv1M6kFVdc
         u+5i3Bf/ufUARG6u8E4sLAeVqb/avEMvlVCcK9PXbTLnNjtSlb/IY+62NzxpTVahPFb0
         fW/bO88q4uG/4SCXd74JG3FZ98wzgLV/SLtP1ghv6VSrX7OrifJjP0W40Cqa9Ib42F6r
         e3rMzES+V01P6p5YrP4Rg+eR0YeSxN9KD7OSLvZ0PTS7CJ/8dSxd1l+gqdunWaRjJiE6
         UcjQIKyVt5obnIPAgkgDKCGsuMAgBBmehuBP/hKh+nbCWdTJnG+zkbdHDDfNGTiv6R7W
         G/5g==
X-Forwarded-Encrypted: i=1; AL+hErHX2KYQkzA8hXtiqzdrPDb0v21zNbLWpAoogHM5pwYwUEvaTFDJiMvRtbYDjfeilz0e9KrjDQTJ2hfoCw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/n10OjkTkYOrb+EEqPOBvYemP5hbNz2KCCabbDKetptTmA5mY/
	5J40dNKg7PaVzaCztFCsscZ4EDhHvBh3xKSi1ENpJbpaetSG6RfakjSY
X-Gm-Gg: AZFdTZePHPWQfC/Fq9QGePHqGRaWVCcXC8fskGHSuSdaaC9yzSL2dH6tMMjRTjKHvIY
	biu7pWC4dUaiobUt0W7qNhKwsUYN3pysqWumNJuq0I4i1itYxppPYPep3uyExWrCLdw0g3uyFe2
	DFoBWvv6EOuZSS49PbVH+JlHqI34YwqXaETt7tvj6CFys49uz7kBUEZrpFJNox7T/jklCVOQ0vR
	FDiGg1zj1zzrGjPyk/JDoIImBdZnUj3LJepXiLeddIETxXoq2RMzp7gbsrxPHqqvB6PfAppdA2Q
	6yRWzJ/xbkLkykj+yOtCp0Wp/oskEU2pHlO1Z0orfVNueiztrpvQtKodgLPgqRPHLMcJfedOV1y
	Jx7OnnYtV2/XSe2YAPJK620W6jmBb09jmGshxTuOtxSLoTReruErIkqsdjjO/qnV+557zBoKsjf
	xZyUuEffRA8Zxy/MwxrIkrHZzyOJCEmniaoQXu2Mf6bdXY0dvfU6Gf/n5VwPOKGw5BK2LlOYTkv
	989I2HWP4rbVkKG76EroeGVhNChrSBq8plZBXDPn7b49bXdDnIRK6TtNc51WJPLb81zETss/31F
	EIz3peyMpjfW6WjRytleueG0z3D75Dn2D3n1wbvn2+fxAEOFwIh64I6D6gYGAkq9Pa686Ubsplo
	UfdkHh1p1p7EoMpV94a1I7u+en5uQm9bhfp/t
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94b3ed72709mr581477185a.51.1797211366073;
        Sun, 13 Dec 2026 17:22:46 -0800 (PST)
Received: from fedora-xfce44.device.rit.edu ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm273873085a.23.2026.12.13.17.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:22:45 -0800 (PST)
From: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw v3] wifi: rtw89: fix firmware offload masked write values
Date: Sun, 13 Dec 2026 20:22:27 -0500
Message-ID: <20261214012227.41953-1-sviatoslavsvii@gmail.com>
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
v3:
- Remove zero-mask and zero-bit checks as requested by Ping-Ke.

v2:
- Move masked write shifts into raw I/O as requested by Ping-Ke.
- Adjust firmware set helpers for the field-relative convention.
- Shorten the commit message.

v2: https://lore.kernel.org/all/20261213224020.18879-1-sviatoslavsvii@gmail.com/
v1: https://lore.kernel.org/all/20261212220316.2818674-1-Sviatoslavsvii@gmail.com/

Validation: extracted callback tests cover 1,256,370 nonempty cases
with zero modeled mismatches; direct raw writes and forced fallbacks
pass 1,256,370 checks each. W=1 x86_64 builds pass for RTL8852CU/CE
built-in and all rtw89 PCI/USB module configurations. Hardware retest
used a diagnostic backport on RTL8852CU with firmware 0.27.138.1:
both v2 and v3 match all 21 selected register fields in two samples
each, and associate and exchange five ICMP echo packets.

 drivers/net/wireless/realtek/rtw89/core.h | 20 +++++++++-----------
 drivers/net/wireless/realtek/rtw89/fw.c   | 16 +++++++++++-----
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.h b/drivers/net/wireless/realtek/rtw89/core.h
index f567954ce..201997582 100644
--- a/drivers/net/wireless/realtek/rtw89/core.h
+++ b/drivers/net/wireless/realtek/rtw89/core.h
@@ -8400,6 +8400,8 @@ rtw89_raw_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u8 data)
 {
 	u8 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read8(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write8(rtwdev, addr, set);
@@ -8410,6 +8412,8 @@ rtw89_raw_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u16 data)
 {
 	u16 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read16(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write16(rtwdev, addr, set);
@@ -8420,6 +8424,8 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
 {
 	u32 orig, set;
 
+	data <<= __ffs(mask);
+
 	orig = rtw89_read32(rtwdev, addr);
 	set = (orig & ~mask) | (data & mask);
 	rtw89_raw_write32(rtwdev, addr, set);
@@ -8428,33 +8434,25 @@ rtw89_raw_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask, u32 data)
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
index 21b548c63..de17147d6 100644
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
+	u8 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write16_set(struct rtw89_dev *rtwdev, u32 addr, u16 bit)
 {
-	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, bit);
+	u16 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write16_mask(rtwdev, addr, bit, data);
 }
 
 static void
 rtw89_fw_cmd_ofld_write32_set(struct rtw89_dev *rtwdev, u32 addr, u32 bit)
 {
-	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, bit);
+	u32 data = bit >> __ffs(bit);
+
+	rtw89_fw_cmd_ofld_write32_mask(rtwdev, addr, bit, data);
 }
 
 static void

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

