Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910346;
	b=xMHJULlg5bOyD/jkBPQjsh73LyWWodqlRoDQEmYtZE1cc3Oxl1aHLJn+pK2H52H+SEad
	 k7bPUMSpCJ1LE4t3xKx1D370JD5VxcGm1j8D22QVVJq+Pnoc10nJc4FTaBfpNxPVVGBa1
	 RXWRb/HiUIEuwKBdCjJB/9k3WVFNUM7QsSxCqbSmapguDR2WpzT2JvEwf+BULtE9ydbJk
	 faaSKozWP/V8rrSRotp56ByGEu6pGfTJRyiGNj7xH4HW/HIcR2HbCPu9R81sHCtX+oneP
	 21PsRVz5OMmNIKBQR/UrSDwUJ6PLUZKti9iKpMqYYQcFMxYARNIrRfZuCEHl1mljW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=hZ39+ZdyJOXcmmMruH94rUQOOxdtWX5yVBzWrjWIIGQ=;
	b=HYaDvQuErFNnzoVWzibHd4vzKJH5WHX2X9zuxqr4/65GeTxjpzN5D+KrHkpvHuYdm9xw
	 SUjLtUIaJYJMo7xqMY2lSoa8ODZNMLPu9qct6/OsHKWWnVsDMPO9T2Xryk/hz6M7eQRGB
	 lTuSK4rP3H/hj+k43fKWhxU3SE0wvfR6dDhK+wFQFYG1BIBbDL3XD8d2Lv+NYtNxbxNiC
	 jejcboQxK6apahFDCboLXzQ4Bx00I/Nr6ZW0ZnZaESAPlNqHmi0/Oitc2GhcHvShC5Ht/
	 U3X6tscIiBhFUkK3hOCRk+C/Cx4xZEh0HTs8/9Pp7szzZFxcklqhJEZZ9Sh56UZOIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=OV8UUuYN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A7F606A689
	for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 23:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A7F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=OV8UUuYN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso7820714eec.0
        for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 15:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1795910344; x=1796515144; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hZ39+ZdyJOXcmmMruH94rUQOOxdtWX5yVBzWrjWIIGQ=;
        b=OV8UUuYNpS0hnvPpdD4cxTUc70e13C/uAUmJZvWQDsGv+KbCkVBquNeGGgB87v90ti
         9vRcvlcpPRrbMhe0VyVEBBDcwCAWuGwgW9ukWpz2CvIaHtHDI9rgU3t03CRdIli8dFkb
         CpZwkaS++DK4PrBmKsC8LewesY4OFsf54yTNv2mcG7pMc4WWp0KZs+5hrFI7DgeOTj0v
         oLo6IBCeA8q3Fw1wTkto+9/9gQK4OhVR8i7YjZGwwPbwxoz9GTj3/EGAvM2kjy5qdeZ7
         wst2hRI2y82tNbns+uRwpjePBV45OJ7Vxq4lAMl3aL0hdrl8g1jnQ3sHCHZQIJ75klRj
         xI6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910344; x=1796515144;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZ39+ZdyJOXcmmMruH94rUQOOxdtWX5yVBzWrjWIIGQ=;
        b=grZg6LumM+BNTyOtKW7SoVrx1gIHxt8A30p9RlJA4FTytcnKuoAK1DS/lGzTVfiSn7
         rMbzGqYwVaXTkK42Ih6Mdf7S5RCEoqoyj5sILNLENHMY5SPlR5YN2P6ctRxjoaOTPM+F
         Eqkc7MzgOLABQ1fBfwANYAX/0E+RD9jj91V8fPiaGH+o+oQ1YiRkxFsiF7HhJ8OYT541
         /iWmcrGGBIKsXHRflRKE68dlI6NE5xrj1EdfK9mskdV2qQzBO+uFrBzOeuIUwAAV6Kn6
         8wve9Rf9/o+hpjVJrbL/8JCU3S+m4MtLpqPz26YHimtgY4Hh1vgbZd8w0hgI4GmynWTx
         5ufQ==
X-Gm-Message-State: APuU4Z/Fipzitxn/9N6rabi/jRtxMPSmMaja0CJ27iwNd4Vk8ph4uDDa
	8CPxQq+pPu8AYu5gtvcPEeLi5HviK4EDKTbByYDvxTmt/pg8feoaFHYipvwjr01w8QA=
X-Gm-Gg: AZFdTZdJSA1myCK0MGj80RwTuZi2Sm/1RUCGIi7UtK/ijIuBV3wVkYVynOKq3HClyvQ
	Lp2lFoKfn3Sow320znJpQRZOUXQMfUxwPwd3mme6k6hkvfu9fTbtInli7Fqw3w+GWBHPA+/kQ2N
	R4blV5p46s4tptTuody4VqiNmqfHLzWGxI1OmDHMP9DjRadEMc6/5Lprz7wRI6g3KLVJJeHE4NA
	QwpObtUazRFVhnbMVGQL4dSNy58+ez7vFco4I03Lp8FIAaLdALOhfjDIROE0jPS1kas67bjvS1R
	Y9Zji1XiYYmx5GAaGl+1wckKe5UcMnoG04pp8a2/rK+jp9XbtDxZyjhH13svFtBxqrhI9I/ZtQm
	1TZPS9kxYnkyEHRk20tfNGTW+/RFtE5a/GSdh1hM6KQcNDojv9iJUtFI5FQBItzK4VMKxXL8ac8
	sYCr+cufGGo+Y6artLH/VGuRcmyL2A/kxyruzyXzZ88ItsaiD2IRFv98fmJJnmRzTr3b/yNWT8T
	x+kJGvG+vaTYbtirW9iood9hM5DoSxEFMhthCqdGpXCpTQzegAexH/lFiridDx3J+WImAsABOwW
	XZVxJixsPlcG11vcoqwORg==
X-Received: by 2002:a05:7301:7187:b0:386:bd8:7ab3 with SMTP id 5a478bee46e88-3860bd88965mr27704715eec.29.1795910344359;
        Sat, 28 Nov 2026 15:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107063952eec.11.2026.11.28.15.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:59:04 -0800 (PST)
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
 /tmp/kci/kernel_build/tests/shell/lib/perf_brstack_max.py....
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Sat, 28 Nov 2026 23:59:03 -0000
Message-ID: <179591034358.284355.6200921531953760761@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/tests/shell/lib/perf_brstack_max.py.mypy_log (tests/Build:110) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [tests/Build:110: /tmp/kci/kernel_build/tests/shell/lib/perf_brstack_max.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179591034358.284355.6200921531953760761@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:e37ec5dc3351c296ef946d9d03bab055e960acff
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  946d9ed1aa021d572467a1cdcdc2991f89b788a1

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b0b5be9286e1965ecd6fcf9

#regzbot introduced: f4585067150b85e33f60876149a6e742928da75e..946d9ed1aa021d572467a1cdcdc2991f89b788a1
#regzbot link: https://d.kernelci.org/i/maestro:e37ec5dc3351c296ef946d9d03bab055e960acff

#kernelci issue maestro:e37ec5dc3351c296ef946d9d03bab055e960acff

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
