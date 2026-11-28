Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892345;
	b=qgxTlsKJEV1bA8tqVVs4GsOfER4Pi6wEROcQj62j/O0iO3RYA0FAdHkp62BHF6kz9vmQ
	 Y6EW87w4l5hL4oQR8ZDc6F0GY5b9QtaHEmCD5YsVuFDYeOnILOfcHIeVjhLj8r9NOWFGx
	 /y5pua3ll65fYTIngRrbmvxPMuQU2G7c8qSruJF3vhzhw+Jd9oxQl8VyTDD4Az/Knky03
	 P1uf0xrjn9aEcpuEQjzd/D5KESvg9FyZOy8pP7DKb5S23RBglL5HIWb/nbk2X1ucY5Pag
	 5McEBzaZCO/2hpS/eAYpFUaer7s729Cxx1qffBe/xZEtKVDWo7JxxgOjR/h1qwlMljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=11NTIPjRzJvpKxJUemKmZOBzLU3xuUobJXrl6QErVII=;
	b=4ORB9NHbldeqP408+/l5STusszXnIzrrkHpkwNbgPlUmkGBn4rn3YiJzoR3fBRUC/QKd
	 7tOkVH2VKzTycJywYwTcPxcRx6lEwfv1XKdRK+h+mk6DezA3h7MIoVZ+HDJvVaA3VLXFt
	 kLzgkYkuv83PTAMRohKVYYzZ9aUVipTxsSS6TOV10wdgEHVTU+jJ/uaicIcSWDlFrA3uQ
	 J+Zbk3cIUPbhJ8T9A8rqQ8a7Qnaj8Yj6/Mb3iYLBFRZzRrbRySqayUqHecqWESbVrJGQJ
	 1iUV48YDBOV8212/a53HV8N94W7aishUPXYFLozBfaxb5yRgXjlxSjDe3J7Jo3/mFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=VyXAfYo8;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F086606A321
	for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 18:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F086606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=VyXAfYo8
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b563e32936so4852251c88.1
        for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 10:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1795892344; x=1796497144; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=11NTIPjRzJvpKxJUemKmZOBzLU3xuUobJXrl6QErVII=;
        b=VyXAfYo8PN0mSzlDyHK+wKrGYagdBfLuZcUAwOLieUMc0uGhkSq4GxNBvkuYV/nACz
         xIWgpuD8+j8l6KegN5YQfdFGr7kG7wT6XoBHaoT0mnaoH0i8+W/zoH0wyUl/GfGWg8lI
         HQ5rH3U52KiHrdxlUQI7VG7y5xPOivJAR61qZZPT+gR2+2nPMjw0VSEl5S1NQXe7/Nle
         udEwAwo4OYIg76RQzN+DYS3qn5j62PTOYAMLL0DgGAEKZan5iad2TVYefSBI7fpFcgr4
         zffCzOMOLb9+w9Hz2/Rjo2vDim0PFzKbo9XJ9uqDj4bfsV7WRJketfNaRqzXhfZ5wD6q
         s2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892344; x=1796497144;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11NTIPjRzJvpKxJUemKmZOBzLU3xuUobJXrl6QErVII=;
        b=p0i0qZ+hV1MdmJjHz9xId0tlf7I5spOAQcoJmiWWzQWODTVkIk7wY1CFZHP3IOgnSt
         McvNVc0Vw12/VyCCUdXs4Fe0n6h+xLceRPS76CTPwatXWhB95BcQk0h8Q4E2e89WJfsJ
         TNKHlkgEziSh21fEGz3IPDd/l7+Stv5JLZwPxB/Si0h2Qv4/Q1nYf/DNyIDx79/WtrlD
         i5RQg9aAFAvDu2mmVjXDwjIAPnETTn0Scxc71UaSL4vMGWXkesVKHUuH8teIi44z61BO
         yEvkxZyflOjl+we7lxIC3bSvRJWvwgrlVAtWbperlP+pZw56XFY0qwtQmELOonqOyFko
         0BAg==
X-Gm-Message-State: APuU4Z+uVFDMX/U4w6jhWne96wxePgQwpc5mQk6W8gJB8zL1/WgyqDiv
	b5zI9J9TEtvzG/FHKdrADOGvXEF7RTKPRWBC8WDDHzwlmVGyHFSvnZY4ronB2PHDUfTPPkyL9hj
	CbLU/
X-Gm-Gg: AZFdTZdjYLKaXcRQtqUuh7iiO5G5xplf2qF3c307vpzybtwRb3ii+1lrAlz99GVIAUF
	6qHWJYftMZaWxU/aNUf8VfRb+ENbBTNJFK0fq8WE4BtpbqjYWhEtyN2kK3TcXkWBei0KOqHW299
	Z1R0zr8Gz2vFVcafRXThuY0+pTB0K3CgxfYHxlyZukkN9PuH7WQZ66mzxUKtDAreVwdb89/aZtx
	I7WpU0LcfVYtEc+QQTm2UMbWujFOVV43zGkcGhRu4MJa8ob38eO1oWB4b3anhZTuGUg0jqSr4EE
	eLGrAS3edf11JkJA7lfcWAY73tDKrcXdsuAY1UjwMsZGN1jcJek24fd+L46QcwPNiKx9hVrF4to
	Q90z/ak0E+M7BVjZJQNEuPZYgB5ynckQ7sCo9g3lLlpSZLFs458Ao3j6/11yi3HCGv6plbWPnO/
	ctZWgDH0sxz5yZmc6u0NP/loqTL9v0BCVg6nQECon3hyrOn3uUHSZBP5oLniHd7ipC9ORHGJ0ig
	2dzJLiL1R+6Djs/Pl33ZVaPDS6dsIeDYYFZkuO+f5/ydjUwH8VGe+xMUp2zarebnyXlCnnuqDM4
	NtWl9Kk8W+1UUZ60bwV/9bdCUXA9HEWDsux88Z/2f/I=
X-Received: by 2002:a05:701b:2514:b0:16a:c6f2:60c2 with SMTP id a92af1059eb24-1b55689fcb2mr25801702c88.12.1795892344077;
        Sat, 28 Nov 2026 10:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm44013848eec.17.2026.11.28.10.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:59:03 -0800 (PST)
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
 /tmp/kci/kernel_build/python/wakeup-latency.py.mypy_log (B...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 28 Nov 2026 18:59:03 -0000
Message-ID: <179589234320.273234.15340882774679334017@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/wakeup-latency.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/wakeup-latency.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179589234320.273234.15340882774679334017@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:eeb7ab424a05f62cddd2e312e091bbe4728e6b23
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  f93eb7cfc4bfa5d46340f360873726e3e77f2365

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b0b1344286e1965ecd5ce40

#regzbot introduced: f4585067150b85e33f60876149a6e742928da75e..f93eb7cfc4bfa5d46340f360873726e3e77f2365
#regzbot link: https://d.kernelci.org/i/maestro:eeb7ab424a05f62cddd2e312e091bbe4728e6b23

#kernelci issue maestro:eeb7ab424a05f62cddd2e312e091bbe4728e6b23

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
