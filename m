Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871191;
	b=KYOISAZiZErO2Xg2NQuGcf36c6oJ0VAjdmIhFP49e37YppvzMcRG1VOmvxf7WcDP+Poc
	 JfY96IbXLuwnQarqN5bXNcQpV0+kqWugw7g8z/0CFIgJ6Ru4Wr82EPPsw88Q6YAdRBJft
	 pr7/vatcwxLhae3DdcfX7MI3EsnSUavG6huDjFC4urFQCIRAbLHyC/TFuM9XLyMpK39Ot
	 Bk6vrjtKluJH+D/nBnEOzIXEyxHEfvB/8X7TH2RrJEhoR6m/2VOJ++f1BUnNwUr3zA1Hz
	 sCo7zUTkSrY3LH+MgrQepdPXVy3ZrCc9T9XxWmkImwDszLhzWi2P+aCrTr+lV5EuZ+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
	b=s1CHeDHCQXod9N8sAVKoI6QEz6ZQMK5JVaVg9CLKSkbVYnjnGhXd8PN5nmDQ1HKXkJZo
	 b6UFqTnWUgOsfwvZPzc5tRmZDt1eUASzyy8kauDWiQAX03Gv9gAAU4jCdKTPyOqrcTjpA
	 n0Cvziwc3c/yI9xFgi9OnYC25RjXDyFBOoe7Ur4pbdazIQpPFv1EDsDThBCTDlrDHYh90
	 f3sAXeDhQCAkcsQdh2/lqVDC9ZjiCPunRbomFiAYU6d2tClST56GjXF6ySLrdMmLoDiVU
	 YpopWy3oMb/v2JuBYTKoduPeqoEkdMJf5SqEU2m5Nob1VjapZh1smDqbFlpSn/LhoSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="p/dhTHgA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9D0606A336
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9D0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p/dhTHgA
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so42024407b3.0
        for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 08:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871190; cv=none;
        d=google.com; s=arc-20260327;
        b=enefYCcbbSJlAC1iiGj9wrYEu4X6bidkG36rSE6C/IzPWzirPaDxxNSRH6Fsn4z5z2
         0dQx7MKl4maZRU9ceZ0M3JEft1NWpDQzuHJV1gcvIoJxiMY0kL3QzIyZoQqO8P/d4Mh7
         jul7W9Pkt0ho42jxB6JJj9oaUMXHWXTTJsO95FujJsbFjfHZSxKTfmQ6CKSuoMOdJQH0
         mDV06WERx9Xq9yLtQYQQD/laNKlB10HGL9cHOlEu8tkbudPMTqhI1zufBZdvmSfvPumK
         te7pgwzvBjbStaPXSvaVXBuqn2OTF6lph6JQX7q6lvu32sjSeoCGHs3IqqSvqx8GQ7DA
         JrpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        fh=jXm0MCMF4LEEFxA4F5zQWaVNnZPwS23Gq6f5lLoklxo=;
        b=g3JguEcUBpGMiWQi147ACdGkUUoCgDBVyM+c4h92PHeInffXx95L2UyE+t1KEXVtLw
         6xPvXyg5ztfnaIuFDJ8l3E3S31vVZ7l+iHY9fMl2zHVrorYMQ04pURLpX7iDXJEsjidq
         clI1BhdjIgE6WN/Hj6O1SlfQa1S2x3JD4PCtYdXHiL+cP2llpCpgV827/TGjkekOMyQH
         n+QG7+IpSnbtMOF1OJLPo2RpukKDuRCXYjGTBRVEHEL38ecf5qiCmETeWzU7NEsG7PZx
         PvNLuP7aHwUHO/MsMgXB2kpILdh7chLFrW/c0ZIIzZgD3HinQPnJEnKEP6VllUTPmlix
         SK6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797871190; x=1798475990; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=p/dhTHgAdYJT45xqWoNtHwmNOtyR2m3CDUGYB9Es7ej3uJRS/4A+yIVQnqHXRJDJHQ
         liA/7DOcSgVj9NHCfN/LjhThxIVYEluMGlziMnY9IUYpIsAnj6/IFgtM7b13/P5rPBhN
         aGBWePZwjP+fLqq/Koman9XsT5sdEJXJMiKxc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871190; x=1798475990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=XEW55lfMLYflDuFHA10wT/Qu8KpJyB/L7h10kyrVjyzcyq5+Wzw/+cgEVDiCOfgkU6
         +8PnSPSN6CxGgS9x9wYP3+GC15BxRvf5HpTM8hy1VvtmEi/eOtk9EQE5hGtWnUWJHA3l
         ZxJJSOGsYwsZ1gEWe62ukS8lnqi7x4Id8Q1otgPHwFiICw5mrSjAzL18rkA4A99fEQ7h
         v6Jg2FUoCbHBtRMnijLUTc0n3fGRHCUBu95ek3H5STREQTbC6qBYIzi/uedLKcbuNdl7
         fDzMs5X6QRoB8bqbMe44sWUKSv2jQwcytDjLuk5fwHItc7ddKifwdk7HcdXRjKdZkVUh
         EucQ==
