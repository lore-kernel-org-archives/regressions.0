Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294632;
	b=rhzPPjITRUIEUJQ4dYJQWM/MuLsd7G7aP3tHWFvE3nIJMncYhOGbQVxI4c4nNidjzNNo
	 1KQku9e37+wjYTwmI3Hv2WA73a2sGyFHf3t0+RkdLiX6m0IwMAsadXH6nAOVzdiUgNHU4
	 5PlNY8q5vupscgnee0vSH5Ha9vsmJBokycXbnqRXMtfzgm497xDovtNDxsq6rVewOsk9h
	 BmXR5P70ELzRCe0SUpY7C18v+hdBKc1EDheWzRhklZsPSBuPik8xkMne1KjDE9mAablMC
	 xpYciKV8JFYsX9JFU9WBXZtDWZxlNnlqT9JaY/CX1s9woWEy/Uynt1y1OqcVeyKFd2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
	b=DT5JQqlAdgiYiDXqPCO/7KxbDZy96RV5oAfBxoh+lrbcVcmmqB9ifrsIv2nP+xQ5UlK3
	 UhkTx1mbHdZWt/sVSB5/fheb/BG+4P3NnhKIdJuCiO1Wgp/aW4ZTWagWMs3Wxgah5zZ3V
	 tsxRvpVcHL3OL2Gbi8HCbba2A09MJ5r2LSeHwZRjf7GeGFEQKQiBhGWi0cxcF7DxpNKUa
	 iVsjBSB130L4ASctcT3iRIIP6IDBYie+9ksKGyBy4X0j8yyXXyvsrbvEF0FM0KLA5nlma
	 MnNfunBT98BJWwP3WEbNaK7rEjQ9BQc1vDrz8Sln3gcNMMoEh7JOhKBrU0UlYwSuYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvckOOdI;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C66606A320
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 14:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvckOOdI
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so14344521fa.3
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 06:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294630; x=1798899430; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=TvckOOdIqAi8OHodw0t1kfBdKo/cZ4kk0iM0zYEl6w+70bB8lSecwpOCaynusPrLks
         KVIe6NRZ5pj6KVegzrANztLVB3O1WAEsWtPTkmjqpYMxktfG3oNjYtVfKH/VEtDzRO3g
         gmM69Jqh+7z7jOSOhyIwOHPsV1WFEm9tF0307lnWmSVsRQZGmyz8SZ7jbeKNAhmkZsVC
         XVknOsugu/5lbEOHQ8AHeq/h3Ct8F0wZk4LYQoeWXPVUUZP6Hl3Osua9oIYMlbLU0VjE
         eXIQPOcf1BF3FcWLZ+zVaKaNkCPCM79dHh1mgOOO7SBwgIGUvkzhQNT/AcDm8UUDzBB1
         tA4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294630; x=1798899430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x171+kVH/imFGb5HdDm/trQMDJN6+MgMQ//wGbI7mbk=;
        b=iJ7LueQuOgcTJSSTbL+Fh6OVZnLPptZEM34lwcv09zcqcqBXab/0VivdilqUh3c5qP
         cZ0AqX5mLJXAhKmHBUcjgXGNlUxeanpBK12YLaQd+bdYqHvmrSf4Bv6J9ZE+M9vxmsbR
         HfpCjMIVTLiButf6BDa4GjInLQm8/VPI1Ht3/ag3RAxjlkzFAhUhNsG2OfTUEQpSZY+E
         iWp1+aMKZ5qAwpFibyMMSV4nwpHSyzQbZ7bb0VicjrH4y6E4KEeO9gj9bdQH5SeV7VXg
         EzeF4FZIOZ48LNC0S69B4Uqs0Y5c7SqS9a3KdAKfOYNrZiulIcKj+NvzpSTqy3DNCWIg
         x3vw==
X-Forwarded-Encrypted: i=1; AL+hErHtIFWcpDC4dwXkTGnAxNam6bzEdh6hLviSz4u9Ay9PzHjWk6VOFucr7hBuGUHfQNQa5SMMrNsuRDgXYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJngyr4lBCeGfDl9W5DbX/VYFbjJVr07SjSkBHaMF2iWlwPQKh
	WYKoGTO92XreSEqMbhLmGqWJgVAIF3JNCWes+s4uj+PIv0Vxf0kCxcyq
X-Gm-Gg: AZFdTZefM6btjc++haspaS8auJoSSICcpFbF+0odVpUzxEpVdO0/cK8A+6eNrK4RHvZ
	nlkss4bASsfNOg7PUan2OockmUDEx+EuGiW92h3JHrs+8DB6AiXVUPaUa9QJAjjEZ5j+QBVdqyd
	nUQIhaWEFogIVPRBkuC//4r2wqVO/W3BMSMtTF85cJs4ZpYybtFrpKIHgcfbzY0qEjRdQWdeENK
	4UWdh13GejogGYXPwci6CUxelU80uMus1M96gTHvD6Gso6xQxVIxAGa9Q5IzmfJtgcDiUJQMIBZ
	4RlDXMWMqP2lKImQGXJF2JEi35rxDAxMCyvIed6+ZbxiDYyvGjU+znneufumgvc9DurjXOe1xwz
	EWUdOyJca/teAALreb4VQ7zXvNNftFE6RauaNChEjaCsN5mthNkEYf/fPWBytVZll8u0oxUKzp5
	NEufpCUgJaHL8sa5NZqcu6nHme5tPpbYTtf5QJgvQbLJcCZKLkQyWqT5NbTh5hkZwA0ccbC/VoD
	gI4f2sdUqffs1xDrDQHtMqZICxn4rmWmmUQHbf69ysgfA1UOtclq+yEV3ipwZV/IPBy6/xAwr+y
	fNHmoqP9b9xCEr1hVsnSsoXH7lcM/FbPomx/JjIO/IP6lR3gNIO77ihQsIp0EzLeWA==
X-Received: by 2002:a05:651c:a336:b0:3b0:22b1:5f63 with SMTP id 38308e7fff4ca-3c253b5a0b4mr31879561fa.14.1798294630008;
        Sat, 26 Dec 2026 06:17:10 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm49838281fa.34.2026.12.26.06.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:17:08 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 16:17:04 +0200
Message-ID: <20261226141704.24464-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Stefan, Uwe,

On Sat, 26 Dec 2026 09:44:33 +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

I don't have a Pi 5 either, but I tested both on a CM5, which also has
the D0 stepping: stock bootloader 2025/11/27, next-20261211, and a draft
CM5 dtb whose root compatible ends in "brcm,bcm2712-d0", like
bcm2712-d-rpi-5-b.dts.

- os_check enabled (the default): the kernel didn't start, and the
  board needed a power cycle, in all three tries. I had no serial
  console, so I don't have the bootloader's messages.
- os_check=0 in config.txt: boots.
- "brcm,bcm2712" added after "brcm,bcm2712-d0", os_check enabled:
  boots. Nothing else in the dtb changed.

Phil confirmed that os_check looks for "brcm,bcm2712" [2]. Andre wrote
that mainline U-Boot picks its memory map by the same string [3]: in
U-Boot master, rpi_update_mem_map() in arch/arm/mach-bcm283x/init.c
matches only "brcm,bcm2712" for the BCM2712 and otherwise keeps its
default bcm283x map.

[2] https://lore.kernel.org/r/CAMEGJJ1Eo5GRFG-y6U8_Q_eyOMJQN0fLd-Ux7ME_PY5x=aMYKA@mail.gmail.com
[3] https://lore.kernel.org/r/228b6779-9262-4b73-9864-d887da78fd0e@arm.com

Best regards,
Artem
