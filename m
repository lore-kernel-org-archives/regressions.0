Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280000;
	b=ugxRfJky5CQh2V/JYa9a00EsAYREUXNagPgdyvNlyZH4ddSVhGB9h/W32cNI0g5pu2W9
	 koGNOQh8w1QxQNxhsO7l48QdH2IGmKuViJnfuRQ2EPTWzS/H2Vcn9JpQ09v+B1eL9K2Tc
	 B3fRZPsft8NCNDLyAlvpUo32xAs/jHTRx7MknSuFc/RbLtkN7QH7y4rvnXEqbNyXKvyxu
	 P4shM0ngkldX9bfZv2Re6Xrg+LANb9Pxmv3HYqCcvuw0obLhW96T1JcviQGTxHJLYvD1v
	 jeVHqkEj+q2cGMQSFQieZ8f+IbxMUyhcl3fREi2NCpzpY9dRd8EwxShgA1uJkzjNqgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
	b=mv79BhN/VwcRRLKWqq1r/aUSqfrfXa38ARTeBX+cXXf4UM1Z9B6Vv7+eK34g79oFbbBW
	 +0VoaYvNW+S/r36AH4/gdeUfwsxfc76QqFtwIRp2JKhZ1jPnao1VmblJjwjMl5BJDa5ns
	 xKFFFic5bQvui3twUImPsCm67u9Z4yQlleXtRbr0KrJ86Y4aRUelcN5QVV8DPUjLDbWHW
	 FKkMFkM4gjdhbS1NndGwVWRxvdYLmvelgHE28PSFwWxNT+JoHUzDgm1+HJVfxYsBPCQvc
	 EvzqEJSgACxPFwX4tGLxUvcbfUAVe/4c9Cb9t8nBKFEH5/MQnPKaij4Y1YGb9UYzdSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Msgf1lAg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C749606A32D
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 06:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C749606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Msgf1lAg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so131578645e9.3
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 22:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279999; x=1796884799; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
        b=Msgf1lAgY6GwMBOtv1MDBPDacgrBj8JzOusW4xxhisVerdAtU+qiiOM/xm9rncaiRz
         Q3lCmkaMToj6eaoEarCBzueDqe29PMF9rnaCf21y/6my8gbEO2o23ktFqGqvIvS76wXP
         Op6DKgMAYDH+FbJ+tLjV2OS1U/PzpTvHho9GhUoW9dYKI/LxiQGLPf3uyO1YWJxOd9vN
         HT67FLJ6LFbB2jKSngsiH1Ml2bcJD6Y6l1qZnwjV/9mHHoT0QTENlcSZXsTnzHEKKNY6
         KZR1Onqv7oova0IKPnSyWJDMRBW6kpC4AtS7AglLX5Zu7f8zAByf1X6hXrqJp8dq+g8v
         Z2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279999; x=1796884799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7J0ahApvOiu3U61+4XvAtWyrSWaP0tNx2IAW5feXxbY=;
        b=23ZzsWDlyvM4LIjqWsGckb6WqNhDCYRGCTtds3iheWhCDRBWodwLilM2r97guh1VM8
         AVq9dCIPUxbS2e7lhjr4UQombmXC3FIHGRzb/cg/JkjEhRm02sxNP/BT30m7EfLkANEo
         JF5VbvT6eekhE7HzxNHTh55kV5FHxKOiGlnWdJ+oa0rP9WWguXNYz8odjeWdbH3XvbPy
         YebqBban0Inb8yq3W+IKb3fnfDO3AFSffB/S0ht1s3A4Vq7Zz1TnJNvP0G5Dj9r7PJPE
         miwLFFmAHlrT7T1SM/oilNP3xa/fabYvc/WtjMy56x3pmh37hpknK9U4R7LQHC9bqGIp
         BAmg==
X-Forwarded-Encrypted: i=1; AL+hErGp67FAt/Q5EV6HM35cjhFMpbkOcPeSZ6NGf/M7pjGxdCsfAJKkXlWGYxu9+SO4jRxXslxkP7Wg9tbvog==@lists.linux.dev
X-Gm-Message-State: APuU4Z9blU87pcT777iI5DjtKt+OKVrdVDYW+sJ5Xlbsug9Ur9DN6UH5
	OeQUnhFpIK6CBx8CRrWs5NybFgqSPGI4zx+XoiO14LF+SMFXNl5wgq0r
