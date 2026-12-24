Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798080821;
	b=QgBb7IMi0WsSSbZmHwosN7yDUMEisbnYSMVlzrkilRFYSYajewro1finni+0VUt5u55O
	 eXTyoJf7fWhvYIu12xU6TxT+CcoRf4jYEyUJ7jrP48tHjMM0EsjBqvnwN4lr9tMSxPWVV
	 NGhtwWcEnVAC+XLi3OqdLf5jL4iUIkLj6FcqVhW0liEPINCZ5vuVY34PTOuyJQXaxRTqh
	 g1fFVeJ4veankJ3D53bJKP/g1yZPNkj61Fv0YdyWRqhhABEQDwJ69zAKKHk3Ogrs/lCUu
	 KBjBLcvNQfh8ec1+YH6b5LEYGnHROgBFKspfcjrmz/zfULx8Vp7+6KfjAdbEagp6HTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
	b=lnCfbVDwXfIiVq+ODAUibng87wROXFUmiukgkAzxqXkY0etN040mgPl/HTipcAmh4IyH
	 XnHgOTOe7KsxPMFGy9LhnhO0pPLW1XXU/eGp9eLx3KU3CS/irrSNlAvBMAKoNfKsqItm8
	 ZUgGYTDZBYSrFYghJo2b/H615hdVF4v/ycbSdsrAYssaRPIaDvpV9Fr7Dpvk6JCqqy+t6
	 WvKvEqXCJ/vZ1GVIYcaGteiV3ZUJwU/i8uVasnhuVMvPI7FKfHN8OGdbPQ9MAPmEg4E5V
	 AkGr5qlUvxRKS7HB18s1/7HLlwF+24sbObBg8jJwuluJE3yw+cbLZ1H9qzwBH99bh1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcA+61kC;
	arc=fail smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCB6606A31F
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 02:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcA+61kC
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a3adc7b548so335255241.1
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 18:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080820; cv=none;
        d=google.com; s=arc-20260327;
        b=pLHqaSWBitXni1RiEzAVJ6r16yb5n9LdUa7O4ZiJRWsPNu1kPigoZpb3RW9R69cGBx
         wAO+fJHNT7aJi0XqktffwzA71nwjL4TI9bimvqP1myarJCn1ZH2TC1sLkSoApDtEoaBs
         YxIBF0hT3LndaVOGm2k/xA8c2Z3vA9iRm58gch/2sAvNqel8mPU1iq42asPUwYBOMNiG
         fu2RvfV3Bu4Cc+GgJ0aINiX7xK3i8lN6vbUBSEItUyy4AGLR+6gEFt7OAgy1ZBW3X3kA
         NrIN6OX4qNBErKTDpyN5m/C5bbl7raH+raAbAZ2AR076CJYbHdryODZV84U4te+oFwR1
         cU+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        fh=UtwZAkctXutsnFJZmIU9B19mA59kGp32YFgnPV8qk/g=;
        b=hcCyQZeWQkojbq60f1R0QrhrTK91ynFaBEAxE0PiaQmCCEmU0PoWYkN7RIbiDQ6vrx
         kDAso7+u3476JJcQId3z1Fl/evR2Gkz/T4FC9UiLLNz9pqpQX6+qwuD4lkCzEVAXppAU
         CY+hfYjYSpBlxHDgfe+GZQMoxwkkw4xYFHyGijcCXCqMRK5OacGFqzz1moo+ABjspKJi
         SMyBrGOiLsse+bFra5wMlWw58hBVvflPTd0rA8YWACn7WhF2kvE0sIZXRNtmlKZYEgjF
         sbtVnC8xec3G7gI+gUyBfW9ZJNJY+sEwLPhgTumMG3czjAd7o/lCFxhnZ51qk+y1iWfQ
         kaRQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080819; x=1798685619; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=fcA+61kCCf3p/U+0Fh3087K444Vje15aJY2x1r2MQLYxQM0PX0c3QNDpnOfgcvicIQ
         QTJBS9+ssccohvXt/7GJP+av8OWxhAS5XF6hS7Qwnr4MF5CA0fgv+1gCL2BE7YI5IEOt
         PX+hakeR50sbsZSWz77zV1//4IfM1/QwnUawgi3WkRjWME5QXEg2HBCxkPS8MqeBFy67
         +fHM0pX1hyNw+DfGS539oUrDZxOGeu5jA/h3M2xIGYbN/DJxKLD0necW48DBKb8eRv7w
         xXGR0KLbbUI8vJmG7ReyylzfguMxHAyvTnwGWuXS+rzQp53aObkiq3c1ax/koVy0P4A1
         yPwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080819; x=1798685619;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=RS9QgzDkqS62zKwAqHsEdEY5fdjf5JdJ8KR87TXzcfxpw1FthG+ezhgbn7E2ZnYHk8
         ocmTTrF6/fyQTzFt8KWRqWVCgr/IiGNphBchoeR+kWqt1JKgudh3yr8cVspDr9vlLOrF
         +BsXhjTZftqHkqIqUyMeqWa06VrZekTQDxOYSKpE0pdOlZ/Ezf5JGuDd2btNTD9cuw9g
         n9m4n/7BXpi6U0IMiVgUNlLZPzhgRlhIkLEqXw0NxD9kh7GbdFo1bXLYAxDj2MTsfXby
         7+BnfKQAVN2a+vZsgSLZK46B60phho0n3bBcLZcEj5Yqqm/z5YHMW2jgDQQryg4/0ksx
         zJ8w==