X-Forwarded-Encrypted: i=1; AL+hErFAiX04h/M3Y+URtJAiApjDjCGufOKgHMogcIHGUfY3+W1rpNEG6i3eKz5k4/XloHFn4/SWG8sICxNBsQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXYnW59AcWVi1MupKbzftswF+PoAscWQH1loQGRcbliTdaAfoE
	f2WAum3A5nhaL+hntwSvqN/z5RLctPtjiAyR8XAuOY+fRqlLoRkmcLZNvV7WNrmEWA0jl8pJvVe
	hgqeXXC9j0hMcBOiIrNs7qRbqyOsRqSJSnFdKERCvmQ==
X-Gm-Gg: AZFdTZc1ISx8Cq33somWXL4BzIc91SUR/q5W6i9D00MPvK1nR75mk1ygViV1LUtWR/P
	FJII4O+dhD7moFFvdIixGO9mq3/Z4EUMLqdWJQOxRr9PsLZ9oyb2d+WFxhsUt8J90sDfP4ZUgWz
	872tgd5Z4CgAswO4JBC06TExIkyCCAqdDBPPUjHoa3mmADcVJptfmnjYXi2o1w6V3ZSuDFXPHIx
	AktDjtjp8uTpdJJHMULzrwS0ftMomHVbduKlvUTxUb43U73/ITyrJ1BMYYHYAlcOFcd6T0lhM4y
	xRSlU9S6HmjZqxS+VzPLV+mpb1JRhchASo/LD8vP1F2j5hz78uDbGaUcCSJ58bP45C1mRbguEeL
	f80c1uUVpcjsA1obXlMcKsJlnnCPsO1Ey2HMJXhf/kXfOPndvULjfyA8hiiPIc8c7J/OEsLPkd5
	AndyjJ8G5+tVtvHA==
X-Received: by 2002:a05:690e:4396:b0:680:b23c:6eae with SMTP id
 956f58d0204a3-681da78997cmr1037481d50.68.1797871190398; Mon, 21 Dec 2026
 08:39:50 -0800 (PST)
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
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com> <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
In-Reply-To: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 17:39:39 +0100
X-Gm-Features: Aa3M54p5Mht9gzLUKu8cWFKCNBZBDHz97KFlijMhsKmPNTxeNRR5xSJPWfBlLEw
Message-ID: <CABGWkvo9TmHUO2q14eioNNaMWGcjzJR8xdLhZ95hezX-WwVOWg@mail.gmail.com>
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

On Mon, Dec 21, 2026 at 5:33=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> > Hi Sudeep,
> >
> > On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kern=
el.org> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > > >
> > > > [...]
> > > >
> > > > > > The change below uses a CPU hotplug callback to read the ID on =
that
> > > > > > CPU, either at device registration or when the CPU comes online=
.
> > > > > > Could you confirm if it can fix the issue?
> > > > > >
> > > > >
> > > > > Well that is still not complete solution as we may need to take c=
are of
> > > > > the same in CPU suspend/resume path ?
> > > >
> > > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > > the ID. So I don't see how the local read could race with CPU
> > > > suspend or resume. Am I missing anything?
> > > >
> > >
> > > OK, if it is always local read, then it should be fine. I was thinkin=
g if
> > > there is any sysfs entry that can be force read on any CPUs.
> >
> > On this SoC a local read does not seem to be enough. A read of the etm1
> > registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> > wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> > harm to a read done on CPU0.
> >
> > So here the access depends on the power of CPU0, whatever CPU the ETM
> > belongs to. I asked Frank and Peng about it in the notes of the patch.
> >
>
> It is clear from the DT, the cpus can independently enter cpu-pd-wait,
> but if CPU1 is running and shares some power-domain with CPU0, then the
> platform firmware is expected to keep it on even if CPU0 enters deeper
> idle state where that shared power domain is powered off. The platform
> firmware will retain CPU0 at shallower state though the requested state
> is deeper. This sounds like a platform firmware bug and it just seem to
> be showing up now but I still wonder how this hasn't happened before the
> commit that moves idle driver initialisation early.

The commit changed the order at boot. The AMBA bus reads the IDs of
the ETMs in pl330_driver_init. With initcall_debug:

  v7.3       pl330_driver_init 0.837 s, psci_idle_init 1.092 s
  v7.4-rc2   psci_idle_init 0.609 s, pl330_driver_init 0.972 s

On v7.3 the IDs are read before the idle driver starts, so CPU0 cannot
be in cpu-pd-wait yet. On v7.4 they are read after it.

The problem is not new. On v7.3, once the system is up and CPU0 is in
cpu-pd-wait, the same read from CPU1 blocks.

About the firmware, I tried a TF-A that does the whole power down
sequence of core 0 except the final power cut in the PGC. With it the
read from CPU1 works. So it is the power cut of core 0 that blocks the
access.

Thanks and regards,
Dario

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
