Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428746;
	b=eEW4j+Sg8MQAy2EyCveuhS5vmrry5qCVCZbWORBYB0ijlFTwdPx5AfY+PjU2dWpE80LR
	 Wqma/SbZuphRwnXF+KnYMPRktiIWsD7ZaSuec/P8dqB1FFzXVXsq9mpuaRw9VlFPdq/TA
	 PtxiUNljZ5ITh0SE+mToSxRQS5PKG8/XprdXVsbOmZv0UamyMll324jWYJp+lDBLkZT1A
	 eKHVCC0gQoYv5tyeC9Mz36pk5JsxHuWOK69MctUk2lndFLVaf/Oa+8fB4WEL+w9VPv1rr
	 /n2Sj7IYSH2K5uPcwW0a6CgPJF4ITegXSJtTK8w8cdMDPE5y+R1SDKEcWNpqnt8sMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=AT5Pa6u5emQTcRvJA9W9J4YlSlvID51/6mtRnIxJRZs=;
	b=mocX2vmmwgKy5WDaYkbi2Hx0nQRLa+g8gldHAfrpQuzNegmWsAN/xx6XbV8TsSX5/T85
	 WrrELE9GUYeBPZT6DAS5CdXpG1YR5ucqte75ybnqE5P9TJOT43N5iubWdfjJFu+r7NU2O
	 9USESkCoMCC/BBny7JLcrs5mw9Y9kxyTf3Voe+/mm6uwwiO9h/ioC6TAJxmSteKG2pp22
	 kW1g0bnWKY82XmCg1a5UKfkkCEcuD1hJdBnt+4Agxv4pAQ7z4mlMw5fNrzjfjQkkA+F0S
	 nX0fE/FQDvN3jM6A9fyrLvtMAG+TpKJjDKuBYZ6e9vwy2gIlEP+DJPdQAKWHDSImZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fCGHSwZA;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA716606A322
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 23:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA716606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=fCGHSwZA
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so2457297eec.1
        for <regressions@lists.linux.dev>; Fri, 04 Dec 2026 15:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796428745; x=1797033545; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AT5Pa6u5emQTcRvJA9W9J4YlSlvID51/6mtRnIxJRZs=;
        b=fCGHSwZAmKGzBwu7V7D1Bah9tW3xbj91RXWoAJtA+PkdSx22t9WvEX6ZTJfnsdFVQN
         p8+TXxb/pIspFw+fHirK2oe8na8D/sITNEpDRakq3i6sfiVOwY3SdyUCUmH2axJnNmc3
         qzkN0mv5HiVX9PlmyIJWxXao9jW43qwNp5+I5eWgm33m3R+Om/7PuKMmLeMERmHQAMGQ
         RSrcj/UZCOfDVf2adotQXTQTtvCCz35ooTQ/NDbhTUT0PJ7Va3Ao09DQaNzDOtZLbxlV
         +PsV8jbwhsNLcesWCuWDPc95H0dMTSDv7+bhKzWdJucfKobaq37LzMo5nk4gN8xTSmmI
         /afQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428745; x=1797033545;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AT5Pa6u5emQTcRvJA9W9J4YlSlvID51/6mtRnIxJRZs=;
        b=WOTfVR5Kw0ySHXa2++7+2t91aQh20/troQl7WExd3N+oeMTiTwRObfnsndo0Vp3haX
         ZQHCRp+vezGVvUegUVDZTMBJ4c2Os8YhIIvsb+fz0EQmdME0THoRMEpajppa0xnXKGf5
         RHmln6LNxyjDAgC+IEoDb1XPbcHCjkrESDOlrR+PuVQzvW1I20YZUgvkKkyboQpP5hGZ
         blp3IKTtOu4wYBDHrXzYtKjuMwlWS7HYruRIPUUo4qATo/tzXX2FdTYI9PzMb1OnUZPu
         JEcVTUYC+4MpPXNBxnmNDGdsm3QC9Xzeh9kCM5/BMS7Zepd+XXBwxjioWd+5eqA0XF+m
         uIJA==
X-Gm-Message-State: AB4q+uGbe4HBvmcVN4ZByko7s1qGCm8eRScBMZu/BtI9rAwAR7MN7M/k
	zCq0iv9Bdi6zCxrL9SZBog5F0lk+q7P5NdgEfVTemA5aMEM+3ay4PVUDTxBTzOhaWxk=
X-Gm-Gg: AZFdTZcdaKJk5kEm7S0IXt6j+rtEEICIcrszPh6GuJQhi2FOpwy/0dH0JP/T0xd6Y3c
	fBM4iI112Eghf3+kc5rJ4WduBcLa2YP3sG6YW0r2Cz7qagMBUwbM1Pyuix0H9G+BRCR/qL/yac/
	iMkFr7JvhAeoaWyqvpMXgXpmvx2xTsUBNjYIPuJtaPBqXC1k4pnXAtIKL8KpjtvHQuLBBEqUi7P
	59CbebKiZ4qyanf2C9fISbZB34ayjmQ3c7AXX+EARX4fAhif1QvhXMgYOFhMLITQOwOoxC98hds
	4za71JdAvvNA1Oaz5wkHopdxVQlhRygajtHIs5rntQwSfA2HxflnxiHb3RkgmHZuZCtoGWttYQo
	/VKox8aJMz+MhFA4bkiV8DCwHtNzBG/oBoIbjw2PrI0RnYZtidgiBAkpHBfOlybPT+tK21w2gCy
	/WV/86BQPiG/OGZIxAFPBVyVRGHmAj8qZOZfiEqtfsk59mEBIzuKto/G2DHy2jPIP5DehXzI1eF
	TFEMavIpZVynnsnreHkb48MTQ8+IaOgV6s0Edxqa7Tn2V1P7dDSqEqg/3ZweZUTpMB/p1KA/H8f
	z/22gskNd/pxK53cXr4e4dk=
X-Received: by 2002:a05:7301:7d0d:b0:387:217d:98d with SMTP id 5a478bee46e88-38752151bfdmr3172205eec.32.1796428744646;
        Fri, 04 Dec 2026 15:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm13204765eec.2.2026.12.04.15.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] mainline/master: (build)Error in
 /tmp/kci/kernel_build/python/parallel-perf.py.mypy_log (Bu...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 04 Dec 2026 23:59:04 -0000
Message-ID: <179642874371.608835.11538435914421459315@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/parallel-perf.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/parallel-perf.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179642874371.608835.11538435914421459315@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:24f2c421a72a7027ce27fdb12525947d5b2c085f
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  c3500c5ef648855b0063e763d3847688fe68711d

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b133a131849c4b872a8d7b3

#regzbot introduced: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106..c3500c5ef648855b0063e763d3847688fe68711d
#regzbot link: https://d.kernelci.org/i/maestro:24f2c421a72a7027ce27fdb12525947d5b2c085f

#kernelci issue maestro:24f2c421a72a7027ce27fdb12525947d5b2c085f

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
