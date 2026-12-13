Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130746;
	b=T3b1qORBGEfFKFLv6RTYk2o+QtaAwlOFWmZdVQDe8O6EEzqWyfTqsQFQ+kjoIoTIaObL
	 KdsXp2vs5FI8nd8E1CnndhfyRk7giB41ti+TcWFqcqFwAG+jMwaB8JGIa/ASHH8ROHSbO
	 cgq7bBb03Qa6zDa/u4fY6d+OOPr77MQ5Sy9kaLLpX3Zs394dhbX52ilmv77zbEOczqYVN
	 Szkfl8TSuTHSydKLSl5Q9m4CB6Uz3oTYcsG6f5CUJIN24+1Wcp0N8mva/YLNZKlngHPxd
	 bvdwJtH3QuBVW59MZn5793Zmw6k2alHFqbHgvEJIZMfzM9wdMyV+K+CVpeP7ahSEyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=vy/exe/qu/SxVlh8kVRKVo2tHYdwZi/D/z/+PtkBIrw=;
	b=e9WnLMXPTeZnoFsDF6MyHMIb7gUzZhZXyugV+mYcdYIlePyC6mZ7G+rQYOvHieg7bcVD
	 a8OI22veIEkpZtgTulmRpiXGK94j8/0u5saczJ208vIQBwNZ9ZQE8y/AP1i3ZaFCiAp5Y
	 H7UFGn4jpFcu3BMlzDH4hXeUrZdLZbaTu3jdeSnfgEwHYXy/ShtR0PPd9lrpxhUnHUsca
	 i+EeKEn8361lmtlaNYqvSYPgNQD+4L3ZRbcL8NPAUCN8r/TDB0ygdIOoE7r/9CGiGUNit
	 0vOdbmktZU7jOHUaYUzZsToYa5XNro2gyl4NZFYd3CaQ9myviVXFC0GoCvGKpbTqcyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="eH/fjLL4";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E8E606A31D
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 02:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=eH/fjLL4
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso3233396eec.1
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 18:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797130745; x=1797735545; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vy/exe/qu/SxVlh8kVRKVo2tHYdwZi/D/z/+PtkBIrw=;
        b=eH/fjLL4V2duCpzF6NH4u1k+D+PgR90tndDiPIgAf40YcKanmWglygG3Seqd6Ot+xq
         eQ+yQHa962g8tetznCi004fGEnszQbXq86qYyFfnXwGQsH0McvIfSqPZi2Q23uKMZvkr
         FsDzXpZzjgKXGFUl1+OkLERcoZ14p42kMxn/2Y/9uc7DpJPFmRZFVCRTqxKgO6MaGU+z
         oHP/09F5kkM6HYFss7Ni/6uOhWPgXc25HBXChD7q4Bzrx/54wT9KWZFOtxF9JYGzb4km
         on6dIcYA+G+rldzEuOmQaWwthR8dMltqSVw4Tnbcwe07ONmBmNGTT0ycK2wBR9Z89gpI
         zLwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130745; x=1797735545;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vy/exe/qu/SxVlh8kVRKVo2tHYdwZi/D/z/+PtkBIrw=;
        b=HBvkwQy4fFvAOy4NOpVjoM/2Zb3Zh0fxR/8Zya0FDBK2v4hTz4FNNFInKcRPsUMPL1
         uSAIXzu7mKcfTaVzh6U7Tdo/lhr3CxYNjMtkK4qeyKCCPuz9quDidVq1gD9tbUOf3qcS
         EuqHWkZKwLD9bbutW7ctsuv1j+CuvS9ZYGlYme7AQOK+LzaIGw+kZcY/TRB1CWo+yTjb
         CqTDoi2sZ5SQaRlPo3mFpl3P2Vq5reVDlIBVx2K/mLTT/mtdtDw1wPIUTtutzEMuCtiK
         ZWVWpd1JiwA/2IMj9hjT94j/7gfQV1Iqh3QZZlzeEZ+lg9z+jqqjQRqHvlCzljjUnPQ3
         G98g==
X-Gm-Message-State: AB4q+uEXO5Vppj1dTdGeW3fzanUntm+tuzfH3BoYiskn7L5eymeQs0hG
	2nhUOM0vGB6XAY+v9z3QwZKQNcF+WKH+dVnLTtQr+Rqnz8DC82C28ZUhZGDiZ9ubpQjjsmHNPCJ
	4vXSo
X-Gm-Gg: AZFdTZeP6SGNnUNd9H3JB6a3sbEeXnQKph+SwFQuQm4118LHNuweRtpqMU4FK4tC9xY
	CX3SiWNRjlwLHT5/Rr7oVA+76bz58cbqpSRA5IXDC0GbYHrQ/dzXq9xX0lmrFuNALvfylgyEhke
	jafEASqK0b9paBYbicWYnYT+JFkABlORfnC+U+kqQ6B2sL8cPpJ4qQEKqomehGoFj9VZI7Q2tWb
	zecJQsWv9xOdumJBxoVdyr8t8Ejc74AQjJLv2jryuQoei5nGF2Kfgo3xSIdoXkfZ3Z62ZhS6v8w
	7EPyno2SxxReHgMTj1vS/+JjU5pfEhrw/F0J4HboX8FDN/F7zunKPo+mGNzNopluvJ/zWSFkbX8
	18YRnAFL5pLPh3MYokGhxz6HjxirFyfv/yvttHTa6ek3TiXpIWzsEmo5iP2HwfAjurKcIaBjpDy
	Cn98bWR679EcCloz7K8Np6d388/Z5VyNQg1SyOCdJXWLOfAWhK0sh7ewpPNcf4GfJNclbustYUi
	ee25DEcYhBt5BjFc9ecvZuplmmhisE4E5fpkaJmgjddr0qi5QE/m5gWnPW/9mCMsg1BdGTIFX4P
	w29Qc4QZzCfS3VKhCUAbZZyPx0eMBtQ8GuW3vARAjvg=
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr2331990eec.16.1797130744825;
        Sat, 12 Dec 2026 18:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm10766502c88.10.2026.12.12.18.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:59:04 -0800 (PST)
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
 /tmp/kci/kernel_build/tests/shell/lib/perf_json_output_lin...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sun, 13 Dec 2026 02:59:04 -0000
Message-ID: <179713074388.122585.15353400990382575943@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/tests/shell/lib/perf_json_output_lint.py.mypy_log (tests/Build:110) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [tests/Build:110: /tmp/kci/kernel_build/tests/shell/lib/perf_json_output_lint.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179713074388.122585.15353400990382575943@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:7b8e4899f6b046ea6a49d0e7b55eb7ab13ff7c12
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  239844758791b9204d574c61f67b87e9a08c6b43

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1dfa881849c4b8720991f3

#regzbot introduced: 368c8aaaef5e76664339c54d364cd65e0a1970b0..239844758791b9204d574c61f67b87e9a08c6b43
#regzbot link: https://d.kernelci.org/i/maestro:7b8e4899f6b046ea6a49d0e7b55eb7ab13ff7c12

#kernelci issue maestro:7b8e4899f6b046ea6a49d0e7b55eb7ab13ff7c12

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
