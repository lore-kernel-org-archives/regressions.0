Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043672;
	b=NUo3MuZIE803vfd/bDJzEoBfDxpvgItkV5t7t9yRkaPwu1Bo40izr3wUQPP6aqbQcvy8
	 lq3KrokZtspVexmYzmB4Wc5B49J4SeVs9kuhN1zTTwgduY2A0qoyLiQl9A+k2r3HTdaLU
	 L2rAtCx4V2so+d9V9fpVDv3pOLtZ/qPlccFnQorFjpyJzbQ8KvlzxlnFnTUQyJGX6sJYJ
	 gjC1QMt8MQsNKtpU85xBcZvIYZi9Odvh9bJ/I56S+MQgHhMErsN91LTyRA++stvyeTONU
	 PqugNm9/Pfs0AhbIJPPL+IUCBVIpeaRoGGXt1zH7q6dnkGPZ6IA9CmFOMceyF7eUCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=t4VC+RW4zjIALroBls6qQaMaHIcAppwv2VFAqx5ErhdUTCZnf3S3RQTF0afBrq+Dwn7M
	 ZpvVaWXdbiKpACOXYvS/+qsn0IeM11+cgY/G10cbMBx9C4op7MHPKu3GbNLCPhLsJ8LnP
	 d5w8aAI9YJPWBDmlFe3a9h5lcD9AE+lhveMTDpXh9LJWBF6pRu/MYqcKorKlvkr1y+EQa
	 zIp3r9PPSsVfC2F3ktpqdwMjk3IgWK+LCFF0iwSX2DV0WHeK02Hdlh0mxrKc0Wy4+FdJL
	 eXXMb4sECRwm5DCiQviCb/pRqXWkF7jmtQ4GsF01p6zN1RbL9j7J2+m0wkkl3JbBuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ip7VAtXY;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B43606A334
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B43606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ip7VAtXY
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1525052a1so789687a12.2
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=Ip7VAtXY70wUy0XCCN3ugA70qCSbp8wZ26Zk9OiRyO4GzahxFwL/eWPvsVD86OFplw
         7Eafvkq9ttRXOZsUi7V8GRfFR5ysomtn0O84JffppkeNEUywasDCVSjKY89INdBWdWbu
         T29IGtZBkGR5tlHrlUNM2xpRUSFHDF8lTVhzMkha7h1w8AgsrJ46eSUHEDulkcTv3WJ/
         sH2kR5cxuAMQwiGQpYLQB/3dOSeccnbpr8JFSwVdfdinfGQ7F98np3nH99vJ5eUBBKEy
         MTA5E2Py1Joo/p0C7CZPPmcFLXMJcjQa8hjCiXJa7NXjsEGI1EbPP2SpuhhfSfV8svuT
         7juA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=ryBtn4+/7a5upg7Q9EGCaiqAvrfvKaHIgrsoCyl0F1KzoLTcpYw3JvE42brYsE+vQI
         Vg4rSChmCFC9/l+mk+GbjXiiRmYrCPJbMoofbuSBQuNeMvGkZ/KxrlTpBcQ4Wq8u5gCm
         cXfaScjdz33TeU7ZrarwdETBP8NbhEvjfTJWCL4CgFmEDOglIfJFL6iEKd/8LkIkegh1
         UNXDgwNNTb6f3lt6MizRzaHw9gZj2kcrzWvstblsZwoZCyu5aIHGwYx4tUoGRVKkeI3v
         W0CMUuBeIbLEDvk96lMHbH4EUqp4BfXnum/37NlquXeoPZja/musOYlYOJopYS2+zuUD
         UD/w==
X-Forwarded-Encrypted: i=1; AL+hErHJTkzAUOrmFYLr1rAbOCQS0okokpysErSKSJcXaSw4hKX7bn6x9DW3SfqaRYr1sE4as/JTC8/SQjQGbA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH7IYc+X9l7yWv8WfFf2eGcIPW4UC5SMOgcrksSh54poHYTmzFd
	3FdSmrvpvUvZOczx9dhOENb4W2Pr6N7Nl+66mmVzUpJzjxXuJKgJLIl3
X-Gm-Gg: AZFdTZfURKr8VjxBW90Q7U27TpVqtsjVrItM/e9hathjBlOJ9lN5bFTao8LrogC4LBE
	G83UBq2ZHV/pCIXW/9h+mFFAeVGrCuWnTIsXtLVPbTVTjhUlPnNWvMLx5ph36XR66HvMhfYuCc9
	wGOj/xAacIbqdQIBC2v+iIXEC2zkacInl4KR+9p46MVuxxNalCvLCnv/EcSPrKPRthGLyW7c9mL
	gT2qY0Zf2x26XVSch3t6P5XN2pRr1VFiCmCv5pTa7snQbIwICpX3AN8Be25fbAWK1n2TciAwMA0
	t5scHjKE0Y4pl3ZNq463WzXNeVHd+s3VKO+UQlLa5SggCbqHfNQzcm1YH9Yw6xUTV0//+hV1NLa
	Xq0tFDoM6qfHJZr5QkR8oJiHhwELd/73q26Vlo5/ljvxK4fej7XFJbL9SQSwKMbUd9Ph6ks3U+x
	Gj9EepF0FKpuZJBAx0CdBpphecpRWEprKrkK/UGzZrr4BSY7SvzQN3P4LosEWd2t8n/XVrLQN8C
	lhI7XVWZv+R8NwtT+muHxyydhkbOxd0Gr8xV086+/P+sOWaAAkC9880vnDo6HLdG3ap8xEqAblq
	XbZS6tXv9xsMAAy2F6n+EQPp8PmMtnUP5sfU3m1zfIpHXE0zs7yFD+pLL3yp4nFsCX4xQrbXLhs
	zGyRC
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
