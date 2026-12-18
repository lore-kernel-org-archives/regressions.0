Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610910;
	b=fjBSfN8xOvZserpSeeum+EJZ1oAF8er1VxB+QeONW9Ss74wUoVz7Zi2BgDFrdYZG/wmc
	 rj/zy2mtPBaHTjNmj+5sqMWtdI3pwgUZNwTJeFpP864JrHK63feBFJElbCzYzNVMVJEvQ
	 ofqcMD3049xHPVt0TpAcDHEHS5UXd64rCmrBHa3D0zi61ojtPb4Hnl/+t7G1Q43j3titE
	 b8m93LMJ5xX89wfKv4QONQ/l3mh5kfaA07sPpni0mfY+J3niaokZZ+rLjWmvukOCEzHf9
	 E5fXiHQlIybqURfm/Q+NKYI1kvlNHYM8rMdJCx56PpKWDrAbsoxS0cDmAswwB1xNubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
	b=h2A6BAgSO+za7WnzoLzsmaCGKtcS7EegX8sJLgqZeeutvywPKUzg4uJG+glQrN3ronl1
	 66GBht7ZSdZqF+nf9q94osBVfriVWw/AQcEnLZbMw1xvDQcY6AtCjMVjlF25lyldcIIlp
	 wxKmavFSpj0wUUnRYTxUbcUx88L+F0/mphR8kumjO4bBsUxitHRzL6GqKnWeszzOaDyl+
	 hkHJNs1rxYtOIaqpnYFICpexM8VH8lEdajXbRpFLdMsp0QIbva5YqjRa6EFuHdDKZLhko
	 XUXgy1Lz45IrxZheMEBGb0UNQ6vgtJvAs92LYY2qpQmopDlF8FcbOS6Sb3ff1tiB08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmRlhqdw;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4894606A68E
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4894606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmRlhqdw
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so295077366b.1
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610908; x=1798215708; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
        b=FmRlhqdwJuNzmhIclhOCewc8iY/RIfx4j2IM/bQcuGJZqGI8XcaiVdaa0Xgn816kmq
         Shmzoeqtmn5BZnGOMlFIAuSlK7EoMChYWZVNrDX4aqXd7+S8CB9+LmQjpTUcrzqnKRI5
         aRTGQHoC6WNjhptGsTQoIQ3xas8B7/ovjW4M1Pqpjvm62M2uBzC3LD4DpmfHvHE4FHIH
         lwMwmutTfMFXqI/aeQ9Ra7HdIn+Rj8HROmxszSWuUKdWQ49VmWO4kT351Ml5DI9X0wsO
         67T3tH+n9dbDuHHyH52FOx4L28cqImgYmH4rFsiXuLl9skatPj7hOEK08OEjfjIkxKg+
         orYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610908; x=1798215708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FSCGS+/jaXrySp+zgYzp3R/Hi4by7KmYa6eRW86A61w=;
        b=aM+F49ZZs/LDMedX2I3elHa3FtcGew8+2ADqn3YVDmaeYVplDhpocZbwTixlPntOFP
         +mD9YkJZOSi9gytLMmpj+5PKRjcuXAn4+fsPy1VDORi7seuhib49PlGVd0rJ9y3JHsBc
         F1xFJ/bzqzx95RVjgrgiIx9Uiy01sbU+2zI+G0zeMM+k4VDzvZl1Eiw6vJqjwLkoLLRc
         zV+U4U2u09RzoPv94p5DJZem2gNvUFmYuZC8Z657lUfeJqDnb4CNmjXBnJUUfrP0mKrG
         beyDWQjHI+YHf0Vu7TLR9aq9Qqo+/39b0XDBG1/iMGfHMvvV+K7uGzrgOYapI9GyNTn0
         Qidw==
X-Forwarded-Encrypted: i=1; AL+hErGfBOYnQkLxveWVOl83SIivr5FMY6o/Cg7IFm0hXppjQNBlRTY/CaMZm51/oNA0AlpLeAECWAU2kXxq+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1j2Swd3g60cN60PU2NUFNW/NIzEp+Jcn6DKYviAYPGhzTXSzv
	3IQb00ly5rVd+G1i/KDTZmsPc08DJXVQ2TJ5HaXSyp5jq7XkmX3v9t6irpbGHdZvVHM=
