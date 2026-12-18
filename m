Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610809;
	b=yx+WVcf3Yj2MlPF1MYmJEqv0zzZk5QUjVMDeh9zo48OUxcg2hrqBmE1N2Q6ASClAhXY1
	 r9O2wIeWeacoqe+sOFBbRpSuTMz97LlQ9780kev56I7/vHn4OhwfR9gqQoIBeCDjpymrH
	 dmJkUL2gzT7FDKcJ3VhdRTLcxaNH0YzCcqWE1pqNMw7XJqqHXYQhQWmT2qFriBtIUP6mY
	 dAsaCmr33Gfhf4coHGyuaXpVXo1QubJU2snPZMDpgX+CcJLmrpVW6f7mhAbrX6JgEsqxr
	 rLryHhxfrERAgIrgEYqYLjNNFFL3Fa1QoxGrvUGo2kz/eUsfQVEQFF3bhb0c4ulfVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
	b=sXetUCXajO25czJG+EthPOfonrb85IvGLnqJ95B0eaPfg6obJnTqnwNpfoGFXcd6952n
	 FKEeQGkRwQ214iaG6FO3IAlgEHj+6/ToulAPGoipDgXoGV5Ct8slW1Ml0qS6WkhIYZYYG
	 oNsr27h5bInLFUD8PCE8fxcDEovJseKZR9Dvx10TP2wy8/Il1IbU1badFburT1RFawlNm
	 lMDWFLjeyM+ReJzxaSMvn7vY/W9OcM493vI4aZDqFVgeBtdym2c20W1xCKT9vgYKg9N13
	 UJILI1fy/zATsHpHZclWRHsB+mrQTMN+v+wiKM1O3t/Hkn70FEQa4lw9xpCYoHVHSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/g2bLEr";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36AD606A680
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36AD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/g2bLEr
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so320463566b.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610807; x=1798215607; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
        b=b/g2bLErtneitik30mG0XEJq8AiUptQot5AvGJAy31z/NsRiwPQ3EKWVaSoTshBvob
         7BDIP05NXjvbS94LVlU0Kmii6WNp3J5644uFe80IwP5EA5AKdZJV47EbevSM2jbFzC6c
         5CbGt5qNqRy0HihZ9EQAhYgC1O0uKDsYqJ72N3SkB2VTsSk6T3PwQUjlT4YCM1EjpoQs
         Ulk5l2a2BbG9X+LiZeHmEeictZ0zoST3X4uUPyA+fMGKJtg+YxLOI58KNKVuU83tY/9J
         jtVBQpdkmosQqHQxBadP3O17vOykKjSwwcwD73ho8Bti78me0lpvx0RnijSgjl2hQoJk
         vqJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610807; x=1798215607;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZLRsiA0v0qTUCTsBCSfvZXE0XaF2KZjr5WuFd7Us90=;
        b=kjtZfiq+M2Br7CBWWY9qNmD18hQXPC6amAC0F86UPAR5qqcy0zLlwPluPs+BYqBakK
         U/XjofDGt+by5nJC816+B5SvJZpMAxyLSuVhNKDYtZlBoNTB6Z+jL1PcuFgGF6H09+uQ
         z1J8PCSdNfIMpkJ75XZfMO2+pEP5b0YAwbjfyGYxW/dhfQr2oBVZlIlQAEtz2QKsArxa
         JR1NoT1uAoGCczcGVRaCSuiwbZmRewWPYSBizI2yY96y4UWUT8uua2O0e8uR+8H/y5af
         EErUY9x8yhITzSCcR7WcM2R9+KcPJzcpGh+pJ1YmzmHh7+FvlAa9EOOuEsjwakuG1Dk6
         /Hjw==
X-Forwarded-Encrypted: i=1; AL+hErGhVL+URXQX0y+MF1zRCQbKAxQe++62ZO7lnLYzqh/zYAUjCV5qUlMGhVrov+7UQudLMPoXBaxoG/ODBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyLEX8i4O+eY0hQ0MGFpudzOqrjjmm/R9Qd5zQWSok5t1Oowp6
	68JvKDwJrHIO+F52c+ar2osqniz7mrL+7rR/2YKEokDi+7FOuIQgOvB8
