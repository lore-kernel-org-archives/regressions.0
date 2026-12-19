Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699546;
	b=eQ+ihNbbEk4qxa4sMax/YYacGdbHigrgyej1dGzbWw0tHmx2iNZFloLZIuspf14rwEPq
	 wt4XBUY1w8OOHR8cUSiXGI/N82qFtTNA2mc6IjgfGAiGKEUeuFngul7PWP3lSSwVWI+s1
	 YVm1wxyiEsKiCqWGu6ursPS7gM+LD7gZOv8pG5I+jiK3ENR6pwO9E/UhDY9jysE2urZCl
	 pFbhxNCbgDD0LPbXUZxwsYSlSpNotBqUvpxn8NoiY7rkm4muAXwXAnzyPEsUF90JyIgsZ
	 LOMwqraBKE+/jZ0xSbLIAkSqxHWvd7U6Vde7VTTrenx9j/manBkoATTW9gFFRo5jltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=TPIPk0+MAHDULOMV4wwQjsWw3RR+hgCwrIcRJYpeolk=;
	b=QBkWhJKoPJZvV+bwtXepswCgn7Hkc+0qozxPkYU0C1RJtDDztunI0ZecpI8g6g2adbWZ
	 bKasfM3VNjtVOCIYL5rhuyJRyqm+fhwKAdYb7NX4x+pr3BGtBApbZSXvBf3J7PVKelL1a
	 7wnqEUtmzD7vVLueGz+JQx3prcEKP/v1eLmhfptBngOdgwrskTwGPedCvZf7ZDn7plhyj
	 ydK4pNmJhZSm08GB4lihYLmxZ7dLg7appok45nI3dlC0ms+hurQ8KKdTzXbRfO0rZ7aJy
	 KMwu5UxCQR0Yihn26Nh6zrwRByD3hf8jwEawEw9Hl+rewFXAGi9aQPn9WuKOURfG2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZHy+66kK;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C505606A32F
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 16:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C505606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ZHy+66kK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3876561c88.1
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 08:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797699544; x=1798304344; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TPIPk0+MAHDULOMV4wwQjsWw3RR+hgCwrIcRJYpeolk=;
        b=ZHy+66kK/C0qDzAke36s2NsIB0U0Gbx8XMDGmi/C+6TMhM9A2vfSjyZwlI5R5wBwiZ
         WVUuhJPF8CFdl7yUjtsF+NUogt5gFz1kekiEY5aBEhNnrxHLDmzw8ugLYTlhtd5nelAr
         dmQve4bF+X2xbXtdlzy82QBgoeige0lgzGgGWgiQdeDGal87AUE3CRTR6OVflD13h589
         IReyata3/eahzRpKvBPjEN0ryD9JIBu1JROynQNKeI17vex8G6IgX89lMqDQ3BRmqlke
         /k3K0+0gqyBkR/JCqYdankkZ64J3DZTYgo3RSMBzqD1cQ7vvywkWyc1CNNXFDWFJ5HcQ
         Pvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699544; x=1798304344;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TPIPk0+MAHDULOMV4wwQjsWw3RR+hgCwrIcRJYpeolk=;
        b=W7xdmGB1U7ZdTqjW/G5AAVhOkAFS/iU2VuWROuZ6jSNqZDC5tnaAigv/EIlslvvo3v
         g0nmCPS9PaphaI9YRWvn8AdG/MO/pDnb/R2b8tj5LLFTcqys8vSXlVpoa3AyI54yI6Sn
         tvx1Z6iEgaUP/l9oi305aAD9JfuMnMPCCdI6S4vMIfSQMINgMCUo02LZ0P9b/hpQJ4Zh
         MWrItHKYiuxTcBecqsPJ2TdXzExU0PTw2+QImPDr3pKYR0mOfunfv8TFMFfwqYDfQmi/
         PejMKXlEmSnlrAETMbCo49jxxUeMD436y8Zwl1PdqUAlro0ImsvFqcPjTlnGJAqRgZZq
         2BiQ==
X-Gm-Message-State: AB4q+uHen0/yuswNxubFq/V5JlLQoztISE1stTlY1Y3EDz5NjONihfhR
	FFcGkEs0XqG6pYfqgNkfZL8hdOs4i0KDJG6AA2Wnvxev24u1MquQDD74+FaA5zYS9Wg=
X-Gm-Gg: AZFdTZd+ymsM2Vr9THSOmH4aFoB0IfTpP+XS/cZE/VTGnXR1d+j9PpoaS69PoRl7y3w
	yKJlN4ong/e88dnoD0+i2+SSdrOaQStZ9wvjIKZUNTdsa/8kcde/gtcOiVAsY2Z6IwtIDrEk3Pg
	hipOw/NhYyicHZWptK1rT4kL/sdWEmyvPpDJ107hVpg47U/Qm7+ZY29T3leLv+ajS+LlW7SvHnq
	Sc5YBsoasS0pRlxXcy0IsiQSq9aRnnYwVp3NHOIcHUzZFFWe924Dk1QmcyNQSTQMttbuf0ROYGg
	ZDRlZpdJYPvrfyNA4XZvFgyv3hxWpAKU/Rf+L6o1X0P4vTZWqZ81z9OYOGLIIzeDQr5HCKiMV5q
	97zsjuvFC5Q7cg2ujHRb6t+IEOxgD9wSDlk6zUKcZ6MAa4IL5/FurhIb2IX1iGtJ0rivm/d2lRG
	WzAQqnizPgX6/Z3HOQWg8h59EcfxxUkAPP+d2GhfJtnGsR1O54You//fF0UZzkHy0ghtVmL0cf+
	6cOaJh0ThECcGQdFR4UTqUJdrDM1cjHoaluQtiRO/DMItxCwUexm7RiWl+Itk63LcJkDESItXfe
	xoSxMgFWpPT/kphAXysDCO4Wj+UDR8b2tr9MPHSRSPg+E+TwLgZDXzyHlB+bRdlI
X-Received: by 2002:a05:701b:465f:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1c14fa2d4f4mr2221812c88.22.1797699544187;
        Sat, 19 Dec 2026 08:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm7553708c88.3.2026.12.19.08.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:59:03 -0800 (PST)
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
 /tmp/kci/kernel_build/python/export-to-sqlite.py.mypy_log ...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 19 Dec 2026 16:59:03 -0000
Message-ID: <179769954330.479296.1985115773266487084@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/export-to-sqlite.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/export-to-sqlite.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179769954330.479296.1985115773266487084@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:228799adcba35331a15d8b445be3ae56056d8d45
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  21eda3ea57c561749b61dfd15776c6da0dd9dc74

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b25809a5032858013472a8b

#regzbot introduced: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24..21eda3ea57c561749b61dfd15776c6da0dd9dc74
#regzbot link: https://d.kernelci.org/i/maestro:228799adcba35331a15d8b445be3ae56056d8d45

#kernelci issue maestro:228799adcba35331a15d8b445be3ae56056d8d45

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
