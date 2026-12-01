Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155145;
	b=uzoeneg2eE2E4QbFh4GeKdRGD4sM2Pm3SZzaj8rdcqjtjo7SAhp1jrgz59LxTc0Wu14m
	 M1Decze7lsMxOZ7c8xHXFFDTJiJzGxlHn3n7xKoELyfXvueaesZP4vg4Bph7R05dpASbA
	 nMlgYnUcz62e62RZ41iVu82LaljCgpRFecTA4Ca3DQqYzK3p+AIiiq1+7THKwplcYRG4H
	 ZyVAUDpTVfALH0iqaQHRCwjFZEf2+mxoiH1ocgemYHZmKumgDqtSeX8CHWSgFoYLPiTIl
	 lzDxxLXKj9Up9GSfawSBWmpTIoRfnuqWHNGe+Lv5hGGZjehPjf4dlMqwhMnCGms+e4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=zEWPeedBe5y1FlgZfHvcYTqpURWp05lp2BNdE1UHvJg=;
	b=d0JoGLWPZ7Hj8hL080rzSbt7WyDlODeCdcr+jUnLVV78TDOuRvuJu01jgA2hMeWjBLyl
	 SKT1JWph3OTEvQnakqzVb9iiZu4vV98cb1XBc1G86+rf2JMq2bFDKOhOgHUq3cyiKsNIa
	 ku/gE8hXRx+gbk/swrpnJjWkOElPg4asXvmt/0LVafN1Tfkxl9PvqHF/Vi6wbvpYuQuRv
	 0exISjbfoRmKbWkGmSNdKdyD0d8DwTkBN6tLuCLz0jVjMhYLg4/wWPg4rrvP8NPwf6rAW
	 Kej2LVYASMf8FsME6mRP/I0VJeCJrniRbwqQg2ZuQFjm9tNEc1FLORtyjgqFr90Cxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b="Fz0/YEri";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC27606A31A
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 19:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Fz0/YEri
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so17021954eec.0
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 11:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796155144; x=1796759944; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zEWPeedBe5y1FlgZfHvcYTqpURWp05lp2BNdE1UHvJg=;
        b=Fz0/YEriJNU1Qa0HhI7JxgPbf92WRtWq8ADafNlk1DksjJeyai0eifcKckmi/kTYQF
         6LrrfUAVU0kzcCthQDXtHMvAdwQ8fcQvjibWT0L75FY9U8wCLGGGGzjXvuOoMsnUL0aC
         BS7fMUhUjhdaY0wF4ApTFI923lLDgEUF5AgOmkeslHqj+TOoPStRk4gwSXRnVvCQxbVn
         fkN5iOmO05/DUoe8j0fIajMzc8nMjjLdvCjCIBd5fep/u0lKL0xNne+AA1D8VAGzyJv7
         rWW2YrAdBIW2t9zuHVxe6gygEtkjKwoOxT7RmvOvSXXzofjOp+H6GO/SsQBaB+uiiVwL
         GDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155144; x=1796759944;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zEWPeedBe5y1FlgZfHvcYTqpURWp05lp2BNdE1UHvJg=;
        b=WaBbZwB6CIMubDx9iQPBiaxND1sThQiA1YLBo53VrSlUKsW1XfoD3raiCX80RXZZss
         077VwYJQZWG/sFMGkSTEmQmRB8bCFXymkVvvF0dhRltuxN86oKUOXMLi05lB/kUkj5+6
         TNhXrPutu5cPKaYU1L+GaLPL3WgrXe0vHyNnvP2fr0pp5hSQ4XPErdBsBdiWQad5gtLH
         fIhKZlquPD4IBDHKmc8cbIshfUA7xwfRFAH1j8i+NpE3fJXGrEq8yaP1s12lNrplisnd
         dbiHy6iVt42Q7KWNCMAnu1YoGLSV5R0gk2PO7PWhMcLYxPh0MVJiIDogCk+nIN5slPs+
         TGOQ==
X-Gm-Message-State: APuU4Z++ZAue0Z9QGiy0lDIVnLcWaSLAsJpE2P1xqadKv+SLXebR+hWs
	TARXNm6k9M2IDUkHnGvzzm4+DEkLJn+oOrHgfek56LPWlg1ZCKSmFJl/Hf8oUAfR2vczT/1SIvf
	moV91
X-Gm-Gg: AZFdTZeX1JTWQduNDgoIxGqxdgRmjP6kBwtpgQIwR6/2vcMI5zQWq5/1S3WXBhbKo1o
	obX9bEJYGzYhU9AKr61c8yUtt4o3KvXfi5fslhzGhli7yECP78k5neu+d6hZi3zcze1iASL9M/v
	hWRv9lnRw4peiJLIi2snTIjN96ptAXzWif76S7XUtZkINUf5ymXiK5PVRjGi5omYup6RFmkKUcq
	X9SyBMgm0C3I9aAxXT8IeDk+lZ0FV72i1UF3rMYXI/61R2WskhTBrAUpSAmNOGi/Dv0r9C/osrC
	CuBLoV/IouNZM6e8gVtOqECYM0kTuYgZvMC58C71pBGnjorZt57pnb6qlL7N6QWEsD0z20bG7kc
	VhJo2I1wyuq+oIMSuLSfqU5t1e7Ou9OhQFrL4jfD9CJbueAn1XLfo9Rqlge8gDKaTDaShe/TanF
	gKEf3IrSBh24v+J3JY/2NKCAvGb5Vs7TrsCmsU6pCyV648+XA1W15D1qpFJ71q7NiZbziUDV95P
	6tJN14EG8KWleNPZGvkVdvayJU3IT0WsrOhxITf16FqHaF77RZmib16bBXs9SepaCldArW4wKXO
	n8FN6lpAq+hT1/sxygdvbfm3+DHaoO5/3yW/2dXVBDY=
X-Received: by 2002:a05:7300:881a:b0:385:8aea:11bf with SMTP id 5a478bee46e88-3858aea13eamr43133842eec.41.1796155144143;
        Tue, 01 Dec 2026 11:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567daaf70sm111332877eec.28.2026.12.01.11.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:03 -0800 (PST)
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
 /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log (te...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 01 Dec 2026 19:59:03 -0000
Message-ID: <179615514331.437299.7293676207604131092@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log (tests/Build:110) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [tests/Build:110: /tmp/kci/kernel_build/tests/shell/lib/attr.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179615514331.437299.7293676207604131092@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:170f63cff429b1bef48faca2d4922d74243b0b19
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  693c2e04e3f1d4c59af236e1211b7b8cb165a790

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b0f0e1a286e1965ecf5d1ae

#regzbot introduced: a30be8b2de97d6430a91246d7d72e36a3696c2fd..693c2e04e3f1d4c59af236e1211b7b8cb165a790
#regzbot link: https://d.kernelci.org/i/maestro:170f63cff429b1bef48faca2d4922d74243b0b19

#kernelci issue maestro:170f63cff429b1bef48faca2d4922d74243b0b19

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