X-Gm-Gg: AZFdTZdADPfPm01qenv3YwT0Kqp8ieqXIZkLca/Ue5WlAhbbYhKTMkMLQzpf8dr/QSn
	Qo/aIJGCHIJehE8F6lkKnOuiUsnE6qR97EWJopNxEFF/gZH3Ec2I0PfZ6RuzXwPDNBsZaLanCd3
	ZamSTxViup30mNGibwtJjVlb2Lmk1P/CAavVyQCG3JF/kRFh5cRaOqTMSLOfytJqVrFjpgJV0IY
	YTCbLqMhUjDDdfH3bG8CHjr56ERwrAWpIIRWR7uX1YuDC1JIYmtF05P/RUIOuWYG7Y9CRwdiWWN
	ivawesuQV/MZwjHrlsarbQmfQCBDkR//ZNDkGAR0/dXI/SYpNjd1K8ib9JC2LtZ2xuHlyqeCbCz
	hQGUnAUeU9Ca8XDVfOEHl3FUANkkzsxCuNmAz+17ZH+CuZya2wj/2muxya6gkQHPM/rcSwHiG0m
	MFjm5XxzOX8vUwzpra2bJnetggMTeJpzTUsHOzf/K09Hc03KUjxNK6iOwBRlKobjau4bRtqALqk
	cUVucgSX56VVrr8lsL4q9x9nuW6djtTHghBcULbRUziQ+k2+TjLXly4aBtpyYks0k3ViqkiZf3T
	AsiQrOTIqCSinShwcu8KeC4NuiuEsK50lJloNx+XxORwNbwnqfSRZecYJC/hnSo6ASuHCWjxqiI
	KCR32NbmB2qDfwgcb0KBly9FAC6IiHCg5VVSHPniQ7IsbhEG8JKEfh6+8V0y6P5kv0crO7jE6vq
	WLrStayAPANR8xLIF4ltmA+Ck=
X-Received: by 2002:a17:907:940a:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c56a326feefmr466092266b.1.1797610908042;
        Fri, 18 Dec 2026 08:21:48 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm278362166b.70.2026.12.18.08.21.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:21:47 -0800 (PST)
Message-ID: <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
Date: Fri, 18 Dec 2026 17:21:46 +0100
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
Subject: Re: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <b259e31df5644450840b49be5ca03fbc@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 02:54:15 +0000, Ping-Ke Shih wrote:
> Please help to test if the change below can help.

Hi Ping-Ke,

Thanks for the patch. I tested it on vanilla v7.4-rc7 (RTL8852AE, on
battery with default Wi-Fi power-save enabled) and ran into two issues:

1. The posted patch fails to load the driver (no wlp2s0 interface):

  wiphy->addresses && !is_zero_ether_addr(wiphy->perm_addr) && memcmp(wiphy->perm_addr, wiphy->addresses[0].addr, ETH_ALEN)
  WARNING: net/wireless/core.c:1012 at wiphy_register+0x219/0xb40 [cfg80211]
  rtw89_8852ae 0000:02:00.0: probe with driver rtw89_8852ae failed with error -22

2. After adjusting addresses[] locally so 3 addresses register (tested
at taint=0), wlp2s0 and P2P-device still end up on the same MAC under
NetworkManager:

- NetworkManager sets a random MAC on wlp2s0 while scanning.
- P2P-device is created during that window and gets the permanent MAC.
- On connect, NetworkManager resets wlp2s0 back to its permanent MAC,
  so both interfaces share the same MAC again and the same symptoms
  remain (ADDR_CAM slot 0 shadowing, hw_rate=0x0, SW decrypt fallback).

As a local test on top of that, also checking dev->perm_addr in
mac80211's ieee80211_assign_perm_addr() kept wlp2s0 and P2P-device on
separate MACs and restored hardware decryption and RX rates (tested
across reconnects and suspend). I do not know mac80211 well enough to
recommend that as the right upstream fix, so I am only sharing it as a
clue.

Happy to test a v2 patch on this laptop.

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this reply. I ran all builds and hardware tests myself.

/ Fredrik
