Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863472;
	b=JWghJdLY43yycK0LMuXcQ5GEGF0pXIITcgELBU/cf21FaK4Uz7NAi/x/y71vUX60MZNk
	 z/19PUVfZef+TYDASsws7n2J6pSZDe/CFrTVAATVFqlA+u/RC6Uv6ls3DYH0c/f1dBBfk
	 rgCrSn/+RDAA35kL3MSMqQsQ4Th2ZEra3H7lFUzDtI2jBd4h9TXBnXwfIYsWCbr3V+/5s
	 rReNtx+TDgyuFd+t0vOjdHa6HutRzbkbLGbxlwzs1TYZ/sOkTFS4PFJuotDW8B7wFJyHF
	 Lz7+t9gy74sJhsP7WDUBWzW2twwSbvEQIXk/YPJZ23lbzQBdZb6qPC/r865YYWArtnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
	b=gOlCQn6zr+UpMeqCYXjFyQB2mYCTIjU3yD1eX9L6fUZMoBTc1RTMqFUdqIWWb1igSLBe
	 LPBBVCRxsCwa7mlC7ZY/RGnnxQB/UQt7bphDKTK0gn5ZlxnLzwmSlGV4KwsQ1zQTqzOMC
	 EB8Y03OOhdV/8XgBpH0E/Jgw4K9VG6cfgwB3vDan1C2S2T7XdU7PozfdmiFhqiFrnrvjH
	 KJt1nk7iHCJ3XcOgLxlGUVMoyPgIZlgW4W4skXkrQ3k+MjJeY+yw5n1CsxFVr/qIRSrBf
	 9VpGyYnz8rpPAEHHZsAVw7hA+fR7yoj8vQkgf135XVqstFa5xR/llidZETUcrPBlLgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aKIlNbHr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E06D606A339
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E06D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aKIlNbHr
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680b0717916so4184594d50.1
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 06:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863471; cv=none;
        d=google.com; s=arc-20260327;
        b=sIGTGy3+pfsBtCT38sfGhyKT8Mk//iMts5XlqnYPu2twIN/fqOrhD5B0+O7g3R9rJU
         4Fp6Gf5/f4D6yJxEftQbEjdCguNWhK+l8BfoCE6LzXNiMf5pgVSPUbQc95e9lnK8doHW
         qjaZpRgJpzWmJ37frEudVBYgb8UPVqPgA6sbJzlNTjd1Q/pwvvsXeiHmvNnq5LRx0mnl
         gjTK013RqYdHGAJid8uqro2RgJQO+b5dKLfSpRuZIGY8342uBte+wWGIgMFzHx20q0B5
         2rZ8nU2iDK35W4nzPENrMco2ZOFisqFWMToXf0tDQInrooesSLdefl5At0i/OMd/CGQ5
         bfxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        fh=keibYRhbnjdSXQXN/15a3nyXxubLZ0AZGcB01EHSG9g=;
        b=C4nnlzf27/tjedNle5g2MBz4POzZ/X66gwqZSvUVWEqwcuI5V6mBKQFuMaPfnuYhit
         X1VDaTNAGxSOYfJ9rmA9bHpHH4TnRZlsoZL0CSoLzMqExtQ+BXUGMT/PflAh2uF2aoPY
         GnxiN7RTrX+ES1RFlCC/tbAAJItLStuHSMJ8ycZGVpdcThwqe/s5BXTQv25qG9uenRRL
         hPhmYVxK15QphYYKrH8B2pYMcuUXbk/BQTE7myoU8kAbd6sVC5xWXK1st24pm6xMVhIH
         TxauNK7JXXITftNPgd5BF+U6Vn4N4igOpzRDqQkrNMhxgm+NSC2F+df49NrqKlSN83EF
         FemQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863471; x=1798468271; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=aKIlNbHrt6ifcOmJJ4tc2IY/y93ekutE8G7F3+3BL7U2LnA5XhnvlAXiGn3xW/UK3y
         D9JdFUMhEtkKYQ3vW42NPjuNc5ihmk0q64ohbNHbE/9NqCTTq7VHyksTwmYygSm9HbfG
         6rGZn30kQJ4MHglmdhpew/fKmGxzDKonf4/tk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863471; x=1798468271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=KoD/YNWR7HFbskNxaXsexUjnEN731MgG0waL/m8xtOBSNvAXqdI8RMmIXa0d0Bj/iy
         nuvKg1TtfhWx4MZ5tPu07PZwUkk2jz7IG1NWdXSkXbNIrj6orO2ZnzzVVLiFqmoPwO8g
         r5iwJTgaP/DbreqMfuumklfSJ9NcpVGigCVICWua+XRMJDRsBq9rLpOcE8Z21Jw1DG9G
         T+oj9cUQQ0C+1jHhrYe9AjX89OV8HftGkE2NwJyo5y+zASXmq3oSW3YFKWUB1nmtdXik
         sINSadBcw79Dy83NztbnDOp7/y3mLpYSkPHD070Tz6zjYOmIkAGTzQv5qB0RGcqEdijf
         UMUA==