X-Gm-Gg: AZFdTZejRLBtv+p/qaOa+47JwTawZ5A+hjU+DaQvJobL1AhXyN0IJakrgEq9VepvizB
	r+zT41PCa+F1X4Q3JHg8Xv2/9DtWrDcfwyhIRxvmU6t4LTC7eKz5TkqatBw0kjmCLaPDNldcA/f
	mpQyAB4//Z53zQ0NUa3OarQNgJMyaXmlSLNVKvl19UIL6HmwCpf8CEbGCWIVX2CkyknmxP9vdOc
	uJd2u2x3IblBJ0BlatCSRtKiFrHDsYoMO6iiDsT+G8KPokHHQMf/HIH7g00ElfnKte6XHHqToYu
	PhkOmfFX2UGo/MIpmD33LlacRKYO/yoDcwJ0Y9x4BIewTWS8jWXlnPCd8UomBs9NU1eLv4EovLG
	0718QvUrq9m+GmhMp/uf+cNt9i51NF1VZNFnNWq/jLEohfrUh9FAV0avyHY+AWikUdzdEhZ1kOe
	gMc/9eNBm5TPDE51VQ2wDsKZZXlE8mC/Gy7MmyjysSuUoPrVTD33b99p6irOiPmEiNwazjkjv16
	87fdpO7V2pKNr2kdZ7QvIdQ2G9Dyb09gqAA0lXxS9Adc4zLrXt5CR1JPrE7QyfkGw9pm2SUCtIK
	lLVngaUNrZupptO8NRTtZE5rJvWRMKHMaqwWgqSx3MBI7DOd53C/txihqvbLt5zJ2g+bTbJvhCQ
	pVvNmInKuEpQOmXdMpjg1/2dOevZGs4FOaJ3QbCKzJmQk2RpLOTcY3fpzHE37NLTxMbWW1NNMEf
	NIlD2wF/wunTLsoOpQsmAf9UM=
X-Received: by 2002:a17:907:b40e:b0:c56:4e60:6165 with SMTP id a640c23a62f3a-c56bf43f352mr231544566b.1.1797610806739;
        Fri, 18 Dec 2026 08:20:06 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm273497166b.54.2026.12.18.08.20.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:20:06 -0800 (PST)
Message-ID: <e47da7e0-6e1a-4cce-9114-233ea5eda20b@gmail.com>
Date: Fri, 18 Dec 2026 17:20:05 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Ping-Ke Shih <pkshih@realtek.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
 <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
 <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
 <93d611aa170a47039f873152b5833f42@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <93d611aa170a47039f873152b5833f42@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 00:45:26 +0000, Ping-Ke Shih wrote:
> In 2e57a53c00d8, I only thought power-save case (and a little MCC case) as
> a quick workaround, but I missed the case of scanning while connected.
> I think this case can affect all WiFi 6 chips, so we propose a way as
> below to be a workaround. Please test if this can help.

Hi Ping-Ke,

Yes, your core.h patch fixes the scan-time RX drops on my RTL8852AE
(Lenovo Yoga Slim 7 Carbon 14ACN6, vanilla v7.4-rc7, taint=0,
fw 0.13.36.2, 5 GHz ch 52, 80 MHz, WPA3). All tests ran on battery
with default Wi-Fi power-save enabled.

Because the separate P2P-device ADDR_CAM issue [1] also causes drops
during scans on this laptop, I tested your patch alone (no other kernel
changes) both after deleting P2P-device live ("iw wdev <id> del") and
after s2idle resume where wlp2s0 is not shadowed:

- Scan gateway pings (2 scans x 50 pings @ 0.1s): 18/100 unpatched vs
  99/100 with your patch (and 98-100/100 across reassoc, link bounce,
  BT coex, and SER L1 recovery).
- Active traffic during scans: ARP (1/10 -> 10/10), DNS (0/3 -> 3/3),
  and 25 MB HTTPS downloads no longer time out.
- Neighbor scans still see both 2.4 GHz and 5 GHz networks normally.

In short, this workaround resolves the scan-time drops cleanly on
RTL8852AE. I am also happy to test the firmware fix once it is ready.

Tested-by: Fredrik Söderström <tirithen@gmail.com>

[1] https://lore.kernel.org/linux-wireless/38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com/

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this reply. I ran all builds and hardware tests myself.

/ Fredrik
