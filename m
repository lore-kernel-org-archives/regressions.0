Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326390;
	b=lCMdCvRnFeXIeX/q3WxK3OVb+gyJlj4NOQCTEHcJXFLlmIycHCACh488vX9qSq4xbAc2
	 GqU/5CvB0l81RHGdsF4+f0uA2Cm4FoGYUIiHIgyi+LWtPcC3m1zkz2Na4IK7eBYjcncD+
	 7XmmqPkcxjYwEfztC4GrvIWjRP1GmcldVldYVGc3cU83FzUreyO8htJqJv/M00hVUoDjQ
	 RJFLHODlRs4dq7iy9g7Z6M8U22LK69nkqjvXdh9O+ltdj7gNtCJF2qDsxCeGgwq1IKGcx
	 1oyWSQIiM0oSKE6NZxf0JA2B9YT9ioDft8LoVUoEQUeybP+OsM+KEDg3coc2ks5KXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
	b=0eMtcNUdKW18XWuizxhqAf/nkauIqjVKS7engUJn6K7tEolY9/RQgFJuSwxLWurNtWcx
	 OPx+oYzKbzJQdmI3plEnGXDMku9aLMrKzrkysKDP4dZsfuD44STd3EDqQrLKgwd/zjS7H
	 f662Jwy8PE71uDjTUUgqiF3p2jQTsL0tYZhyHHvJ78OjJBns5iHIjKm9mkDrGMq9+Vwxw
	 UycIlOgI+069RmHFkqWsfAyHtiVu5Yh/dDGijbGFXuznk8gtEQmad1vAbitkqQXKpkFnW
	 mXugMF9X2bJJ+bG4ls2fJSq8G1jWkaxFs/X3rNV/h038mrx5685qkgiKU40RoL6pxIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV4o2Gu5;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B06D606A686
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B06D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV4o2Gu5
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2681114c88.1
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326390; x=1798931190; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=UV4o2Gu5TYGWY43W5edJz88WJGMlEjrgDpvt1uqhkG2n92A1owYSojVHjHhHsgTwJM
         3oelNiBUe99BQHeL0eVR72NtrLcETpH0DXS3XVfT249sZ5QVAFVMTBiiWcsENfmfmudh
         I1wnmc96Bn6U6LGcsyL+7ieNCea7wD+PYUgsOR6FKGg8peDHldvglk9qdT/Z4lZMxxHz
         +gpS1LBhr18Q2kS7W7INOLCE2fWKrUmOjqBhcP7DIVrY8K1gOcE2csHGwKF0alPAOJ5u
         WpxJt8UvrbRbtt4vAluLIfmyFISKcPuxqbyOg+QR51ZaCOvoy0SffAT4i3TlLuEYicGM
         1pLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326390; x=1798931190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fTxfTPCzmhBVQi/oRZZG0hTJ9UKNDBjw9uDx5DEcTss=;
        b=v2usKETSVuxHy1uaEUdkHIM2ORJ0K/fsptioBT9AIoqkvdZFJ+ceH/n+5EQZsrcAtV
         gmgecbNZ5+4exoOU9s9mVqNL1BVMj3Df+JtmNXz8X6KQT4eolBZEdm1tLi60Fqiyq08A
         Qaj4ZjRa64Fp8HNDo/j/kEHFxf4P4R1LiAtaJ5oOPNut6H0kVhEcm7KvAVymub+ZrSN0
         rg34xgVDNx1ZYSmHMWn5gJYb1FGOzjMmVVEqRbljYFwCslGeeYc7OoZr5bUFWuA9nWuu
         ZY53hQ7uGjEK2VIrPiFVj/4YX313EEHlGIqJaVEVcIQSCKGySl7t6stWz+Tfj+W/7MdL
         Wb6w==
X-Forwarded-Encrypted: i=1; AL+hErHQawf0K0GiBaq+S3gJCXej9mCbY2zYEv38pRMPH+poWlKrkP2sfzEYjWjiB/4cl0BdL85rLfu89QBOew==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbm1moGg3+50oiXiOEazX7djpbl+/BibMvwRpyQOERiSUZ8CLT
	7z3DXrJC1zDCkcxou3plv/LlyJ4K07C5ywLFSyfEOOyz0v0HvK1XO0al
