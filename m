Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178227;
	b=KcqtLb5p1vYYWVT+PO95kzM6pdKT3iGqkhWPZsAZubOLTdapabYarG8XymBgkQQOxyo8
	 4O90i5JsyX7cc9azdbIKQ40coyRZWWpWEA91F2i8y81Yx3YIxL/gV1cdQJor5Y7qQdoqe
	 epMGGFAferh1QoNUEjEySsu0l2L4qLRE+yfEbQvJGxN6sWHq6EMtFejcghWSEJoB7zPU7
	 Kn2aW415HBW8Ww/HL97iN5UyqP2CTS6judugs/+dUF1jLtqAX7gPYY/fWSR1q0xCzwysf
	 HdeRZ2I4T49VxrOhBOBAAfeOSSj/Ntv+dyxYvPjJzOMVDj08zlHQTUWQBVMSSiYZqyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
	b=a/zmTzX0iL1vrDXvzZ6+/hLOKodpwiNLkuCum7KIvPvv8Ps/dvbrEGHlA+5DbEYY7wlA
	 RQK13exVeAkZWqgC4rhSGv6+CaiBZOb5T9uHR5gQL6fgU16aHAoVwP5XXKBqikCXSBKBE
	 juEf7E0yW/TbuAPVgaslJBB4MfvuHXU2lS1n4qhP5UmKytDYFz45GNJoDcJJMHtpu4h/Q
	 En9r0R7QKkSVuDbqZLUYhTwiToMmKdgPqkIZ7elJ8/mSOy25G8LWbZA6KZsxb0gOZuIAy
	 /0a8Ep8uPBk/o4s2g03bLL+t+ayB76MUC2kqc6Do8btCLLlbiNwJqz1j6Re8B277Pjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=floating-gate.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FBF606A31A
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 05:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4FBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=floating-gate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f22973cad1so1629653b3a.2
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 21:57:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178226; x=1798783026;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
        b=Rtv5Mqot+A+7zfIVs0a4kqEhOJPgWprVRxLGN8TMgDC1EJEI+/ZwpVOgpv/LsF9GF5
         jX1sCr7P8nmRoFa6WZrTBJ5e50wd4hdlNtimyIrtdDwTwjWqHyw7UHLYgUKgmdU/JYnU
         syXY6BwheOG9vd8ZbDc3GyfOpiLBuOcSJyM1W46j05oI7lGbjrV8Zafkqe+e12FTKkEV
         r/2SE5ZNDkJr/h+kgsDZFwTlyUuHgyP31VPo6G3at4fY/t7TKCG6FmbZiwPKbeO0UWTe
         4NYWOl93NQFCibVjStqW06mlYnc8+nJ2JZsZIZF0PjTPJVmFaADMGQhqnmIStQE2FHYm
         +Hvw==
X-Forwarded-Encrypted: i=1; AL+hErHp3TxaLaYEKSK5ibNPyuRcsxY6Fib0kVm4r+8S8PwNr26XLfhb112t1Ph2VSUMDsMf7b5RDKmERDNOnQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFPsIC6bSvq7J8Z78YOm4nthgmG2KCkQw+WJLdB+j+1UKOJLOYL
	vcPJm9w3KIqDi8ij5Swlo//xUe9++o3K5JWGUrnAVNir6HxbSloam8ewEsdUpuZV
