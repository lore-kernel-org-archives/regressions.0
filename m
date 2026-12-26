Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326393;
	b=e7PcW9MCZu0Dkjt/KDsXSxkamVlPEt3DPJdbzKNdGo8SIGOX9dgtdcQBEpxDMOTv0fj4
	 W6ioQMwGQ66G/A0lZnD43FvkoWKKb6KN+X6nuWM3K37UNykYXKZO9Qt3vIBzR6sDjY15n
	 FLpp1jmpfcSOy+W1ymk136cwGAS3zxDz8og8q2znAWZPNagKDz7nlrc8/bI124aYpBNTH
	 FhidDzIv8brlVwadycEkakOkjQ+Q3zLIYlIAEfuL/RvzbHhZC34+dlgCfYCJUjMj6Li8M
	 PZmmQ6sp84GwjMHElW4isY3shepS88hBfUbdq5hJ6edReFCloflLtjXDaYBPOw2K7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
	b=Ie8Fc3bl5FOAtRGrKRnAD+bNJNnbIG/HWmszQLejVmthTGOwek9c6wRd502pGNVm6F8+
	 iwjYxrnNcT+r/TG7QwZxdPVa74aAUv4tsKeRth+LAH0jQoXLu8peD+0/KcfrfH4tRVYWE
	 rkZuLmPg3OO/pRKPbrgCVvGNRc87qyoYyNQvu+KsdbIbr9TfOi2ihbvlaA8T9Fi6UyBWN
	 gAzlEVQR83/mX8crPZddFG3WhpC5C2nDAGJNfwkYm4Ym7tmq0stYZkmKib8G92+PFiqQ1
	 4PuYfX9mrZg5JlYOwUR/l4mMCgZ6mC/vLMhpOP5zmwNTE+C90SR8Z5wDqS2ePlX9ViQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iI4ANTrm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EF8606A33F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EF8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iI4ANTrm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8185340eec.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326392; x=1798931192; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=iI4ANTrmRztEj6EPYlJQHqhLHFNMCyKxRoi2lYJXtW0Eiyb5DppGTOYOAkBA9Pwzaa
         ENFmNrLq/5/0EFEYyzJy1UfD7fa09kJyh2YRHKIyeIVxKduvuw6j8xWO+eCgjcZHV5TB
         bavuY/9Sywp7Y/DJG3pPinDY6biG+BVirmbklVKb6jqcGHSipcNgVwIlbB80DbxWUhkl
         x/0TbzQHa0QsXMqYz2izEucGdkw/JFi67XPYUDeT+Eat5zd+ghvgr8qGkCt9z7RSDiB8
         azXoqyx/wh5stW1tWYarWcv68Si3BH5D0dzwv98sF1gF94K7FoFojj6IaNP2wIEcclTc
         9HgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326392; x=1798931192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmEVaE25Y8qFiYytuTxIhRj3N4e7SqaFEtj9o5Sh7r0=;
        b=s8DHchmwCycO6BBVs9US9DWaUjRuPtg5AaN2ZN7Lx1GaVpYajvEh4i0jjUajlzTQFL
         H4VtOFHLTPR5ozTyUNBOtYT3LrwQtztAJ3a0vhfHZ0cqG7Vs6wCRFCH3i8rrA+irJOGZ
         g8RM+qHvdit2ij/8SoYYGd/1o45hlx22k/tGjxXZlNtDPjiW9pdMK9MXnSE7oiwACTSA
         FvWQ8HyeKIIsRd/lIIbYUCMxaglzjoayikcEa5cp0qpdnSF29zZS1DfPwufDgxCIb1d7
         Jz4gR5QLHyHPXrQ164D8mSiD14OsGosyJsv/5qQgljep2oVok8ckX31IkWm2pT3/4KOK
         hRQw==
X-Forwarded-Encrypted: i=1; AL+hErFpDttD1SzqXhKy/Md5soWtPnjyNkOmaxdfI0vRl5yLJtXOcaECIuzG2tB09lm2GKuaPGeq16gUQZ0T2Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6oa4/ffaL7ekIodQByouwicXRFD+xM9blO2BDH5zRd/I//3rg
	CavLJGzfqXo2/tLHFzokvgCmEOTY/mSelUw+y0k1jxQTFEGGmJgqoLWr
