Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113069;
	b=wtjMSj5bor9+mCwx5G/q2z7gFDMGiUYep9Q3h+h/1j9Brk6q/bNRU8/p9YV+tf8dbH3P
	 udBAzRfQ9j/xFslAW+RI9+0K4ngGfByyPrzoDsPPvDUNB4a8PdmIiuxPI1z1cNL/Kibm1
	 XMNCzpxkb+vfuHBGzCeNxpNpEwEr2vFYgtQMacJR81e/sbwYjXUdudfLM5vbxgFc43gBY
	 l1H6UJb3bhvY/ttg9WjUtM/gpyhbi9pAd6ZObBPPcj6PYk6GpgMXHI866wVw/UWQe/p3E
	 aMT1nTBHo5Dp+eiFbChLD+6P5n/fvx/j69lzGeFFlrdqJ0nd6a8GoxzJEflBJVcro4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
	b=ioNZc/C6eB2r0y+P2FcOO9z6j9RqPLoKQZMhkanZW42ylqLLN0xmaMcVQdo3ToicKc28
	 Z2RCss0UvDk+01CQ5euGfFCHyG912+AnMXqLnaSNBBBBg4BzOJy25lSPB3Vs666pR3+Rp
	 6zFu2srEBoTw0lZH6Swzm60Kpx4m8u3iMyiiA8NY585wnwvydy3H4pw2tesg4PFZhzgh3
	 YhHIUCdoqAPHziSpEYnzgTkNNe6XB5hTSfOSBx0MWvkkKp4O0e7Eyf0eseC/U0oIpsqle
	 /Q5FCUO3xd0Ukk9F1XQ1VSFBaiYytJ0sVTABFEfGKDr53egF5t3yKx4kF+J0K48NQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNnASZEv;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA69F606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 22:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA69F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNnASZEv
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d2f3d65dso21687436d6.2
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 14:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797113068; x=1797717868; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
        b=fNnASZEvfBG1i8PJxNihd5RXWZywr66tmvFNhKug3Lh6yBxVu+K4DoYW/q1uM92RX6
         6HCIh//6xwkEj4wUT8hHlYFFWULB0kUlXvvSFBlHdnFeDcVDNWRozmUeHN1YQ5TbL/GO
         N6r+psoSMY07Qz1cw43cYa91rmW2otUG0A5Zd24rHcO6BMJ1hFVljOWj3I/7I1YOvl0+
         famYOLIJxn/YnuV4XU2lpMiA670JcpRnAk5X2aAf97biAuY5kL7iDUQmfHoVwZZ3f3T4
         r607u7+DqpPjSM2F/pta7AOdh3RjZDg1ST4sDkj12jsB9/3oy4rhWMZQ3OOV5dmu7h9b
         as0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113068; x=1797717868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oxmd82oZgCjfI1yWoe4Zkch7Z7I/Jm5/PpLmVKNrxM8=;
        b=BQ3XL812006PPEsBdhlYI/XV/Q9S/M4PuOjxukwgWxJBYbbwoBL6IW6hWwS5MsvE+U
         soyXDtyDgL9ONpW34miGLuBV0JCykS2nwZ4hcM14g6aOoZ5H7jbTaGKvc/+E0wYozldd
         8FiJ+WD8MURUhtkjVwhkZw0RIFiH57mTpX0heJgjXWtGs7NHnKY185mhd/i9DzB/YV8a
         YyutC9CpAGOgfSX1cnOOsRXOvcaT9RY5yUicnMg3bUNCARzJ7f5kaP6WGdSr6LelGVE1
         OYfGvNaO0gYhtuYpICitAzHzwQiqEq+lMBp8CfYEbmwYdR8qhAw900iHQ95UddsXcYqa
         ib3Q==
X-Forwarded-Encrypted: i=1; AL+hErFUZRmMXdW/Z89BsyOqyFQ1+AoSzIz3NVBbVxoMa051qxEJPdnafyR2A5RaJBQu+zkbldkQXLydBX6bPA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUQ0rlCft9MQwydRTvuVaynE1CqxjiobrjMVsKdHCUTllOQ17P
	LR3aKcUSPb/aOOTd7Nnl1R+BCwAcvNt8dytnhnVNKxkuYxbOLNz7hymsZgCtMj7nDX8=
X-Gm-Gg: AZFdTZcXCGY0pzCQVVibAPOZ8/N1nNXLirJ/4s1dmNoNKjaATnNbNY8ZbsUvxi6Vsvy
	7hdcfDQzWUBTXgOpmsehhOCkAdNiUBFwLAxPeJ8+1Swk/zuMSchYsbmK/oBSCHimLclhW28ByWn
	I+ifktOBKQoztGhnenChU5OOkdk66mFjilsDFC50eL+h3vI51KTzlCHP8QkICgcASXPlvfrrQ4P
	3GXLJoF8d1N8ggWF+W4R+W0Z2pII7ZC4Z4Trc+2F2u3bhPZo2q3fHWnuCWt3YYdj8CxHs1JvJYr
	HcWz31lkudxnmWahf1jOI7gFtQTbb3OPA0v+W4Etdkll+LTd5/ByKk6kbo+R3lo2OqZzXOwD9T7
	ly83xoTX9Y6f5YpoIErbqg3InuQirSwViwca8wjoq/W6UqpfKXNkJ2swHmx5kFeClk7xpU25xhP
	5HfykcAAXJjXlusvx6yWmYaSSj9qe6dOs2qtjzHTcibtaTfABGsdU7Ma3zBm6xBZzaeQ82uqKbL
	559FoGibq5kGwxmOtRfFhk3npVoJaYto9CjQtghPp/HbwMrzuUglKm01vYnsDhzqvHGUDJZw9et
	Ri9KF0C4WxfgAGrnwO++h2WCirWFOJ06r/IjgOLYcf5MpkH0Yf3BJ4pcCyy+aY/6zxsgQb8mn34
	ce3Y7E7JBwuxSA5WLljmKHgcHRSAP5+00uVKqdhwzxQ==
