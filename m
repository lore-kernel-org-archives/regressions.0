Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832121;
	b=a81+qIMqBZC1dO+fbu+E+PAG1BCBMv3wJLiOmu/VEKx5U4mTI5NrjVQwjw5WkTxQmqCj
	 ojUCxdWejp/q2NEiV4lEmEvNeKFsElru7ssx8SYZ6wz4y4cfKYlXWdO7DpN7+A4u3r2nb
	 fjylZFDvMQxCAOEfBlsp8BNh4DCRPe0KaQwpnHqt8B9vRHx1E2qp44JdAX0ucwbDTkJa9
	 B7x/zvM5R/xguANRIWVV0bq5O8C+WozL1+1hGHnWNSFJ7VC8vN5Zi50vv0q68UpH0iebm
	 68ZaiJRITUedRpxt6c2Xi4c4dAnLpnn2WGUNkaFTYOM6MyGlnZ/pDFAEBmWwToFyfLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
	b=ztONAMybQ/63vAEr7SX9c7AlmsLa31k0AOHjpRoy+D1BGAiQvRxqTTeWf2jwjYDavWD+
	 CKhQFN/7rTZztUs3rudi4A8vKrGA9CfDoMf+DPVqjPkMe32ywGS/8k+t9hozaYFByPksV
	 ttZdutvGHdjfgnsma331nBifmWbe0slqeoi+p/2KhDxKUkSRvu3VgvHGpMReptILqlC0g
	 jQeWNuh7f/iuW9U3v5BPeW2gS4Xqe2wCMb/DgiN0uUGrYNgFxv6L63bGOvSZq6Lyl9Q3A
	 8wm3VmnW+UsnIFGqwIUX4xXHGJHI0WaTAsRQ3lOlJMM0P1MfekBhFrVpkTWCVcDH/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNG7HX8J;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B8AFE606A31A
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 05:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNG7HX8J
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso6904291eec.0
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 21:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832120; x=1798436920; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
        b=DNG7HX8JmdWan+YoWWM5JtVNOryVi8jrLhUTTrmI0O1Zk7QlPe0KSVJSiwpP9z+kDl
         NCLQToJf7B1eJugu1ejoAWLIFvpmM5lKllqCXyiW18aFlvIGqHpG21M22tvKe2tSROwO
         t9rza/pbXQj0XRB4jxkbzn5aK8Drj4XNvlIJa/G/bEJsxDeYwWSLoSLa97/AZJaZwOyo
         WiQlunUGrObZfHKDlWM+FenNrKhsCcBrAzAEDjkWsg2JXGeR+JXJaDjwZGRvaKfkTN5d
         CX+7avcOYJTWLfS46voKxed/8DVKT8FxV1kEnwZ3soBCKynLYnHbI7h+inkt3sXp64Gt
         NaVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832120; x=1798436920;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gRXSx5tWfGJSrGS+6QuCFpS435yL9rCnRlCrqjl5dzU=;
        b=eTrWFomsGkffG5yldHxsiapVkmR8z0IIPUYE4NFqoPJvvWGU4ucyeZoFCOrYnjJNdu
         H5SR8bBfSH1vsvAMEcbAW9UFKnoXQErjK0ApRufLt8KAKjERoPn7Ns90CxPUIucFeeJs
         1jEZXBA+6osvYD5Vu5UFPX9goteRq6aNOb9a7kCG1Li4DOYodrV7h6BIz6F0p6xCYBuW
         fFutztKbK3737HDfx9GKZoLZLsdnPzE76u2zcL/ZyaBjE7NFCKonmA2mX31gXxgc2lKM
         ecG5gIFftXeyYPp/jlIZEUgQIKrSpbS0yq1UdE9DIUKYwxgJXvpcIJ3Gu8s1Ffszv5w+
         3dbg==
X-Forwarded-Encrypted: i=1; AL+hErHdXujlv9WEtlyIwixZL39JGCs3SEtXiCn3ywdlO04kqoWmkuZi4o9lOksp4cWlV4WkSTDukLu80eJP9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uGfYPJ56+PEAfCFm3sGzcGt07Own5R2jI0XfrspTB8CvmVvBqoO
	PcttM8qZ6Wxs2CQnkK32SC6Oxx7YwBrwftymUSp40ztT9rdgKvN3D29dN4wtEg==
