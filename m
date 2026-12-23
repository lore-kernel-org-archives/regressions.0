Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033909;
	b=IZK5jZB1BYf8RHRyAg0IhkbyIhNz0gQPQ5qCvPisRwIYalDE/7C8S8/KyU9sNEPwrNeR
	 fCz2Gd1mJT6zn9pj/Pcjkt9hABcZafoQpLVYf4xblvgo/C6ylRWZxeUNEQjt2XaW8NRRm
	 uhDSrEjJMauwW7f72BtWPnAz9kUjSXucrBDp1qtnRek3OoxP16yVi7l5Wia8Y7L9peJVf
	 IOy5mZGqH99qKVXc90vmreZzWxPnG4G6+Oe69ns7bnjIfk3VcauUf5/2WMsZl4J2nxtKi
	 hk28oiqK6DFjb9IBOsHz6OVyxP7KSZozdJI0STPuWaTOcC3ogAMWJiepYuI/yhxsXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
	b=l986o3zbM65R77gDTLxYQFvlGVco3oFyxeMuHjVgGu6uQPH5MlOW1j2Sgw7JYmd9iFSi
	 Y8wBxoL0oSGCsgCyDpmUsXtm23//cE0rcl4afr6f4Y2DusMdV0GQNYQ42EUH2dmoLlXtx
	 riyeTrvYOVsty7mnfpnq3QcC+/EKmrKd85f4URVvCTr+pDGTVzHvUXtSS/y/TMAn8+vxT
	 idKsIWYx2KsR6es6bnNm95WZXPj/skZjdvZGDph2Kz6S6TdHFRmJJ4w44qCRfoWhomC3U
	 PT/R4yQ4GBMvb8wg0vFKnBlnzWLvHU6Z5X+t5nXVwucXOmKIukSvSZ0D65MSrLtTMfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COro2W2T;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CC7606A31F
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 13:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COro2W2T
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c526cd606f0so267004366b.3
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 05:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798033907; x=1798638707; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
        b=COro2W2Tb7e0IzR6h1VbbTiQkaQLYCdjm4Rr4tNx+Fd/ez5VYXEC750QuZQOEtPexQ
         pYR78MroNWb4YACa5gJqJ7pF0ZUE79AHILNblWsp02+JNTEwLmtOlxcfEs6XKl21nlx5
         uW/WKRxCjgm1DnGALvnOcNYn4/36Ji2E6OXs43f31n2GYrepoDrl3I8G2hS3rvdD3Irt
         PIf0KQAJOsa2yKzYiadJfnXLZ7sYfU2Sx4JG2mJbDvOG0nUd4Q0Sj/pizsHEFDSe0H+x
         oR1oqYpDD11QyCQtMRcNNQMPufuCv0ibXDF/Hs4hjbkYhIQhWW8GzYtnhBX+0Xd/O2oq
         TgUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033907; x=1798638707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ruVOLHOkPEOiur5x/JNBOaZzzSivW8u9VqmvxtBNw6k=;
        b=JrXxWvAeATwnF9FULpvUNafK6dh5wMYKouoObqliTwI7UIaoq5fSIlsQpNR9vqeWeu
         KkdLXaTLByTG3VoOp3Jbmf3NW2y8+IH0S59NQORcsMpTs3yHg23YpnEG9YTfCz2dl7i4
         6Re9nzqxZJUELJuaSmtL+F57TSvv0DnHJduUunrgu0iV4oZFGsuHT1kSLCJ/K21lpy5S
         P5IAhT0o6V3yiqE8VVNruHMVFc6Ckbibl/WBGXxZHfRqime90zgBHuJNnv8wf5poKAHB
         doXRSR1qVvpJrW1PPvpezrj1T2rFNTkkweXrH7hTcja8OoLOyMwArT1jbTH+vWjlL906
         0W+w==