X-Gm-Gg: AZFdTZcw0s/utsxtgUMckQ7tTalNA9SXK47QuGiS0wBqbECJiDQh5YOfdBvtrEpjydw
	+EqBX7ZFNj0l7WmFSox1ptis1zjI7l/UyiVr6zcUDQlxQGLzcHP6FCcKr2b+jt/D31Gs4jo0V1V
	HH58Ft7r1CUtOJpdpyKHJX+ujJLI9lloLjO7S211cAE2NXWeExMCS6s5Ujrk9cEQ3eKADoNMFSr
	0QCd61xm+LMU+YDbtBdEHqnsPGWV9dDcj5t8AstOKAb2cEVn5TT3fa+tH+EjXFLmyFdt7swryP1
	I+mEL6k4+EjQzRb451B1NpzPAT3/ZQhn2cgTDvKznmLsPvCLwc8UQobk70BjNd/20DieXWKzsJA
	UCH/VLZ3FzcyuioaqEfeNkFXmvFFR99CK4Y5vBqJGNvvhFg+BIPgzMDjY1m/KDl4IIi0mgtJtoG
	x2uA/Sxt/K5U7J3lXBnXLTiS9q+nyzgjg8EWwNLsB2bAWBC2i/eM5qg7ck76tXVClwgCrBc8QKh
	hl15pt7utv2SyHPZVUxEaSnluf74Giwvdq989LOC69p0tZEktm8Qq0eDmpzTt6YpdMbzvKSg4YT
	KHpd6pyOyKbj6VqtQp9mJFKhEYupXhhIbQ+5fz49zoye240ixG+hhL+nC8LNAsb8jSFWDG5wCgy
	Q3sSVh6FYcUqiJN4=
X-Received: by 2002:a05:6a00:1882:b0:8e3:ce80:8f2b with SMTP id d2e1a72fcca58-8f274dc319bmr8713246b3a.40.1798178225956;
        Thu, 24 Dec 2026 21:57:05 -0800 (PST)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com. [74.125.82.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm14197041b3a.7.2026.12.24.21.57.05
        for <regressions@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:57:05 -0800 (PST)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4709359c88.1
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 21:57:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmTPSFFMvmHO/19/ocef4349KIXafOUT7+AKJ/x2Gb9fRKoZnOj4TqD2d4pyTbPYGSoCA1ZWWkVZLeYw==@lists.linux.dev
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id
 a92af1059eb24-1c9b731b864mr10088257c88.15.1798178224800; Thu, 24 Dec 2026
 21:57:04 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5LuK5LqV5a+b5aSn?= <kimai@floating-gate.com>
Date: Fri, 25 Dec 2026 14:56:53 +0900
X-Gmail-Original-Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
X-Gm-Features: Aa3M54ovFNezdjqZcK4jfK-BDWplrc1s6KOSrLtgrZtjr5fnqEVUDjt1GhPrICU
Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
Subject: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, regressions@lists.linux.dev, 
	linux-sunxi@lists.linux.dev, linux-gpio@vger.kernel.org, pmazzini@gmail.com, 
	linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I have confirmed a regression in Linux 7.3.11 on the Radxa Cubie A5E
(Allwinner A527).

Test results using the same board and USB root filesystem:

  * Vanilla Linux 7.3.10: boots successfully, SSH accessible.

  * Vanilla Linux 7.3.11: fails to boot successfully.

  * Linux 7.3.11 with e7876aaca263 reverted: boots successfully, SSH accessible.

All three builds used the official kernel.org source tarballs and
equivalent kernel configurations. No additional kernel source patches
or out-of-tree modules were used, except for the revert in the third
test.

With vanilla 7.3.11, the LED heartbeat was observed on the first
attempt but not on the second. The USB root partition remained
byte-for-byte identical to the original image after both attempts,
with no persistent boot logs. As UART is unavailable on my board, I
could not determine the exact failure stage.

The culprit is:

e7876aaca263bc59982821b2c60f5239976888e5
("arm64: dts: allwinner: a523: drop the PA GPIO interrupt")

This commit depends on the following upstream driver fix, which
appears to be missing from 7.3.y:

c91d61f68440579b3cf7d802e939217c336ac938
("pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs")

Removing the PA interrupt entry without the corresponding pinctrl
driver changes leaves the IRQ bank numbering inconsistent.

This backport dependency was also raised during the original patch review:
https://patchwork.armbian.eu/project/patchwork/patch/20261210152926.355111-4-pmazzini@gmail.com/

Detailed test results, kernel configurations, build audits, and boot
logs are available here:
https://github.com/canta-9142/cubie-a5e_7-3-11_regression-test/blob/main/RESULTS.md

Reproducible NixOS test configurations are available in the same repository.

Could e7876aaca263 be reverted in 7.3.y until the corresponding
pinctrl fix can be backported?

#regzbot introduced: e7876aaca263bc59982821b2c60f5239976888e5

Thanks,
Kanta Imai
