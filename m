Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207944;
	b=GdtnTNZ9+RhFQGFE+j08CN9tbx+ZiMQlYEIbWGX71uiEVTxuwxEdUth2pdeXkY25AXId
	 XEQENSdifie+zPMhhr3T+QN7LDsKoGIpYNY4dE91johk5LmRK3hL5CijiRpfgZIWzI4AN
	 eSLwna9OsMjUfQfpEX7J+QpM92GOVXL4mMrNQ6Slb+PYhHlQgZgLLXgCC60ih6mJgmbhl
	 LV4HLElmnTyBQHDZsbtoM4Pxe4d6wqkJGlaPVeN+tAMPf+aYbyPDvVQqvEFZRkuUb1z2/
	 a72aIYfvOq/NV6wk81ZaZu91DT2A1vDPXvQYIdnhmC4szQ5MPDezodyWUoHXMVonmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
	b=2TCSz4diH7AvbeT6XGBHRJOLj9KK/75xsnDT5sVGP6vmQOL+PeRTgPW5BynhlNU3oMF/
	 8NggKEABtBNkxPWKUxBcFUH7mlY/xFuC30nNjZwtTsalB7Fy+o/D1iGZbzSCSK65dNHuE
	 wYoqStmIi5zBqowf4sgE4vZJ0Je3LMpL4vIoKAgozw8zs/zWTxxlApuYawMKDCjhARRaS
	 bxvcMfP5rgzhYGYzjbxec0wR1kZZMKwC5i7W/9iWU1adpbFNILpS2+TH7Q1nMTLvwaKIV
	 tJ0LPZzCYFBIpuFz4eCMc+2ypkWwebSvMC5wOWTB95jeqPWu8CyVqnEsoOPB2DB7S+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dMzu5ONL;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0226606A33F
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 10:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0226606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dMzu5ONL
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so20924297c88.0
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 02:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796207940; x=1796812740; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=dMzu5ONLI3WSAn6brE6sJkExTSGh1ZPiKeEWBt9dLMR9ZawwnXZsCSSv+KiKmYNMrU
         lVBi+4RTZOtr/ognYSoekVKQ5fOZgrM0deiDm98Vfj3nEqeiz1VlEpDF+zueU4I7cTdU
         nKyrQYDmbPW0huIHyNLleYeajQC1rJjG2/jvzxOA/1Aaw59gC3Sn2F6sEJWTnCkHHjoN
         bp8wcznbah8faqBKiA/SDQtb8Vu3eGRzu0NMXNot8W41/9r5uWWTarl4MNWmNEGNbi7r
         fEMh/iNzIkbTuoA7sLzUUNfS7SUHcHpLxfDt+5SlnNlCJPxiGczS3SuBe3PGYEeqR74v
         xNaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207940; x=1796812740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Jnx+CB8Xf6i5KGRYDYpLtnxiB51uDnJMr0z3mV0DCU=;
        b=vsKNnyBLBvR9mnmQk9ijGn3bxLh9haTSFnBpIP39O/CsddI5rrXYuxn+u5Uuby6I0m
         iN6q/mHRhP6chRaPJJ1F4bNq6KDr//BV2mYkPtfQM57Z7aMmjSV82Tj16b+HYKS9lZzx
         8K2XzVB5u/+hS/lQZYJ3ZN9wsRFIViMLv6Sv124ztueY0KyGCsGiScPDvdE2srfDqEno
         KyfV1PQrGvQh+Gr0FwuLvfflXD0fyDCPO2sJXv0yRTCQrAo6Z7waZoAwaPfrPsUlVXMO
         zLz+nfG2dUYwmZ3Dvt8tDn2I1nncfTpKTDHO4z1y5COZEN59SLBCrPv47u8eqeEUrrfX
         QQ4g==
X-Forwarded-Encrypted: i=1; AL+hErGMCY0eOmQ6ax6Ih0P+yvnP+8XRVHOtYAJdFCT5ugOd/CvMszGnTF7Tl6O30VXjt+Es4hvbq7ts82lXMA==@lists.linux.dev
X-Gm-Message-State: APuU4Z85S+pYZolaUbHO64RHbTmz9SfVN3otrURG7tD+7CtbSAK4rO4Q
	8Azb6apQgpjByfoSOiVrh9SRRVT513eHkLURVH5Kdv5PBWwabWzZ1DB2B9ifv/DWkg==