X-Forwarded-Encrypted: i=1; AL+hErEdSFzZxoHxiZ0ede8vZzj7uDdIdSfNvlidavuc800hPCpzN+hCc4+xo/XasEK3U36NBAirDl5Ht+Di9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkGPVoqvC93SWnYyDLS5TQxpnO7EUhhbQ9Xp2GGvIPo38OiEoY
	asH1XEWh5Q5Zv5XyuUh24NysyF9n1dDHYVHp35ZIatKvood/9o+InGBdkj07loab
X-Gm-Gg: AZFdTZcTs/q/4yRoNZjVb4UhOMc2dcOyxXPTuGlS3LkvKhojV45WxX6p0fceQBzHllg
	mrV87vzDm5u+dzKtwIvApkfHCWczBsP8UoZthWYC5rTL7iVyrn/LNH0xxV58Zy1LAjiRSrTTYIA
	qg9fUwIvEtUc8YlmVqeg3JtCBibTCNi/79+22f43Sq4QEBVfzDtOhq/L8zr1POgySpd1H5IpgmI
	iFZUAY8zJ5eVL6oZR1/QZmTbE8KjDSU0Qb1pHKWrCdHumbppXlTWbdzqTGENTrllBSFZm8MUlzo
	ITIkYIvE2tHgugGTPma1Z6l28tTX9eTHYutQbP3WKpvrHb58EBN4Ny0qcc/LsGP/KbTCam5Nama
	jZYHkTH7FnGF7Soe0aEucdzyl9DqbnLUfXxgtFXcM5+t02P2D9ZDLNrJEH1cRCN0Mu3yGfQod0R
	aUk3ixkDn1CZtD5qfG99Hbl9wAMY6YIM8o/xOQxMvwVeTb8MXW9OHZgCWca8N5U/pSURzvyZC5h
	eGl946XtJx4uNc0fuII6Vi+ybAfy87SmCNDLMEVfnzOZq+nLXgvEvenx/s1W6cv9Ah/PRsUWCc5
	essyoEWw9RAFr+UtO03FYpQtZksprOxz9XFWNr/Ezhtelhr4LnViTaE4kIRaeVCbncw5u/jVwuR
	84lemtV9yKK2K75zV8CODvTyW4T8dmCwLKBzgJRGa/6gkCXGDC12UlDslYCC29uACG0wUdfU+ZY
	7jZEuugfVjopO48IydMRWKu5w=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr360879066b.42.1798033906719;
        Wed, 23 Dec 2026 05:51:46 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637566sm329148366b.61.2026.12.23.05.51.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:51:46 -0800 (PST)
Message-ID: <8c6038c7-f6b4-47fd-b932-51b5ea26ec7c@gmail.com>
Date: Wed, 23 Dec 2026 14:51:42 +0100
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
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
 <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
 <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
 <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 03:51:08 +0000, Ping-Ke Shih wrote:
> If you uncheck the "random MAC" in your first step "NetworkManager sets
> a random MAC on wlp2s0 while scanning", is it still collide?

No, with random MAC turned off it does not collide.

I set wifi.scan-rand-mac-address=no in NetworkManager and tested on
v7.4-rc7 with stock mac80211, your core.h patch, and the 3-MAC core.c
change (with e0:xx:xx:xx:xx:ff first, taint=0, power save on).

I tested reloading the driver, restarting wpa_supplicant, toggling
airplane mode, and taking wlp2s0 down and up. In all four cases wlp2s0
kept e0:xx:xx:xx:xx:ff and P2P-device got e6:xx:xx:xx:xx:ff. Hardware
decryption, RX rates, and gateway pings during scans (98-99/100) all
worked normally.

Once NetworkManager goes back to its default random MAC scanning, the
two interfaces collide again on stock mac80211, so default setups still
need a fix in mac80211 or rtw89.

AI disclosure: An AI assistant (Antigravity/Gemini) helped me put the
test script together and draft this reply. I ran the test myself.

/ Fredrik
