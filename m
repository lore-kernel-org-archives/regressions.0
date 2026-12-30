Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599787;
	b=vK0/jNA4CTKmd+3rljF6XZiyVMLUmGe6rHmzJA5B6ZAcz3oBD1EDUhGusIdm5sBgDDk1
	 ojvwSRS6eiGWT+O0lsSHeq6RffXHxcZdDHMslT+OC5RHuRNhOj21h8fRo7EITGRqo/g1Z
	 DnWtz8tAuMY5kpcA6WZqMdFNxTv/iizcdzMs3iynEQRYgbTWT/B/iO6KpkWAS0CnlugIr
	 72tD/KXq318v0r02rbMcGRW+HpmQ9MHEXKlJYU+yghRYF5aBpD1sRH1EDBHNqqv0fT/J7
	 z96dPymjEd6fui2AO04y5jDyZP/pOHRbeVTCdgxGP08LqPPGKMwiIi+mkMr3PSSDp5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
	b=ui4MniYCBna3rpYBDqbG7qw6Bxw7X7JxyEZNgZwuJ6X0o22EfLcRoV5kmBcNcQlD0YVf
	 fn7UR4iw7AiKlZM9FKjouh2U78EGFAiysFHO/9HnNQHqZpScokcPsMRr3MEI00FDQb80D
	 oGraU9HhSjW5aruAZmgeMGSI3+S6RGbqGpYMsfXNpBWVvH8Z2W7Uf9bV5sp05DrzyR4Ib
	 7spVOz2zEAo9zqCOgXpxKECZ3lq2I2BvTHD2sMtXisWMiUjOKa0K/IREoEpJV2CzfsSpn
	 whyHwNocDJ466UFN+MjGGGDUl6IVDk/yItLlV/R2cUsOU7+DGFiWK4xAlCRUDbgu0oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nObHoiy+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA06D606A682
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 03:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA06D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nObHoiy+
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so4205173a12.0
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 19:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798599785; cv=none;
        d=google.com; s=arc-20260327;
        b=PteqWYiGE/Wf4+Vsk+0jFVqUKe2EKbpM2V9PisI5gPrAsf6T/P7L5l/5aLTdxcrvqn
         jdChnukylQvAZJgn1tHFlDEnXBaFU+peTT+Sw6+bSW/gW2JWXHukgiavuNw82zBFeMWZ
         gEa+6upYyBAyxyc6tNMx7ELSYVau1/+Sha4xbk/XlEJsY1sy+VSgkuvok4E0Jo8GIPy+
         Lh0S9ZCewwno9P+U+IjhJUdquek5RT4hGK0i+0jed31IOcvptHCHu9Uz6zNIvmb74gJ2
         UAt6zGemf/89EX8uGWgpM/8o9P6YiG/cOD+3ZAfijbGHcCRrkjeLXB+RQQtviEInIeuS
         p1NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        fh=2vr1yHEjgybeqeYLMzSZvONLiE1k4YXMGHUGH8IuOCA=;
        b=B62Q96CkXp4V63U1z9q4Y+vhOOBFm3S1Dwy6b62in873RqksjMqAT4nfo0VYTcdbfI
         w8fRGbeIoJFtR5Fg2iq43oEEZ8MofQGzi9HP7kGACz4ll7yvZR/sX2NLWrGb0c2CgY12
         Tg56iVks1WMQA0xPokTJj2GXkQavtRmAPAVkS9tdw1QLHHAmWeJoE1RckdjezSSvGjSD
         n+ov3uKIligDHk1F1mhJkEACxXrNYXliMzUooT0u7D19jeGUzPZOLYCUSWm53eNw+k1i
         mtOBLdqa8n3aC/cuIZJ2kdGyDDlgp6lzTKjTWzvQC13Cs++GX9H1ADz2mYJ2ibfHVy8w
         +BAw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599785; x=1799204585; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=nObHoiy+q951rc0mZybA+C/LouYnQt3hY/Prxhw2naBYmiqqEQuWYRNOj6gplxe3aV
         OW955yXOsO48Ei8WPPC+y52lklCmF+XBmNdvAdKGXIBbVoNxPWhndNieGdEW9EmxmDP+
         lvDEBalSD+SDcOj4wJxfncUFJL8BBjDGGLMpgHyESzMsWhcZQwhtvUZIis1TCwRvM0DC
         YyML/HdafybkfHrkWNm/eLYrbrt32eeH+n80lFTUxhxjqaqn2FRNTd4ZMwqAXyWpllbO
         G8pxHxT5pZYbwin6Tuc+j5LEGnX2icSsnqQ5cZDHLrO2uOzGgdfdo34koBgODQ7R7HdU
         oPbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599785; x=1799204585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=nuCg5ir7kXWhjhp/FbM64o4r7em6AB6OaP8kjxKi0A0z2iXgN7UTjX5WICIt0uHsqR
         Rrmmv9WS8/AkyjM/w5XYPHBBjsyoBV54zQUey5/c5ihMXqtRSvKv4k1/ypfhlcGWolbT
         HYXotUgQA57Hc9aFqoJBSv0F05MrzEnlUXhGKTRdIEyGPHWfZXM6N1J6OUlANq3G8dI/
         z5lqI5fKTUHjo1S/nxu0WVHT4cQ9216lWab30OPh7sNLF0EhYuO+Iop9m/MnMy2uvRvU
         fAI227ZLlnmL5wJjUL0GfXQqdDYBXJlXEQfRHG482pSf4LFw3fUrsWk1ODg423fm2VK3
         Rm3g==