X-Gm-Gg: AZFdTZcLucXMgE+EgwgPidgUTQZKqff8vGAV1XArStJrLa2oWjlhGmCWod4ujHT8w1O
	0M+1qysUNSi9VwQEdy2OkMmOi9V/cQePtXZ7pzIVg/HcAlirs9atOskOz0/8bXwxfhIUedRRH5D
	pFCi74+daPAneT23xSe0E009jSKjseizWQb+mXPC1y5QYt4o1CtOO6Rehg484uBHQwrlnefWO8Y
	PH8CLL+Zd1XnvWXt/K7lvhg7bft/SgZIa2HupRYhaE2/8dVoyO2Ej5cmse0HXX35Sdv+SCWi6oo
	SPA8KF4KAYm/uNcTvKx5iYn6nv6Vm5knIpFXlV0m2Rn3KVEN9++rWwK05chO3IHy1sy6a8f0bsO
	ScZw7vrV4gMfaJMlAkxMLYMPllKJFfDBumwzGcKVsR1vO7zR0Ren5RAh7AqYEO1DJFsLiIyAZ93
	AMdqvk0Gzqukxj8UV4oP7i0v0JzxIZGyCjSTWM7c6zDqVP3vk0COpkeHeUkdSfLdMnnWSh+A6BK
	E2B5lLRouCSyRGuFRwzLtZRcc8H0AfESAWIBrkSrSyLV3hy9JQciiBaZbeFoX16wSocZ8lOFQJS
	0j/x95Bs1gPd9qYMKEBlrskf54n65PC8xbcM3wc7hxkMqYwxDAYch3FZDnLb6jjEHtRjO3pTh25
	F6vLE2kHwP/iUMYi3kg==
X-Received: by 2002:a05:7300:e9cd:20b0:387:2d4d:596e with SMTP id 5a478bee46e88-3872d4d5a9emr3714965eec.38.1796207939833;
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
Received: from cantal.lan ([58.136.75.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm58172718eec.4.2026.12.02.02.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:38:59 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  2 Dec 2026 17:38:53 +0700
Message-ID: <20261202103853.3885406-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This reverts commit f918e380449880824c415a39214b553aa7f64d5d.

Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
This exposes a bug in onboard_usb_dev, which loops in deferred probing
for about 90 seconds during boot, and systemd goes into emergency mode.

A fix for onboard_usb_dev has been posted [1] but has not yet been
reviewed. Revert this commit until the bug is fixed.

Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
Signed-off-by: James Clark <jjc@jclark.com>
---
I am sending this revert at the request of Thorsten Leemhuis, the Linux
kernel regression tracker (see the last Link: above).

Tested on a BeagleY-AI: with this revert on top of
v7.4-rc5-48-g693c2e04e3f1, it boots normally.

 arch/arm64/Kconfig           | 1 -
 arch/arm64/Kconfig.platforms | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..dc4292f29a7f 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -196,7 +196,6 @@ config ARM64
 		if DYNAMIC_FTRACE_WITH_ARGS
 	select HAVE_SAMPLE_FTRACE_DIRECT
 	select HAVE_SAMPLE_FTRACE_DIRECT_MULTI
-	select HAVE_SHARED_GPIOS
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82ce..c52dc955df5f 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -37,6 +37,7 @@ config ARCH_APPLE
 	bool "Apple Silicon SoC family"
 	select APPLE_AIC
 	select APPLE_PMGR_PWRSTATE if PM
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for Apple's in-house ARM SoC family, such
 	  as the Apple M1.
@@ -336,6 +337,7 @@ config ARCH_QCOM
 	select GPIOLIB
 	select PINCTRL
 	select HAVE_PWRCTRL if PCI
+	select HAVE_SHARED_GPIOS
 	help
 	  This enables support for the ARMv8 based Qualcomm chipsets.
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1