X-Gm-Gg: AZFdTZfk06IYmtjPAcjcPZqVHevRt0uwtcCyuMObCFmakzdO7mZJBHDByODHeMD6feh
	kzDjm9RLxU5YAEACHPebjBbN2GnOlLR10zfyYQgoSWcXwQn7C8zfx2SJr9aMvtvPRkrNP38e3r2
	EZFeHUJZuhNh5OPuQU2JLkhyH+oX09Qvgh0dBs9Vs4Cp27nM4Oq+7CA9t9UHzvhSlBczN1AV076
	7+L9RcAnSLp5zkkFU7mVY0vv5r1GDh5Q85VpWjV/ySl4lI8LqMb8uTLZeu6YUmQcWDFG7smuJIt
	5hReSUC0kVzF5yTFOkwFPt8QAHDsjXZSeOiVHj1U7StSkH3+5ZTEk6xoRH3ZqUQz6TifQkmQ/40
	N76+50bmwJQPOlY/JdVHuZEoFHR1QC2KyukJZ4BfPuTic6JWXB5otUHS9WqEOpJcDeCDld4aICt
	M42ixA06zs+a4AuuN0Wo4GRPNvbBA3Fg5y73cxQnT41dzBaAOpraRMZrLwFYE+Ik7yvgxqx4dSZ
	4bDs2jPG1iYUpCB0JjUixtd6VFigaOXHlKnvi8wzaYbOO5exCwheSMw1NfbYEglAgNSpJI1EUWe
	7HkmHMW4lz0nr+g+TuObU3RRQ7E/GzAwQ32j36Mc+cvu93xEDYQ4cTJVmVJKhi9qmg6PEVOoSAP
	OMHWu3GpcOhcf+7nEFVVAEAtPhqslfwvX9aCv0MM=
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id 5a478bee46e88-38b181e9f53mr22689220eec.1.1798326391305;
        Sat, 26 Dec 2026 15:06:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
Date: Sat, 26 Dec 2026 15:06:20 -0800
Message-ID: <20261226230621.1562985-4-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

rmi_f01_of_probe() multiplies syna,doze-holdoff-ms by 100 instead of
dividing by 100 even though the F01 doze_holdoff register is in 100 ms
units, causing overflow and truncation when storing into a u8. It also
stores syna,wakeup-threshold and syna,doze-interval-ms into u8 fields
without clamping and unsafely casts the nosleep enum field pointer to
u32 *.

Fix the scaling and enum pointer cast, clamp the register values to u8
range, and round up non-zero millisecond timeouts so small values do not
truncate to 0.

Fixes: d8a8b3edfd92 ("Input: synaptics-rmi4 - add device tree support for RMI4 I2C devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d8d3a91b6ae..dd8bf4574810 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -5,6 +5,9 @@
  */
 
 #include <linux/kernel.h>
+#include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/rmi.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -342,32 +345,34 @@ static int rmi_f01_of_probe(struct device *dev,
 	int retval;
 	u32 val;
 
-	retval = rmi_of_property_read_u32(dev,
-			(u32 *)&pdata->power_management.nosleep,
-			"syna,nosleep-mode", 1);
+	retval = rmi_of_property_read_u32(dev, &val, "syna,nosleep-mode", 1);
 	if (retval)
 		return retval;
 
+	pdata->power_management.nosleep = val;
+
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,wakeup-threshold", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.wakeup_threshold = val;
+	pdata->power_management.wakeup_threshold = min(val, U8_MAX);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-holdoff-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_holdoff = val * 100;
+	val = min(val, U8_MAX * 100U);
+	pdata->power_management.doze_holdoff = DIV_ROUND_UP(val, 100);
 
 	retval = rmi_of_property_read_u32(dev, &val,
 			"syna,doze-interval-ms", 1);
 	if (retval)
 		return retval;
 
-	pdata->power_management.doze_interval = val / 10;
+	val = min(val, U8_MAX * 10U);
+	pdata->power_management.doze_interval = DIV_ROUND_UP(val, 10);
 
 	return 0;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

