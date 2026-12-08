Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749148;
	b=31xuRWhFDLh/UDtHMJNdyiJdkRIXI0nYRCxwxqC1SHP5jAYMZeRmnvQJBeAkMj6+RR+t
	 h+gwZ769p+g+dDpl0o71Rgf7Q1z6ZNV4CXG+NMxcqNJtTH2UwaZOYOhn7m3mnSeXzjsoT
	 xqLuHIcOtFlE2hht318c9bX5LkWNdN5Scq0g9nazKeVy0PmJluG0rFpqpJQzyC8nhcnJS
	 c1cdPnQ9j4pvz39Jkcm+92MOUWkFt3N01Bzl8Emvi0w/zr+o4o8iKDgCJ3LRzmpqNNUx/
	 nutANrQvASIYg4UCPGU2a2xtcMdT+hRUU3Bjhq7y63qyElJ3o6i19ZpzY5hGbVrZtgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
	b=qaVnU/SOod43NLH/739oli0USiNfXAugd0zHTp1Av7mMtHpN1l0Y6+mBjthzd/BCy18T
	 LpiojqDclVUjPZFgMJe6GurmnXbnJ1vlxPyGp+2+tnk/GICfzwORlLL1V2GiMbYfpZ3jv
	 8gKb77KeB+fZjQM7BXgpp30XGGbbM0apDl8wFvUICdzTWMulzFB9D5KmPcY1dNhXOCgZn
	 WVXqhD1S10vMaVvTkl2Q2PM3wNsIZsvI8atpAmfrygzbndR0/W+iTksReJh+dSdHzElo3
	 kiCVUfEdYTMuYIS1PKMEuNNbnMVN/ouETPdowT99+wpf9jlhovlKpDApbAAYylRtapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=F+TZBo6N;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396AE606A335
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 16:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=F+TZBo6N
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5474785c88.1
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 08:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796749146; x=1797353946; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
        b=F+TZBo6NxhvBbBOECiVoVX9dx0MYPHsJB8Ze2Cr3LFdGdCuXjmD8i3BiEgzUIhmoxB
         aFMPgvESkLRAOCpznXC01p8JUwtwTQg0F1Lus10VY3xoL0e7nCoSVeUbNnv4nVjN72jv
         /BIAc++RYflvd/+PKishz2EikJkhUgxQbkhtPfXGocbUgYECsjHg1vLcoYfnAxJLh2TP
         zGcJJImniDtMRLdtou/mpaBFrYc8J8G85lbhIjujyk0GelobeqLdWJkD7Bfuk0QlwIm8
         ZTJ+TeU8/ULc2Fi18bv/rZH2GrnPq/hfEN+nK6c4uZDimt7do9V/DKCgRX4ZKqHu2p9a
         6JlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749146; x=1797353946;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dS8GrqqfZbFnh8CzrRmSnMVWebVSXbm0muSyYm5+EBk=;
        b=1evGrHdoZqNXx4WYAeV2KHUu+kSm359/yPtibgQmg04dpKdBtFmzuFJIbGsmKhlUp4
         k+nOsS1AXdNdGdgQ35dijpXIjvnstWUxAQm7crYbzIwOB43FPVRsmUXJRjBRPrQ1bqp0
         BvyZ02ArnM8SaGb5r5czfdU4U28iYFu8kPoII6qCfgW45rLfQKbx3sR1tP/sospUBaL/
         dFc9AA+78AzPL+Ir9CIgDU+PtDY0D0WkT2zuxU4fhVEiEncdfEccme8YIFkx7Ure2rVY
         fkcpgCPWMaLdcFx0iqONRZrZgJ6e4S9f+PwN6fO0DpvrZy2IeYHLhyTQN8K4K4qPc7RT
         3Lmg==
X-Gm-Message-State: APuU4Z8BPqoMJ5hFMSTMQ+belZVBHcCpj3wMPKszoJCNmo2F2OXOtmNN
	5Muc+HP5+6ZEKzXUd2/0FDuCuRONsURqb53PHqXrzzjEPe4e0ViLP9AgHSSzZ+zpsyXrj0cnVj7
	sKYKk
X-Gm-Gg: AZFdTZcS7U6/TDkP80petXPvCfDitfLZmmEZwe30R+/GACoKDu2wEwGrrce3Niuz7Zf
	lqCoZ5qFT5HzuEaNk5p2Bhtc4Vji/cUB2JCOLpe5zj3abjzeyWDt+B/KMFG2OQvblk/kdNKBiKK
	MPdiB1aXfPul2WeWs5zMJUaQkA4gE/uKmHYAJjwqCK4I47YkWvmsjVgsDdpaDTvYiQ73FKAN5mp
	nQtt5ChHipfLY7SLb6275W8Y8Vo/aYK+m01ny6cK5tltH1llYkvzQY7sR/atsrGzTwnqix5uoUf
	X2EjtQoJfPcZwwW6aBKDu7s9M3tneNiVirNEesvZbRY7Jptqa/fORkhpf1KL3fw4UAX3YC2ey76
	p27KQs6fv18Yn18JU6UJ3Az6EeNeigIPwjCgT7BhHjv17qnJG9HPB2wL7VuJEkLbKj/TnENc56t
	47Kb8KkU64y0b67T0FOARydcriOLegwBqIMrjiCfzNZIC9thGYRv9fAQdmAS4xeS9ZVADpoPU/4
	l7WO4wEwMbHDqh3LOkvalxdM5Mh70gez3laSB0Px5u3brUySdVPqSLF0fvJ5glsTBB4s1m7VXKH
	PKCHQPiaByaMTSNRPviShQ==
X-Received: by 2002:a05:701b:204a:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5d7239187mr14544972c88.36.1796749146173;
        Tue, 08 Dec 2026 08:59:06 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm45581913c88.7.2026.12.08.08.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:05 -0800 (PST)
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
Subject: [REGRESSION] next/master: (build)call to undeclared function
 'pci_bus_assign_resources'; ISO C99 and...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, linux-next@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Tue, 08 Dec 2026 16:59:05 -0000
Message-ID: <179674914399.807319.7897220021848678242@kernelci.org>

Cc from: regression/next.yaml

New build issue found on next/master:

---
call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in arch/arm/mach-orion5x/pci.o (arch/arm/mach-orion5x/pci.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/arm/mach-orion5x/pci.c:1016:4: error: call to undeclared function 'pci_bus_assign_resources'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 1016 |                         pci_bus_assign_resources(bus);
      |                         ^
1 error generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179674914399.807319.7897220021848678242@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
- commit HEAD:  9506959bd8b31926e29de94eb4edadf4ff2b1653
- tags: next-20261208

# Builds where the incident occurred:

## multi_v5_defconfig on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b182cd51849c4b872cf14d1

#regzbot introduced: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf..9506959bd8b31926e29de94eb4edadf4ff2b1653
#regzbot link: https://d.kernelci.org/i/maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11

#kernelci issue maestro:17cacf360c2264946d1e7dc66e7d241b4ef4ee11

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