X-Forwarded-Encrypted: i=1; AL+hErF74/UyTOI6/YE3jUsBJRTZPKhr6bioV8BTArKRqbVi9hVJOxkQA83iShm13K2QjY4eoKO0CNWNYKizXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uExMPRJ3g/T3qXsuORxn6uv28B1Ut81f9Gbw+P2+G5hiT1uGZ4q
	dEqifDdmfIxlJ0Cd233W7z2lt5Xb67ZEa5ppQlW9MXPKxK/9zWufgAOVl7W8DLW1okJwv2x286k
	Rg41Q0cO1VDUCUniRpRHuObSjDnX3UctlNsnR7n0VvA==
X-Gm-Gg: AZFdTZfGTwFY3hDSQrAeQk3mFjWM4mis2mM+v53u1xlHtomyY48aTQam6LSs5/j6XKD
	FYAOIPSnDJJZaK+e0XH25TKdkQsIBcYvJxrrPRczhFOpDDA9mXS59dETAPkAtYlJf+ZE9RJhtf4
	4L1HpTq/M97yIi8ApgMgyIRDY9OURT5qm+TLbyNVXZ4Ic8qRWj7HAnPNSA4xYnlYgOmtEppzDOb
	DrOtae4GDD7s+FcbqRDRhwWd4nU80rXP/cFNLly7jND+HKABrPRHNwqBpHU42Jgc7w9/73JwqZ8
	65vQIizenJB2r+63gM9XQdanLVTNfaGhWswSQ3Bk+VKFX7WaUqidvDVECaOVEr7qMAmeMPGMaWu
	ePuwgJA+A9Ti8s7p5BizLcsZKcBNV++IAceK64QG7+csQ95FKe1UVFLv8QofePgemsO2DI8+zjF
	dinQmGMsiGrinmzg==
X-Received: by 2002:a05:690e:4853:b0:67d:994d:3923 with SMTP id
 956f58d0204a3-681da78b007mr1020258d50.70.1797863471561; Mon, 21 Dec 2026
 06:31:11 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
In-Reply-To: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:31:00 +0100
X-Gm-Features: Aa3M54oe_JbbocIUchO2pWyuHxoBEtu4XINVJ0bVUSGam47wW0JrqHLALYopYC8
Message-ID: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> >
> > [...]
> >
> > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > CPU, either at device registration or when the CPU comes online.
> > > > Could you confirm if it can fix the issue?
> > > >
> > >
> > > Well that is still not complete solution as we may need to take care =
of
> > > the same in CPU suspend/resume path ?
> >
> > If the CPU is already online, cpuhp_state_add_instance() runs the
> > callback on that CPU. If the CPU is idle, it has to wake up to read
> > the ID. So I don't see how the local read could race with CPU
> > suspend or resume. Am I missing anything?
> >
>
> OK, if it is always local read, then it should be fine. I was thinking if
> there is any sysfs entry that can be force read on any CPUs.

On this SoC a local read does not seem to be enough. A read of the etm1
registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
wakes up. With CPU0 offline it never returns. CPU1 powered down does no
harm to a read done on CPU0.

So here the access depends on the power of CPU0, whatever CPU the ETM
belongs to. I asked Frank and Peng about it in the notes of the patch.

>
> > > Just disable coresight on this
> > > platform or don't do power management. Looks like both are mutually
> > > exclusive features on this platform(either because of h/w or f/w limi=
tations)
> >
> > It's common to enable both CoreSight and CPU PM.
> >
>
> Understood, I was referring only this platform.
>
> > The ETMv4 driver already reads the ETM registers on the local CPUs.
> > CoreSight also has callbacks to save and restore context across CPU
> > suspend and resume.
> >
>
> Agreed.
>
> > I think we can keep both features enabled if the AMBA bus driver
> > also reads the ID on the associated CPU.
> >
>
> Ideally, it should be just power domain needs to be turned on to read
> those registers.

That matches what I see. The ETM nodes of imx8mp.dtsi have no
power-domains property today.

Thanks and regards,
Dario
> We can't may AMBA peripheral ID register reads CPU
> specific, that may need some new binding. As Suzuki points out, the cpu
> property doesn't explicitly call this out today and (re)using that may
> cause issues as it was never intended for that and we may break
> compatibility if we try to use it now.
>
> --
> Regards,
> Sudeep



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
