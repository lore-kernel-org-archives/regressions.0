Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533946;
	b=lW7zRnqhkg0iqveIIBvPHx1KYhAvHoARiBIeLfKpTYRCx3RZpKw7tAaOHivMZp1c14+L
	 7aMwjh4hatHCSUpbUkp6/qOH8zH6S/rSgfcC8qrwyo1ylKuVWqxTAbcOLnWFklRsnj1Sl
	 4k3DmsfmaUSNhspbo+q0DygiY/rZlzpeTBeIrd7KjA4Q2UK/NxDJkWK1FAUO5IuZ6bBHc
	 6X9LHe0yN/4WAgC90FE7yhpvf5V+2Gbh85Lp/yCtkZid5fQhOvXILPssRz1Y472lq5Rai
	 3LXh8z57EpekjszBKS8v8Q9DN1srPKHvX6YpncMSyAYOFKPzRKFYUCTLzz+LEurrwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=1PccgOp2zLuIqqD+NWxwzmMlv7fqn8X7Xc2F8JAfxUM=;
	b=C9qDf+v7p8Hg36gPNmrQGUddaSckPPa16hLmE3ov0JfKxAWc2mDdIw4rzWjHgVHDmQC+
	 Z1f5+x4e9qBjPA6b6r48+6i7BZJ8P5eJOjt1LEBPyXj8AI2BenuQ2Wa5eUWi+hnTwYdKo
	 z3W2ZN/Ext8YvQxbp3cBw0mQrxjVaKXyza2Hg62lfpOPWEBkbHyuVOR1Wtmo4cwnA97Nn
	 yPy2dG2mFObjd0mhK+bEwpBXLBiOWB1p0928zHN8ibOjxiZdvY5ATsprS1SBtBsNr2e5V
	 UloKmpPl2Wq/+EfG/WXTlhxILxiUZL10rNXB6ebmetkMcTA6IzOVy/8PaIBVxEHFQ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=AdKiVw4E;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6A3606A323
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 18:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6A3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=AdKiVw4E
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1459394c88.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 10:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797533945; x=1798138745; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1PccgOp2zLuIqqD+NWxwzmMlv7fqn8X7Xc2F8JAfxUM=;
        b=AdKiVw4EIj8mObM+vdpBYUSouemSa9E0olJ+2apyFuNsvT2E7WwHmZS3gEgOjQ+rUI
         neZXewogDb8yKvLb1EcvBXACSksL41Qre6I8s1kYGIhpMTW46eopFTEZb5SMdxENxqYj
         K7Jpmv7M08UxW/8xIJDxlWolLK1lBE79bt6zXeoUDwiEy7PDpV/WN+vviboSFkYjtUPj
         dYKIpZpx6ptAXVIJ80kaM+OOMN8nyvR1BbKwVNtmyWd9zY7EO8pymWo14oinD5gThKBt
         E8VUQFNuLgGfTtz3B+QSMLSMieCu0udBYQsec3cQoK0xn10Fe97UU9d5m9fb9lHqRJAU
         9SZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533945; x=1798138745;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PccgOp2zLuIqqD+NWxwzmMlv7fqn8X7Xc2F8JAfxUM=;
        b=oczmI6kHlPI+7rzzqnkQLhmhn7RPFExnO5XANVcBUztwS5yu8ISLC5j5p4oi65Tsvc
         4Qw0LDsCDhmyfKTxOKwmYuWaC5FTWQCWMrOjdqFe3iAlKEMjnzcPweujKbBnKci0b49S
         PLw0FpcdwZJxcahzUNyuaWZxTy3t2tJcOvaQxJBg8NeKiBknpGi/fiMO6pdx9Z7QPoNz
         J4QLv7kMVpTEnU/7f1mniRnIfdahO9m8sHKwqQzedRD+tCJo+AsdRIJbOA9ebs3e/v3G
         5b8XEhN2+IR627IHyX1nNhQla6MGtrCpOY+sUZV+ErWV5fFKp+n1QYTO3rnmDP4jXuYI
         Bi/A==
X-Gm-Message-State: AB4q+uE6YX99O3Vkg8VKgkD3DiLjZaDivEHTrRsCyVCEm3Yl6mfDdFpJ
	QXLssbKRkGpl9NGbGU1rhnOF/+fN/E+inoxlbXESE5PXThBUSxVM4FOY56eUFsUVBt8=
X-Gm-Gg: AZFdTZeWedOoY1ALff3hGp8CllfVH4JcHVZbY+8IL7P/tp3CU3zqnpOVP6fIEu573CP
	AZGdAb8h+3X3PE7b9/8NWzrlF4gH7mXLIvM3WryhrZ5et6kfqqxrnZyYNmojOS51Y8hXjtNnMVE
	INqCxVOugf9qp+1LVb3QGYTPy3nxPXc9nvzLjXKrHAk7KZbbsz3TutclAyoytyEA8zNvOM+FIYc
	t4cWd5X6M9UG1fWQS/oIwTTYUYbjkuGwOiBQwQVpv4i5gGYuxB1NxOzEUZj+3hRJpiu0W0cSyO3
	wp7n1cZAYOMb3QLtoIK3DiNmmH5++NJe6exPIGqj/grfrwoAPrwGoXmIFBcGwmOpvwyHuJgdyL8
	krf7SSAwxX6geu0QnREw1SDyyQVHtVU5Tj5uLJxNNuj9zsN1r3cILK0td1/l4tVMqp+VzYSVIDk
	RAgKlaim7H/urduLFvlCPJlt7r2+uBQsan4VlhoQU+0Iv72JxT/kyWdaIYewfm9VWyZpH0Skw3A
	DFUSjAcM7dx+Kb8RBUNaQBlTvicqPIJZodwXCnWWaGC9B3upeXM4KRF9S1Uy4PeZ4oBer7SRB3L
	hd/uMDLRBNDtOnBNE7zaZ6XOP2/MVrn3zvL61FecIk4=
X-Received: by 2002:a05:7022:b153:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1bc0a2241cdmr2595593c88.7.1797533944676;
        Thu, 17 Dec 2026 10:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm19353789c88.5.2026.12.17.10.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:59:04 -0800 (PST)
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
 /tmp/kci/kernel_build/python/failed-syscalls.py.mypy_log (...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Thu, 17 Dec 2026 18:59:04 -0000
Message-ID: <179753394376.375020.10948290744845791217@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/failed-syscalls.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/failed-syscalls.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179753394376.375020.10948290744845791217@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:087c98e278171c6a1b1c38546210602be09632f3
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b24203a503285801335efed

#regzbot introduced: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24..14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
#regzbot link: https://d.kernelci.org/i/maestro:087c98e278171c6a1b1c38546210602be09632f3

#kernelci issue maestro:087c98e278171c6a1b1c38546210602be09632f3

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
