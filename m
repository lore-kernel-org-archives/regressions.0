Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623993;
	b=FmF+NsiVvzX/vda0OpOTmBHkguU0CrdCH4SOJkRHCRlwBAcdPweAn5zEiMiTitT/5Y7V
	 l3DaKuYgJVA212seGM6wbyT/WXdtO6vgGnhpNjKFmuegGQ7CTZm8JzpbmGANdHQFpLML8
	 utT1BtKNvQGHn4VZgGQWN1mqSN4xKe3LM9aB5DGnhmJf65FkTyECYo4jBBmDpj3YLay8g
	 WNlf09JOZuER+7Qwngcp/B3ErFL9mqYbTBArfJMOWAfZ3EymVpqPi7V2sE1HAj+vtz5/w
	 lpyUXHsX12ojjz3/QfRW4PufQqFfy1NhTlUCrFeqCWN/bOGbDZKlD6zEq+/f1BM5WvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
	b=mwJ3MD/MJzimDd/x3UordqxVbLBzDCge2GlsuOripneAUrnCU2OZTo0mhj7PBE7ZFkPC
	 LaDJbhxw2j58tEJKBhfGAir72FWatuwA/UkfE2Uu4Kr5HfcQEbyzucTiInLZlI135z8X7
	 m21sog93uENq8rGBhp5SI/jA43+wUTCIHlPE5qMUKTUF4s3mYM7AiZLPw7OLx23BfzQED
	 YtMVAdvNMAH9KeCj/wBRgKaJDJxS9JaXS0ljVfPUh5oZKf6Eyo/f86H50GWEejZJwciJC
	 IRKRSuKGdEYohTce5pExmMS0CImFNhkcXHu4vURXQar2vqSrPFUziCuXjV1T43jMl1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Hd9b/EpH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489B3606A32D
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Hd9b/EpH
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b2ca9f8dso2199617d50.3
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 11:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623992; cv=none;
        d=google.com; s=arc-20260327;
        b=LAQBWwtiv90jKSrSvqNDjz25ysPqWKp7Ma5epBShxJngF+NWe6Pvahdeue23IyYt7Y
         ZHPKf+DGN8BajyORNtEV4ygZugKWOukv0QfucX+HfmStN0bxD9kn6+l/3+kKuC61+Q23
         oFqi1oeCdglCWoTZ64GOq37Cen6IpdlHLtPvOl7bg1+LvumVqGZSwQ3Us7Rp9hGeNcNR
         NosbVyubH2WzDWLCXOzEWIvwllvP6LwI8ARxiTw8dOxE2BRmcDHVt40DNr3ViG219PZQ
         IR3o6WcrX7vTUXKibW+jFGLY3GjC1U7kxU8+I92nLtDUC5PSWi3roj2t4ec2Ac1nmYjj
         D3Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        fh=oJGg42MyLIg+GQEbBGZ3fm6UZUERsp3rnEVlEl0NOss=;
        b=NdISQ9tXPwBCuqMe+lMuP6OGwakTZ3iPhC5b+hvfEm1+o7cHs0CEWE1OqrPgEBOAok
         HMrBKWHGXrD+bri3zvuRD53QvFV93pBkWIjyfjZewj5cQvexcY1T6rL5nADy2SoW8gy1
         CwNSL4pevDpaHz0Dt43lBZHDjcKL4R4HNmYJ0kfnAQ34e1WnCNfKeb2VFXbN8aHe+aXR
         uYCskmhVce49VcMqWC6OOlifT4hSC/XyguMPhBqmly0oSg6NsNpp768j5t7muUPiHzmC
         AmwiVNVju9RNzHepsDbqYDEC/Jkcb9NRjX2129s/Two0L+8djSZUF1pk9idSl9yj/NOo
         BKBg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623992; x=1798228792; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=Hd9b/EpHbm+kat0HzYWk02BMqVk1zTz640kJKQKZrY9ZA2x6+sqp/ouCQJCA1ZJX+D
         fPZyk7t6t3VXvcTeZ6lVrQSZGqfOjCw/VrM7oJQx/j1no/Ppv1dREgeP8WliVSjRQAHo
         m9fwzEnkav/OV4W/zL2VjXQ8MxoO3s8yPjJCM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623992; x=1798228792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=XoHO59XwnUmInfrBAHiVpqL5A0lmRyE22khfmvCX4OWlwtIV7fUyoywazHUuLO2PnY
         7GOCed43jK6BBr3b7FNUJljw38SM3tgTsHXjD46W0cXLqijXinF9vrxcVYCQC7v3dTpa
         nRhUFs+p2Pw+y/Pfw3qp3BPGWreYWzVzHdoIBJqak4KHU5XEwKn5MG1Nv7QITi39Wzv4
         7koqnt3mdmQ5CK8SErCmCDHsWte1KjfnL1QXoQxFytxe2iHxlDPyWhWaeLjBoADIDr/p
         qjapIrW7q1dz07iGIMdwznM/uLSEBLws5g3Y+x4je1RfpTIAEywtJ8wVjZB+a+8StKQX
         eLEQ==