X-Received: by 2002:ad4:5f4f:0:b0:921:3446:7a2e with SMTP id 6a1803df08f44-923fc19e31bmr39543776d6.16.1797113067615;
        Sat, 12 Dec 2026 14:04:27 -0800 (PST)
Received: from fedora-xfce44.tail414ab7.ts.net ([2620:8d:8000:1034:c669:8d51:e1df:e18b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a5e6sm282926d6.5.2026.12.12.14.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:04:26 -0800 (PST)
From: Spencer0187 <sviatoslavsvii@gmail.com>
X-Google-Original-From: Spencer0187 <Sviatoslavsvii@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: pkshih@realtek.com,
	ku920601@realtek.com,
	regressions@lists.linux.dev
Subject: [PATCH rtw] wifi: rtw89: fix firmware offload masked write values
Date: Sat, 12 Dec 2026 17:03:16 -0500
Message-ID: <20261212220316.2818674-1-Sviatoslavsvii@gmail.com>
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

During packed MAC initialization on RTL8852CU, the masked I/O
callbacks receive data already positioned within the register mask.
The raw I/O callbacks consume that representation, but firmware
command offload expects field-relative values, consistent with the
existing unmasked MAC byte write path.

For example, configuring RX_MPDU_MAX_LEN with mask 0x003f0000 and
value 23 queues 0x00170000. The firmware positions the value again,
producing zero in the target field.

Normalize the value using the final command mask after byte/halfword
alignment. Preserve the original data for the raw I/O fallback and
guard only the shift for empty masks, retaining existing dispatch.

Tested on RTL8852CU (USB 28de:2432, CV1) on Fedora 44, kernel
7.3.8-200.fc44.x86_64, using a private rtw89 backport with diagnostic
options enabled. Associate with the AP and read MAC registers using
USB vendor IN requests without claiming the interface. For example,
0xce20[21:16] reads 0 instead of 23 and 0xda24[22,10] reads 0
instead of 1 in each bit. Both checks match their intended values
after the correction.

With firmware 0.27.56.14, 0.27.122.0, 0.27.129.4 and 0.27.138.1,
11 selected field checks read zero without the fix and match the
driver's requested values with it. Three controls are unchanged
within each pair. All eight configurations associate and exchange
five ICMP echo packets. Older firmware selection was forced for
the comparison; natural fallback was not tested.

With 0.27.138.1, reversing the culprit commit on the same backport
changes nine of these fields: eight match the driver target and
one reads 5 instead of 7; two remain zero. This isolates a
register-programming regression, not its user-visible consequences.
Historical upstream kernels were not booted.

A further readback comparison on 0.27.138.1 checks seven more
fields at six registers, including a 16-bit masked write at 0xc340
and the upper byte at 0xce4b. All seven match driver targets with
the culprit reverted, are zero with it present, and match with the
fix. Across the expanded audit, all 18 affected field checks
match their requested values with the correction. All three
controls are unchanged. These extra checks were not performed on
the older firmware versions.

An independent compiled test of the actual wrappers and callbacks
with mocked enqueue and register I/O found 601,656 mismatches in
1,256,370 nonempty cases before the fix and none after, assuming
field-relative firmware semantics. Both versions passed forced
fallback and direct empty-mask dispatch checks. This is not a
firmware or hardware test.

Compile-tested with W=1 on x86_64 against rtw at 2e57a53c00d8,
both with RTL8852CU/CE enabled and with all rtw89 PCI/USB device
variants enabled as modules. No kernel selftests or concurrent
Bluetooth traffic tests were performed.

Tool-generated contribution disclosure: Codex GPT-6.3 Astra
identified the defect during a wireless adapter malfunction
investigation, drafted the experimental correction and performed
initial hardware validation. ChatGPT GPT-6.2 (Sol) verified the
upstream source, revised zero-mask handling, performed further
firmware and register comparisons, and drafted the submission.
Independent Astra reviews checked the correction using public
driver source, compiled callback tests, live register readbacks
and independent builds.

Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO offload")
Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsvii@gmail.com/
Signed-off-by: Spencer0187 <Sviatoslavsvii@gmail.com>
---
 drivers/net/wireless/realtek/rtw89/fw.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 21b548c63..baf302572 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -13363,6 +13363,10 @@ void rtw89_fw_cmd_ofld_write32(struct rtw89_dev *rtwdev, u32 addr, u32 data)
 		rtw89_raw_io.write32(rtwdev, addr, data);
 }
 
+/*
+ * Masked MAC offload writes expect values relative to the lowest set bit
+ * of the final mask. Keep the original positioned data for raw I/O fallback.
+ */
 static void
 rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 			      u8 data)
@@ -13378,6 +13382,9 @@ rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write8_mask(rtwdev, addr, mask, data);
@@ -13398,6 +13405,9 @@ rtw89_fw_cmd_ofld_write16_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write16_mask(rtwdev, addr, mask, data);
@@ -13416,6 +13426,9 @@ rtw89_fw_cmd_ofld_write32_mask(struct rtw89_dev *rtwdev, u32 addr, u32 mask,
 	};
 	int ret;
 
+	if (cmd.mask)
+		cmd.value >>= __ffs(cmd.mask);
+
 	ret = rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
 	if (ret)
 		rtw89_raw_io.write32_mask(rtwdev, addr, mask, data);

base-commit: 2e57a53c00d87ecfda5bb6ba4e7e62a5ac5052d0
-- 
2.56.1