X-Gm-Gg: AZFdTZeZag8+oWd/5o66xKgE+Hlu3km/Nw4dZH968ZXpXOUe4/nE3P7P2I6oee60G98
	6Q0aO9K22FppyIyZ+HTkXYu/VJMwB4sfPuxd4tP+53BRo2cSqeSTp3Vw3BKzfg6Hyq4vO0hRGZK
	BVg0NNyja2e/giFRhoFqE4ne4A4aCrDhCRSre5+SQmiQ0beSteMs3QK9OICoIbjjBmAHAvRCWdh
	pDGhc37b7keDdxmnpHHDSsV41y0NZCZmxRR2OSdg5zMOHTt8GqBAqqbHT63Aaa5EhBtimVR8xsv
	PIgNWcHySFdfyfab10IOhJEyCySOoi6Ug6m81RSrQNyrrKhc2X25mJXc+f4CaZ51JtVf0PiEiLe
	dNyVAl1G5JODYEbwZ74DQD1SaLBgXtNq2ktL6GwQIIlX05iKCp6it1uP/VOqEAyp3Yhxo4w8LGq
	gUrWT0bXKqxhIZ9zmDZzIj3/tBv1MSKM8RCLY1L8h9UVkGCc5KsQ72rGcu668fZ73IZr8+sZY7R
	txwgVJ93ZwRWiCaB6DSJ+scuw2s1p/7BvtLwtKQLokUPG478HyFdGlysg3FtYxKCjWlxid6FlSQ
	eb5P6gcEpv6w3h9DS7k6vKywr4w04nbaOUfj+0dU2bqcDiuadelyunppTKlzvA9yIaX9FZzntth
	iWe1FaJ5Oy6mYnxVJtaVBZzjezv42IcacjrZ2Kw==
X-Received: by 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr13807894c88.25.1798326389527;
        Sat, 26 Dec 2026 15:06:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:28 -0800 (PST)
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
Subject: [PATCH 2/4] Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
Date: Sat, 26 Dec 2026 15:06:19 -0800
Message-ID: <20261226230621.1562985-3-dmitry.torokhov@gmail.com>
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

rmi_f01_suspend() modifies ctrl0 in place to set the sleep mode and
clear NOSLEEP, relying on old_nosleep to restore it on resume. On
SMBus and HID transports, resume triggers a reset that runs
rmi_f01_config() before rmi_f01_resume(), writing sleep mode back to
the freshly reset sensor while functions are reconfigured.
Back-to-back suspends, such as runtime suspend followed by system
suspend, also overwrite old_nosleep and permanently drop NOSLEEP.

Compute the suspend register value locally instead of mutating ctrl0
in place, write the cached ctrl0 directly on resume, and drop
old_nosleep.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 8871f85437c4..7d8d3a91b6ae 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -129,7 +129,6 @@ struct f01_data {
 	u16 doze_holdoff_addr;
 
 	bool suspended;
-	bool old_nosleep;
 
 	unsigned int num_of_irq_regs;
 };
@@ -632,26 +631,18 @@ static int rmi_f01_config(struct rmi_function *fn)
 static int rmi_f01_suspend(struct rmi_function *fn)
 {
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
+	u8 ctrl0 = f01->device_control.ctrl0;
 	int error;
 
-	f01->old_nosleep =
-		f01->device_control.ctrl0 & RMI_F01_CTRL0_NOSLEEP_BIT;
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
+	ctrl0 &= ~(RMI_F01_CTRL0_NOSLEEP_BIT | RMI_F01_CTRL0_SLEEP_MODE_MASK);
 	if (device_may_wakeup(fn->rmi_dev->xport->dev))
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
+		ctrl0 |= RMI_SLEEP_MODE_RESERVED1;
 	else
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
+		ctrl0 |= RMI_SLEEP_MODE_SENSOR_SLEEP;
 
-	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
-			  f01->device_control.ctrl0);
+	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0);
 	if (error) {
 		dev_err(&fn->dev, "Failed to write sleep mode: %d.\n", error);
-		if (f01->old_nosleep)
-			f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-		f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-		f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
 		return error;
 	}
 
@@ -663,12 +654,6 @@ static int rmi_f01_resume(struct rmi_function *fn)
 	struct f01_data *f01 = dev_get_drvdata(&fn->dev);
 	int error;
 
-	if (f01->old_nosleep)
-		f01->device_control.ctrl0 |= RMI_F01_CTRL0_NOSLEEP_BIT;
-
-	f01->device_control.ctrl0 &= ~RMI_F01_CTRL0_SLEEP_MODE_MASK;
-	f01->device_control.ctrl0 |= RMI_SLEEP_MODE_NORMAL;
-
 	error = rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
 			  f01->device_control.ctrl0);
 	if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