X-Forwarded-Encrypted: i=1; AL+hErFCadYaaTGb6DD9nmlEgTuMukfHIrVsxCm2/WySlKg5lo5q3bwY78qGUBf8+m8a0sEJCbm/k98kGTEQWA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxZc04LKgMyfWuqDAZ7ZKriGyX+FjIH5Ea5gmJ2geYHapOXMCj
	5FG2rncOH4MTx3n6JkKedyvWwaCox1RNGO08jKL2tA40Cd+XHmg/CUetz2wZd4zmlvimCou5sqk
	BlyJVO3srkl8NJeiwsFotdkpk6pEehQkf5LMwsIfEeg==
X-Gm-Gg: AZFdTZcbaJRQ9sAzVw9Uks4d947y9LIeSz8VUSqhqHFOVoDXY32qKHplltqjw2zqFvN
	2huJsu6eREWWkFobJOluFmoGEf5s1Z+ZCFKN8uohXYPAOXwvEiBKcaxjIBijbTbrE9GNunTsWpy
	FcQqCVQpOMEZNyFlBDdaPU61mC0EsuC5m4yg8qNbTq6R89chtbbcYd226ZVhvuQMrzLt8tGUECP
	v5Sd2HRmIFVA7+AjZkjHJx4ONuy4av8wn2KIDd+9MrRl1s0nwFUSICW2Zen7QBo09UZJB1E7KGw
	FUQvfutw0YqclU2smUG87ilca01yIiXL31RrGAE3fk5ZRTzJEzP5L+7LWBdN5N69RLCYY5k5lb2
	mMlU7pYYwAokitgdFKKcfw9+IJyiYuQE9NzMaOZPYVkTMMvfFsbXBukNrUagbRT1RCBMiKQlLcv
	GAHAZSrkKtojc=
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr2060932d50.14.1797623992312; Fri, 18 Dec 2026
 11:59:52 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261030171910.2822677-1-dario.binacchi@amarulasolutions.com>
 <f5ddf27a-9771-4967-a9d0-13c09f588402@leemhuis.info> <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
In-Reply-To: <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 18 Dec 2026 20:59:40 +0100
X-Gm-Features: Aa3M54rPGcL9tYSf7UVDBvmTbEdk8WNVikvOyIehReqAFA3kz6PIkCCdhlo2_yI
Message-ID: <CABGWkvoLVbO=e=YAsaf9TO0pO7L7Wk09ZsTHySb6XuFJmRpcPg@mail.gmail.com>
Subject: Re: [REGRESSION] cpuidle: psci: boot stall/hang on i.MX8MP
To: Thorsten Leemhuis <regressions@leemhuis.info>, Ulf Hansson <ulfh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Russell King <linux@armlinux.org.uk>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, 
	linux-amarula <linux-amarula@amarulasolutions.com>, 
	Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Ulf,

it showed up again and this time I found the cause. Commit
65705b18162b is not wrong, it only exposes the problem.

On the i.MX8MP a read of the peripheral ID registers of the ETMs
blocks while CPU0 is powered down. With that commit cpuidle starts
before the AMBA bus reads them, so the read may find CPU0 in cpu-pd-wait.

This device tree patch avoids the read at boot.

https://lore.kernel.org/all/20261218195611.3026387-1-dario.binacchi@amarula=
solutions.com/

Thanks and regards,
Dario

On Wed, Nov 11, 2026 at 8:15=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Thorsten,
>
> On Tue, Nov 10, 2026 at 10:12=E2=80=AFAM Thorsten Leemhuis
> <regressions@leemhuis.info> wrote:
> >
> > On 10/30/26 18:19, Dario Binacchi wrote:
> > > Hi Ulf,
> > >
> > > on an i.MX8M Plus Dual board (Engicam i.Core MX8M Plus), mainline
> > > c339f4010dea sometimes stalls for ~0.9 s at boot, or hangs until the
> > > watchdog resets the board, right after:
> > >
> > >   [    0.806123] ledtrig-cpu: registered to indicate activity on CPUs
> > >
> > > On a good boot the next message comes ~11 ms later.
> > >
> > > About 1 boot out of 3 stalls or hangs. With cpuidle.off=3D1, or
> > > with commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > > earlier in the boot sequence") reverted, 10 out of 10 boots are fine.
> >
> > Hmmm, nothing happened here. Might have fallen through the cracks, so
> > maybe this mail will get thing rolling. If not, I'd suggest you submit =
a
> > revert.
> >
> > Or was there progress or even a fix and I just missed it?
>
> Sorry for not following up. I can't reproduce it anymore with
> current mainline (b3dfbde62cf1, v7.4-rc2+) on my current setup, and
> I'm not sure what changed. I'll keep an eye on it in my next tests
> and report back if it shows up again.
>
> #regzbot inconclusive: can't reproduce anymore
>
> Grazie e ciao,
> Dario
>
> >
> > Ciao, Thorsten
> >
> > > I haven't dug into it much. The stall seems to be in
> > > pl330_driver_init(), so my guess is that it is related to the AMBA bu=
s
> > > reading the ID registers of the CoreSight ETMs while a CPU is already
> > > in cpu_pd_wait, but I may well be wrong.
> > >
> > > Any idea?
> > >
> > > #regzbot introduced: 65705b18162b
> > >
> > > Thanks,
> > > Dario
> >
>
>
> --
> Dario Binacchi
> Senior Embedded Software Engineer
> M. +39 328 0625246
> dario.binacchi@amarulasolutions.com
> =E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
> Amarula Solutions SRL
>  Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
> info@amarulasolutions.com
> www.amarulasolutions.com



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