X-Gm-Gg: AZFdTZeLqWXbefmIR58spLxqb5uGoVrKCJwI6HzO2ersYkvW6MTxKLPykYghzsrC0kR
	f8vbJ19MjW1M3lvD81x0kHHfBF0pjC1PDl0oVIuOKmsNqGQKE6fPUkz5vU7dvNjDIOKaXwaAO67
	50+KzzXxfQYIiFrvzGM0WL4fT/smfB8IjoSAR0eyLFQgLSQYjKKdVesI8/mkHOvjA8KKu8WMUtI
	sv9JUxKRhmWMhkEnxfK5uqM9S6YWCV5sKGmbaHW6vaSlc4IvwEe5YI9rPc982ZACaU/p4txitsM
	FECmQl77PC8bu2iQTUwMpNPaNJcuPzaKI69EwZ9MVUpvUvG7DSYei+dH4x2kqJ4TYVJBhCQ5wZj
	r0dTvLTp/PuvFD7IPssEX2QNm7YSWGFvef7j3Yc/simho1+McmXYukQ56zggXQa3Mlco61NRnsD
	mo1pFP2lUUJrv492xiUXy+elLFdxfS+jtqNF+Hl1HeCSxeP5SfsHhNEFQDKsLIn2bVbN2HZPuiK
	kws0TIX6aXLX3HwA4FU1BOyi9fSEOlK+WVocgD/FHIP88jWOyrMkVS9U3oKgzEfvZNxOmK+qLw1
	MS6ZAxNRctP/jLco8P6+14+JUbD924Undyc+D/WUqV11HmD6x1blAQyHj6c82Edw/bWAfV03d8C
	BHnKsgA79SQHem7w=
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr8808670eec.2.1797832119724;
        Sun, 20 Dec 2026 21:48:39 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm20988207eec.16.2026.12.20.21.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:48:39 -0800 (PST)
Date: Sun, 20 Dec 2026 21:48:38 -0800
Message-ID: <728ed94266ddb69bcfaca30d9fe23678@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Naor,

On Sun, Dec 20, 2026 at 08:56:54PM +0200, naor livne wrote:
> I have not tested that change on the T490, and I have not read the F01
> doze registers on this pad, so this is a lead and not a confirmed cause.
> Some TM3471-020 pads are reported there to work at the default settings,
> so T490s with a different pad may not be affected.
>
> Would setting doze_interval for LEN205b be acceptable? If not, could
> LEN205b be dropped from smbus_pnp_ids until this is resolved?

We have similar reports of dropped short taps on other TM3471 ThinkPads
such as LEN2068 (István, CCed) and LEN2072, so if the F01 doze settings
are the culprit I'd rather understand what the firmware defaults are and
fix it properly instead of just dropping LEN205b.

Could you and István please give the patch below a spin, send the "F01
defaults:" line from dmesg, and check whether rmi_core.doze_interval=6
fixes the missed taps?

Thanks.

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -7,9 +7,13 @@
 #include <linux/kernel.h>
+#include <linux/moduleparam.h>
 #include <linux/rmi.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
 #include <linux/of.h>
 #include <linux/unaligned.h>
 #include "rmi_driver.h"
 
+static u8 doze_interval;
+module_param(doze_interval, byte, 0644);
+
 #define RMI_PRODUCT_ID_LENGTH    10
@@ -552,6 +556,28 @@ static int rmi_f01_probe(struct rmi_function *fn)
 		}
 	}
 
+	dev_info(&fn->dev,
+		 "F01 defaults: ctrl0=%#04x adj_doze=%d adj_holdoff=%d doze_interval=%u wakeup_threshold=%u doze_holdoff=%u\n",
+		 f01->device_control.ctrl0,
+		 f01->properties.has_adjustable_doze,
+		 f01->properties.has_adjustable_doze_holdoff,
+		 f01->device_control.doze_interval,
+		 f01->device_control.wakeup_threshold,
+		 f01->device_control.doze_holdoff);
+
+	if (doze_interval && f01->properties.has_adjustable_doze) {
+		f01->device_control.doze_interval = doze_interval;
+		error = rmi_write(rmi_dev, f01->doze_interval_addr,
+				  f01->device_control.doze_interval);
+		if (error)
+			dev_err(&fn->dev,
+				"Failed to override F01 doze interval: %d\n",
+				error);
+		else
+			dev_info(&fn->dev, "Overrode F01 doze_interval=%u\n",
+				 f01->device_control.doze_interval);
+	}
+
 	error = rmi_read(rmi_dev, fn->fd.data_base_addr, &device_status);
 	if (error < 0) {
 		dev_err(&fn->dev,

-- 
Dmitry
