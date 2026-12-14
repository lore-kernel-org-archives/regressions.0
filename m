Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285546;
	b=KLm0ZmF5xmMC6D2rvEjkrLh/upX1HDKphKcUP2/i367qJ6PzVJQ/xcgWh43rA5kK+59h
	 86TThcX13HShxObuzw7NVPz53kk9979yprQxb6stJbFAhSZFUrZma5adOpCzRAWkA3DZG
	 /Rl7vx87alFAo0el4ARl90z/hr0WheDFBkupHa7ioovHx5vGsdhOWBPY+ASVg5cftJhs6
	 mYPBEfXRYA47eWO8+BSmhQxuK9VeNssi3khMn7vg8sjmh6NVMTqIAlEzsplto1AT5oXwg
	 p+97C8fb4zQ5gnbTlOxFqf0imPuECnvoat7A8ty2Wx5vWFwJAQ2sPq4cYKr46dSkHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=MMh1O7gZsMvpgl9LNOgGuTcrUgQCW1xc51ouAg+wYao=;
	b=UokE1F3oTCuuIjisKuH5aixWmkDY02vgtfiBdujeRk9hO65xZt9ur26b7Ax7QB0GwHNU
	 vAsP300hlGEAa6Z/QOjHQhheyvWpl7E4jMYlnBcguEUtjZridmquBCFh2ggnITqhjORGY
	 yrErYs4WJhscEPtF5eaU7YuL8AAn/F2EdJ9avi1OeHK9vaAkffzkQJJplXcniFYDMZW26
	 gh+Qy2dO/o3omyrM9ytOFHZLN/X6YnzTMKCq5FsUNq805Nh4ZshETV6QXmUtqoZAb++0u
	 VNj87siF/PuqiH0KYdGmibGZd/7QKBREiqx8QyJSsyunPkTRnkn22ok1npHjeQwVtBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KUWRYDum;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE592606A321
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 21:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE592606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=KUWRYDum
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so35257eec.1
        for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797285545; x=1797890345; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MMh1O7gZsMvpgl9LNOgGuTcrUgQCW1xc51ouAg+wYao=;
        b=KUWRYDumujzjW3s6PFK71XBTKAGWCgTDyeVqTkfCtTbUXdul9PVOjJw3t/G9CWcqab
         L/KOt0+PBwp8D4+1/S1MQIMPvXQUhJGcg8pCrgmFSmPJTeUNDM0IFhrnPjvXoCYbSiXH
         XIA7NlcyF9T9pDpKU/ZoIUGd/GxzwiBAID0fZn7wq43qt/JaPrH4upY4lP4AM5I88AJd
         bjtGsB83GvdR/XVwZfyypS0eUnGwA4mpipZbhEm2IvDZH91GixuKbCitZgLsbpb4dXSQ
         5vLI2T+3mkPU6xZ5EdjWP9UivX8AN71oWbNIxVRzjbdaUMGNiwsMSh3Z6pvdMzpmzCGj
         oJWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285545; x=1797890345;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MMh1O7gZsMvpgl9LNOgGuTcrUgQCW1xc51ouAg+wYao=;
        b=0MuIqz/uIN6Eq6FIK/TINUXA2fu3Icdto0ksEHimCVR5gXw1pOq6MqLPspm4fTrxjm
         p5riP2wRK3C2RzvbeLGtja41HJLW25w0WTKUPljZ24z6VI1XPfgLBjrmFeT/VP7YcnG/
         TxPHEk5AGA8eQw+JDOXz/hmIbqiWBalf2LT1XHhkxUk1WfGGRxXswIsRpdPuqpjY3wIv
         jrZ+X19QUPhDH6iaYkeQiqmXaOLro5Rqk16Ount1rMK1DCmWbbsBkhGZ+BmuSZQEdVWP
         zTnhjGDvqAC7VLwZzSmOfRWJTeEHwt1JThuC0iGIVPu3BwsWh/0B9gd36/4IePj42k2F
         9IbQ==
X-Gm-Message-State: APuU4Z8DOdYJby2MmAAq1GiQIqZ/jgOlyGYAjzjg8lD+wZI3Unl7nhcU
	3wsXr57mSzj3Xay7VOb6/fwjnBHYioZxMXDK7P415HHkSo+LmJ4snTZxV8o8JxfZgKA=
X-Gm-Gg: AZFdTZdMZaZxrB86HSal8pdEA/MG++/n8kAO4z8vvwXwpjeL8bPQZ47pMGtdGmLxUzW
	lXQ+suXkWKwg1fMBmobiVOAvh5a3R6UeMJQuy0qM6zZEYKDqzI2G1GM1i6KqE8J72rDjLr6ximR
	Zj1+r4519Rt/FyrX4Yl/tAffNJAB1tX1dJ0u+4sosduvZZ9Z1RDonh1v3RxmZpZjXfv+ZsZL4E4
	rjK21FQkSb+lKZ53QEv2Xgxc3mIJpYoc0MsYdhH6qRaGd1YLHtYXfEHzHIYm1CCZvfyrauCV2Sd
	oE4sN+P72k9efplDJMfID+ff3ottzsecxHy2jk6PKdusL1o1Hn2Ze4McIwYsql8XvwNv7YfYuOe
	gOr7sND0EhUmU51lQokQlVkvquDZhg2DWPjaTgzifSe+/NYwmcR5+xL7qmr3KSSP3cBOYcqMGIv
	0EmozxHCTdRW1KKRLO9WyGpwae+YFn+FRenO/dILX3Evc0WNIeQI6Pirzf0+nY092U6BRgKpuvm
	K7A91REmbOEkYx9bvR056AifTWivH869p0KtFcdYBkZ9xjW0NmuKq8L/v9DyzqIrTZUV8d/cXZM
	BYD05dyOd71fIsu4KsIcyw==
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr8472903eec.18.1797285544644;
        Mon, 14 Dec 2026 13:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm31057862eec.17.2026.12.14.13.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:59:04 -0800 (PST)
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
 /tmp/kci/kernel_build/python/intel-pt-events.py.mypy_log (...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 14 Dec 2026 21:59:04 -0000
Message-ID: <179728554363.219005.15128756412677337195@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/intel-pt-events.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/intel-pt-events.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179728554363.219005.15128756412677337195@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:99b5c2c26898cc9f1311e362a2c10520b260245e
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  741be8d29b7ed4f9410ff8e70589e93b816f150a

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2044391849c4b8721948a8

#regzbot introduced: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24..741be8d29b7ed4f9410ff8e70589e93b816f150a
#regzbot link: https://d.kernelci.org/i/maestro:99b5c2c26898cc9f1311e362a2c10520b260245e

#kernelci issue maestro:99b5c2c26898cc9f1311e362a2c10520b260245e

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