X-Gm-Gg: AZFdTZeRWbiuTesSOqqtjx2v7kuDkXap5gwzsDhjNlsb+vfwZ8de9ubkk+POciQSAOw
	uwNS2iYXUiBCTyLQw74V2iCmq3qen2i6P46jC3UeL1vGl0Rt0vx7/lrVP3GinCvlNvSvBuotHDF
	Sg42SY/X1zgZcdyKcD+oDPgN5VKwyHv84un7InRyft/p/xpviX6RwmbtXkyBhG3hVv/pRusy9w4
	pJI6bJ5aDT0MVVJms2QanerUKFHm6w++awA4a+w8eUDy98QEmd2WjKmCfWUqQa4Z7lJPuihcR+e
	+u+i95LE6KlQnZBTaXIJhuIi/OHWWpRWcoJJgOvoG0qAfnpKjppTo1Dlp/8F3fXmydkVGFkLwuB
	zgQQGuf9ai+H9wqaSfi8u9PxZ4t966n6ZKGAuVb/nXpGcDyqd22M8wen+O0tcy3RSSuupiHBCyG
	ufPwz7W00cZkKtEWD/+XtBYcsXFPPzjeWAuKy6iycIWlX4T2G99B9GHAxoTlrdqusfk0LtMwcjw
	U+wqt6UpVLBuuSM6cPlffIo/pt/LZCt7AQH1zISIW/mQnaMX3lV02jLbsUNCbY0EpEkSxdFfp7g
	24HJjAsCq+SxP8oegxFxgsBzaV+LIFOoHzGBSQ==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr792535175e9.32.1796279998665;
        Wed, 02 Dec 2026 22:39:58 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm72924145e9.0.2026.12.02.22.39.57
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 02 Dec 2026 22:39:58 -0800 (PST)
Date: Thu, 3 Dec 2026 07:40:01 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
Cc: Sriman Achanta <srimanachanta@gmail.com>, Richard Thomas
 <dicion001@yahoo.com>, Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>, Bastien Nocera <hadess@hadess.net>, Christian Mayer
 <git@mayer-bgk.de>, "linux-input@vger.kernel.org"
 <linux-input@vger.kernel.org>, "regressions@lists.linux.dev"
 <regressions@lists.linux.dev>, Martin Oberleiter
 <martin.oberleiter@netixx.it>
Subject: Re: [REGRESSION] hid-steelseries-arctis: Arctis 7 (1038:12ad)
 floods "input irq status -75" and drops off USB
Message-ID: <20261203074001.06bfeef7.michal.pecio@gmail.com>
In-Reply-To: <4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
References: <822491757.1403966.1796063993274.ref@mail.yahoo.com>
	<822491757.1403966.1796063993274@mail.yahoo.com>
	<1630927346.1412133.1796065950539@mail.yahoo.com>
	<4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 01 Dec 2026 21:54:24 +0100, Erik H=C3=A5kansson wrote:
> On Monday, 30 November 2026 20:12:30 Central European Standard Time
> Richard Thomas wrote:
> > Erik, in case it helps you reproduce it: it happens reliably here.
> > The receiver is on
> > a root port of an Intel 700 Series xHCI (8086:7a60), not behind a
> > hub. Other full-speed HID devices share the bus behind a separate
> > hub. About 4 s after hid-steelseries-arctis binds, every interrupt
> > IN transfer on EP 0x83 (wMaxPacketSize 32, bInterval 1) completes
> > with -EOVERFLOW, about 1000 per second, until the port drops and
> > the device re-enumerates. With the driver blacklisted there are no
> > errors and no disconnects. =20
>=20
> Unfortunately I haven't been able to reproduce it no matter how I
> try. Various combinations of USB ports have no effect.

I admit that I'm not following this anymore, so please disregard if
it makes no sense, but a quick question:

Have you tested the same kernel versions which were reported to be
affected or other versions? In theory, it could be a USB stakc bug
unique to some 7.3.x releases.

Regards,
Michal