X-Forwarded-Encrypted: i=1; AL+hErGQdQ7dge48eukwgaZ6Rtq2bLQ0NKZQS2gyL87gOmwYp1Q0M2WeXp8EwCs+JyUy+n3R29fEG7GsPE7qiA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHAvmgiCDPq5wplX7RWsL4yhw2S4vL2QPmGTDNl8bPZ5rXNhIJ4
	tYqZyh2u7G6Pa6GjvkPpybhIpZ2jRWywqSwNSy2l4SFo0giYYLI8VdgE/lHXMFYSHAKnQui8i4F
	LWNCT+5qRls440JjoNQOkkygTDJ14iUM=
X-Gm-Gg: AZFdTZfFrgWvD91sCG9muhOLSNyUC0gFMejSd27Fy3XfPwfWSPxiGN+2IbuARMyzO8J
	9KW5w9msd8XB0E6eRzt9D58Yiq2T8V95EWJuWMM4yMP6T8jUmeBIsno7BxMUY6X/n9zZ/dF6FW0
	eULadXfqjXzAsX2gO7M678Fiu2aD507QcWyKoScF3ow7CNIZGHqWn1OOwG8dUHkJMqelfXm87Kf
	0iKmKqjKxchLR7dvQTy1B/cq8fev4BIOzXJvHC15rll/EK/6f/UrJLzK++XqQI5LYtGWoj2q4ly
	W8EdTTe0shOa6s2QolI9pNggexZ+0iWs1ocKNJpJgRoNNKkwSqkvpCO3Fo6m3GIboHtWmlZOCe1
	PZuvTZhX5w6gKN7U9InH3JBcyZm6czYH4JquwH75vjGtAcI01eKBWExWfZK1/UwvumOJZfAHn1l
	WIkD9VRBwDDlk6PRPa7AleI/acmemubAWvSU5EzQs4
X-Received: by 2002:a05:6102:e0d:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7ddc004128bmr2783449137.23.1798080819661; Wed, 23 Dec 2026
 18:53:39 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: bbb aaa <sfsarfe@gmail.com>
Date: Thu, 24 Dec 2026 02:53:28 +0000
X-Gm-Features: Aa3M54qtdU7LBDzoIxomkctfLZJMWVjklDhxoZw4zDc1hlrIecUisj9lnAFSGTk
Message-ID: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
Subject: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
To: srini@kernel.org, broonie@kernel.org, linux-sound@vger.kernel.org
Cc: tvlad744@gmail.com, srinivas.kandagatla@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm working on a linux port for the Samsung Galaxy S5 (G900F klte).
After updating the kernel from 7.3.3 to 7.3.11, I noticed a playback
regression in QDSP6.

The speaker initially produces a brief burst of audio and then becomes
silent, although the userspace PCM stream remains active. In some
tests the earpiece also stops working. The kernel repeatedly reports:
```
q6asm-dai fe200000.remoteproc:smd-edge:apr:service@7:dais: Error
queuing playback buffer -11
```

Starting from a kernel with all three PCM ring handling changes
reverted, separate q6asm and q6asm-dai modules were built with AI
assistance to reintroduce each change independently. I tested each
configuration on the device:
- New hardware pointer calculation only: playback stalls.
- Reset queue_ptr on prepare only: both outputs work.
- Reset dsp_buf and hw_ptr on map only: both outputs work
- Both reset changes together, with the old pointer calculation: both
outputs work.

The regression therefore appears to be triggered by commit
222d04cf55bc (ASoC: qcom: q6asm-dai: wrap the position of a full ring
to 0). Reverting only the pointer calculation restores playback while
retaining the two reset fixes.

This device uses a downstream MSM8974 machine driver and WCD9320 codec
driver. The QDSP6 source is otherwise unchanged from upstream. I
haven't been able to establish whether this also affects other Q6ASM
devices, so I'm reporting the behavior rather than proposing a generic
revert.

Does this occur on other hardware? I'd be happy to collect additional
traces or provide my kernel source.
Thanks.

(note: the kernel debugging, builds, etc was carried out with AI
assistance. Playback tests were carried out by me on the device)
