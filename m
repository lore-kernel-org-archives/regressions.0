Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443946;
	b=DrZAk7h09SbiUNETllEbxFrfTYB2G2EQpuGe0EuG8Nc1/EQMKWwSGqGZF8UZI3Auro7V
	 jh2SAjCAHd4KUBDJ4x2OOaPfcsb4bz0ODgeQsz4znOH3XiUNiwWZbIKinlXKdrk13myXu
	 5VZNjeDYQV5fgHQTSRGyM8UoiT1gCBKz5bsoqZ4//l7LJrOcTS1DsbMyZ3L8miurd3/C1
	 UYxkC1myoOa/Pn7NkMA2JJezV2JTTAzgfES52OQdADaHyHsc/EGEoYOSkpiqESWiSqeiV
	 5zYESZKiH1UtfTIeL4jEsdLo3ze5hQRPtHpU9WaGL8fPuXT9O6RXYLWMsy3VS3Xo0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=FLhivQjjbNBZ+62zr1GnVlMH7UV544Rfp6gZz8YvzTI=;
	b=uvIen3wMx5EqmtAsHnwlGN7+DtpOJ2mkww2rBA8U+kcbN1HigsOjJ99S/mfB8K495Cn4
	 B8Fgl2ERlyzG7OSMN+XiOpAjOvYY7ZdUqfIydcr1QPpEI7ohB6+G3B29BhIuIEgrNhi/K
	 8NHFGbC/4EvZmb5vlw+tdfmopYKwyT4VNSlcJMTp9v7vWJcUjVJ86iBwTuvAPeZDglk9Q
	 q75HsanuWoJlR02LWoXiy2mequZS8D34GWDWWn7dddGfG0aEidI7KmFcoCJV6bz7JGRy4
	 Ujhdzjg52eM/pZUXLDE7cFlTReB3tes7IRsIJzGdp3gjCVYVNXc0CsIoBWi0j/FsTXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XWDRTbJI;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7FA606A338
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 17:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=XWDRTbJI
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so2868169c88.0
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 09:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797443944; x=1798048744; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FLhivQjjbNBZ+62zr1GnVlMH7UV544Rfp6gZz8YvzTI=;
        b=XWDRTbJIxivTxnViB3rcCku8qDmXNab15F+5efrSyZ8VMTYtTZqmedNgUPXLrn6mRh
         Yihok58g85x+siL81/xF1IBXpypxtVfFJZXFIiwmflMnDOX8XfulMI5EyIOGmXWLEU8l
         rjsxLW8RpTLhgnQLoWrjd4KsiPfRNOaED58iPn4PVXZ1eFkCkvJPG8gaMglI8NWH3bFw
         8QLCgTUMZkklH59kDMTt3p6XGupo7icPM57GOGuHm3bRg3Bw8NKyju3/LCMF+mopijSP
         iaDM/otHahKxOZQiqbJpXBp/wHYym89ymNu2YrR7k+iJ+OnGT/jbkRaqBSVtsxBszY1l
         uuhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443944; x=1798048744;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLhivQjjbNBZ+62zr1GnVlMH7UV544Rfp6gZz8YvzTI=;
        b=Rr+01DWb5fNACNjMuffmqpkVDb2PEA0u2eXlSrOj4P0eIAEg8A+ZFuRfgm7T7s1wqN
         D0SzL3+S6Qny5j1yPJ53SXRdCvdee7io6GWW1ZyZTTXdlIohNYKb+J3v6iPHPkfRmpr7
         S6B9v2zps9W6es3PnH/yJWGojnNA9jrS+mhQoM87RIdMQWS26vQYR3dWk6XdljbDbCRZ
         LoAE/GInJCEaFNWk13b2ViL7Yek8Hj0MxPaVtc4kOzF5CXfafmsYY0G6AUfwu5RUvUCS
         9yLuv4BN76UgZVustpxf4xXst5BfRHDADHU2hhUPwU0Q5yLlZvPI1q+VMKR2ltM3XEqL
         Kudg==
X-Gm-Message-State: AB4q+uHeSSZagS68SB8MMYkUe1yKLPTkK6rsUHXFL13MQNkrBPdbWcED
	tWXB3uG5HQOryBDfZmNhHrJzORhan/KhI/rBjg8/yE5JUdJMj1fHBNpvZUZ8FWNaMPhftFmWhR/
	wYJp0
X-Gm-Gg: AZFdTZf91hw/+M4auIzQom8uSF9wUBykxzc1IrbLbDlocfxG0YxeGySC1z8ZuzxKLMn
	mgOS6/rh7R7SngQlq1Bcc1G8r2fSufGaEQxyGprqQoQTRUd0fkX/P+3WRCdR87DzWDVHz6ue9Uc
	IgfZeX5dGKQJMiyZiaXgMlQw2p7HILZHq1o8m/Xxz2aNxBPrPc1LEMaHE3V8lAQj0HC4Gb6wT5m
	4YKmCRAavXLpagm1+d/D4gdOdqOEZuRvz/dMLWLiJKDGZpHr15g/zI7Niuv+ClLhZVpSQdM6cfy
	HADSjwG3xAjcqX/s5vwRAM71rxh3ZPiRyMquKVGcQUSD8CfnCjTqePkBZsqMf8vbKwAY5QZ4vS4
	G3ijXyAzdzt+FXmaq3kN9g6Y5Ag9qsheN1P6p1M8pKC5Zc4wKYDK9iJRcPAiE0ny62H3ttwNtmI
	y5AWrDDpm1LPMyt91wddUvOxEAd4H12o02fEDVAOy4UaMrPqDAmjv1lf48vE8tamykhgD1YdbQz
	XDUCz4+cus+v+1/mP74oGBWvT7NI22enfCfBk5WoeJwMGFnx/L7y6N2gOmqAtXc1IXxS4qYM+Vd
	suy9gzaf+IYSdvnN5qqDPph8/lxCsTpjU3DXfwPa8j0=
X-Received: by 2002:a05:701a:cb89:20b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1b8ebb0d38cmr2602888c88.7.1797443944100;
        Wed, 16 Dec 2026 09:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm11622691c88.12.2026.12.16.09.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:59:03 -0800 (PST)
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
 /tmp/kci/kernel_build/python/mem-phys-addr.py.mypy_log (Bu...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 17:59:03 -0000
Message-ID: <179744394323.319132.6736295120924687413@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/mem-phys-addr.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/mem-phys-addr.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179744394323.319132.6736295120924687413@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:0db43d27ea5030f68b8828fd8c9ae7711936de81
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  0f2b538a0e6998c94dc02dcd241df4fd668255a5

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22b5e41849c4b87232d870

#regzbot introduced: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24..0f2b538a0e6998c94dc02dcd241df4fd668255a5
#regzbot link: https://d.kernelci.org/i/maestro:0db43d27ea5030f68b8828fd8c9ae7711936de81

#kernelci issue maestro:0db43d27ea5030f68b8828fd8c9ae7711936de81

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