X-Forwarded-Encrypted: i=1; AL+hErGcAsDVmnLxo6b5nuLzOQBUcpSkA86vPxfeIKbFyxrLIwagv/FVma4CesBksCcLQ1+Dby9wupu+vEZTvw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKCuUwr5r189kyXR2NHdQXmmmVoMd9UgGnGVR/Dg3BcQqUIsl0
	z6pS0XmnyfhH2L/WBsUAjuuE2AcghQA7YJhgF1F5IStX7V6WZfZtfpENQzFuBEKEIfsKxbK1X9K
	QRMelGT1Q9Dz/UpfA+zgHj0mYevDl9dE=
X-Gm-Gg: AZFdTZcx2fVsMjioqtQtUjWTb2YJoH7ifWwiDi6LBPe8W4SREALdqNxJx1ITWjEOb4O
	SVTejSNx38XNCIOtXsWo+p5yDPCo/aVt5Nj1m5yszq7I9cEj81aeQ9nqx/+WTIjsKZE1w31Bw1A
	SyZh6vyyXx8HAVEa4b4uawNT5JXynVLhjzjtAKkdLB2eeW2vkxFNKlG8GOICEVsEdZnP0Vdajs8
	rGeaIUm7KuBNuv0ePgw7To3p0ba+PfvJ3FBBaxdqlY4A2QZEB3W/yAuRwR7j8aNQvL/N/04V3K2
	EvV5fEoFGrbRRBz7BfbmO29FBDIjl/1HmZAAMAsMKQn0yVHk5Ak18mU1zRzWu+sgtFulwzbbw/m
	3a5kDgBr9CLPaBX5Cijn58Gv2PZ2bsPQFVLs02c09Y001ZvH/G0Ixz75FdM+LnjbojSvdpX6a3z
	T6IJo=
X-Received: by 2002:a05:6402:1e8f:b0:6d6:a9fb:d5d5 with SMTP id
 4fb4d7f45d1cf-6d6a9fbdb07mr8307827a12.45.1798599784780; Tue, 29 Dec 2026
 19:03:04 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179789462207.15228.13611865095687990943@gmail.com> <179856790261.2757898.15253633021806116856@geekplace.eu>
In-Reply-To: <179856790261.2757898.15253633021806116856@geekplace.eu>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 30 Dec 2026 05:02:52 +0200
X-Gm-Features: Aa3M54pX6zYgcfDX3oaiV-rXdureYSJyMcsNJuqXSS4Lkt2K7yIwvyf4t-Wxwn4
Message-ID: <CADv=UDeLo3aiBtDhKi14evQ_BEcAVLbqxKH9Kgt3deKr2yUoJA@mail.gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
To: Florian Schmaus <flo@geekplace.eu>
Cc: rafael@kernel.org, lenb@kernel.org, pavel@kernel.org, 
	gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, 
	xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, 
	matthew.leach@collabora.com, Hugo Sales <hugo@hsal.es>, 
	Arun Iyengar <aiyengar1990@gmail.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Florian Schmaus wrote:
> With your patch, 4 of 4 attempts succeeded.

Thank you for reproducing it and for the detailed review. Thanks to
Hugo as well for the testing and the first stack trace.

> submitting-patches.rst now asks for a tag for such commits as
> well, so please consider adding:
>
> Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

Agreed. I will add it if a v2 is needed.

> An alternative would be to restore complete_all() in
> device_pm_sleep_init() and keep the no_pm check in dpm_wait().

I did not do that because I assumed it would bring back the PREEMPT_RT
warning. If that is not a real problem, I am fine with it too,
especially since it also covers the case Hugo described.

Rafael, I can send a v2 with the tag, or test the alternative on the
affected machine. Please let me know which one you prefer.

This reply was prepared with the help of an AI assistant (Claude Code).

Thanks,
Oleksii
