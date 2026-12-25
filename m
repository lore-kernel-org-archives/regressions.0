Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160515;
	b=atcW9uHpxYY+eKhzAkUFJhtTSmdKIuUYluOJmCQajRfDnO8GjHtWW7gLiVJmWWHFlWUe
	 9FEmH379Ye98CNEPCKsbfZ6tF/gmzVOZJBet3IwNekteiK/AhxpGcRNm4eg0/BMTpytvz
	 WOcnmKlNRmBw4n7+JsQa0UxM/SX9sM+MeDCVjlc7C+VzGZ5vxtzJRsKdfxNamriqbG6cX
	 aKLtvLoIW4Pw07M1GRlw6dFom2GYYUJ40BFwq/oiwuIIjcB+sqqjLmnVYjv2QSVIfeWzI
	 lS9WoRibOZ1iXbG58tDN8WUKVVJNUsqwO03w/stHHhghMxnc4v1P0+szK3wdQ9ftUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
	b=zlHDEQ76rskPsrGD8aQuyqBnuZ+oQreI9FetSOGVR8W28yGWqHAg+v/b4Mqc3Wmz8BdN
	 FxR5RcEbOW2vzSLRo6II1zpfdYKttsXPp1NW2fuoz8ZIeoBs3dZq1FvqkhJ02Gkl7mqRp
	 R/d9TQDXPUhxaPs1qW7vcXzB99iEOgN5oYIrz9yDw5qsxYOki8ZW0PUAJ2UHVJ7rZGkqN
	 gQrhw+2grR32Y+TtQVfxok5HsVbGJuw5azomEDss1AoK5/WCRPA7flWHVdE1jdxkBlaEN
	 7ptBPcM8Z6iiJ0J6Q04PJCA1URY7lKrveCXfh0LlQgHV4p1eMzAnRfQQcFRSl5oLLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH8Ii479;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689A5606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 01:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH8Ii479
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so19679681fa.2
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 17:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160513; x=1798765313; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
        b=QH8Ii479Wo2WcG7GL9URoUlv5FWVtQsGjbMYBRzrgyBw6qihd6aIJoijJO2j/w1l5X
         cn/PTVjEJ24hMti5QoXDjmswtknwUwPrF7CwaGXFgh4uLsI/S9mKctxLiOjoZ+H+q8tV
         Q4vNWZ1+/s1QZJLSWUNVVjr1mDksPcEyzk3Nsy/n0A9exoRK//bQP4pI1NnhVpTelg64
         IZ69c7UnMO2EGPULyCQNtA3Miyd9m7VrhdOykz85HD4yNlDcrrnRlwodoSbZPK7PW4nS
         E+pTNC70qeloeZm7SyioK7KHEgZkNjnVw8o0gkZl4si9ywlSCmMMux0zrEPCGjnNEoWa
         F5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160513; x=1798765313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJwJBUuauSxAhDRw1WW/qTXqHx4yfuOoYExBkdCRaU8=;
        b=h2DdZRcFKD29F5PeuslUKq5VGnu+nbFK4AccCeyXqTuoiRk51/QiPPy+2PFYlHSW7A
         U3ksAy+R4q6gRQ5UsI72F7V+3D9KY4Bei5xddgD6Ga4JUkC+dMRYAaZBggE+GSBpkmLf
         8rn78ajtleVyj2AxJygjsfl1+n7AD6TbR2LLPcF6eP2EcvzSldYpdcggeze5lw1tRLfQ
         KYLNNrA1FC+7lQM6uBbslHO0uwAZ2s2oOTWUScZ7+idZIGsZWa5e6DpiM9pOEIUPltow
         s74pN7EcBNdSb3Hk8TjyNLm5vG7my76J03rQoOxnALHdFHj9CaeKTuLQfbPWzJOgcJdd
         Awmw==
X-Forwarded-Encrypted: i=1; AL+hErHrhglq0W75TaEqOHIXIM2KYZtfLAiOc0dt5NM1Ksnd94PYFsJmyqg97/uOcYzOzlVSJsy8Lnp4jXbV4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG6YAVamzFpK0MgZGReqosisMy7qlsO9qZ3+aOjZfl1jO4meM4q
	38rd2m3ZgEgmv2IJBO8LE4uZobk5QeYAjUY+23NToWhpAUODksOxy/LC
X-Gm-Gg: AZFdTZf47ykWYU4CJ8Y43wNNOJYIsXh3IgSINKvcRRIDMQZYspza1TJGHf2UD9Nnw2r
	vnljK1uuOMLJmyXvCrM5YAV/BwJi4MvbNs0q5YosfFpVakxBrZ1NVDnbWwwIYRT3D8OpcKAsOD1
	1/KD2WS+G97zfh1GylQyUVY/LWZxSjuqELC6KamWswGk3z1+Wp5x1d+yiATKl6P8Wr0164TMIO/
	/fnc7SK6mGzZa5tnRbGgOu6xhC9bWaj14/QqXJ0lm23SLUfw5Mmcb/oiHd66WyCnE+T5SLdklR7
	oVU1VjxXDROgUuy44hFLmT9xep1MInPmFPDPY0ngFB3yatXeQNyZnS4t+i2PTQoWtTtbROuaa1e
	mEn7Z+w3LtPxYwu3aDT0tFpbQP+iCBfXsQosmLyQEXY8VTLcsh8O03LNc7tR4B0ZC1tMQL5h4cD
	MIl8Fpn6QH8ohjuuSWYQ2t2/GnpsV5WqUHA57mD7qMetl6JNZv5h0FA0rrICAXdDG1V8tgJ7CM4
	3SJI5bU9y8/O5UW6uLvmAgXY10xmjvI0Xs1N+bqPZEEP6PzBv5oUPCX9MgLysufiCVsSaE5pQ+T
	bQZ+/COnTQWrTLlkakuZ+opzlf5/2sVJXhFjxa4bZSmV+2qPNnFZkHfTSt/KWp5O6PYyaxPwBBm
	nuNMEKzPq5h4wsOUHNjo7izYvI+UuPD/EVZiRfIAEw62cN6SBX9p4yCHh7wjivALnhbHLyHak1T
	szR+QFngfVWwXSs4oxr3NmOGlDM8doEVs=
X-Received: by 2002:a05:6512:124d:b0:5c5:8157:e08a with SMTP id 2adb3069b0e04-5c5a3cff514mr2658353e87.27.1798160513099;
        Thu, 24 Dec 2026 17:01:53 -0800 (PST)
Received: from [10.64.173.192] (host-217-213-88-100.mobileonline.telia.com. [217.213.88.100])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4c12729fsm39838841fa.39.2026.12.24.17.01.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 17:01:52 -0800 (PST)
Message-ID: <a7d980ce-84cd-43ce-aba7-9b98b2f62bff@gmail.com>
Date: Fri, 25 Dec 2026 02:01:49 +0100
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
 <8c6038c7-f6b4-47fd-b932-51b5ea26ec7c@gmail.com>
 <bedb1ba175a242b2a7484cc9f6dc0876@realtek.com>
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <bedb1ba175a242b2a7484cc9f6dc0876@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 24 Dec 2026 07:14:23 +0000, Ping-Ke Shih wrote:
> Please apply attached patch to see if it can work to you.
>
> Note: it still can't operate in MCC mode that we are digging.

Thanks, the attached 0001-start-CAM-for-p2p-dev-from-4.patch (cam.c,
cam.h, core.c) works cleanly here on RTL8852AE (fw 0.13.36.2) with
default NetworkManager (random scan MAC on) and stock mac80211.

Tested verbatim on v7.4-rc7 (taint=0, battery, Wi-Fi power save on,
5 GHz 80 MHz):

- With this patch alone, wlp2s0 kept addr_cam_idx=0 and bssid_cam_idx=0
  while P2P-device moved to slot 3 in both (RTW89_MAX_INTERFACE_NUM is
  3 on v7.4-rc7). Hardware decryption and RX rates worked normally
  across driver reload, wpa_supplicant restart, airplane mode, and
  taking wlp2s0 down and up.

- Combined with your RX band/freq patch [1], gateway pings during
  80 MHz scans also recovered (94-100/100 vs 0-1/100 without [1]), and
  suspend/resume worked normally. I am keeping both patches active on
  this laptop for daily use.

I only tested single-STA Wi-Fi with the idle P2P-device created by
wpa_supplicant (no MCC or Wi-Fi Direct traffic). Happy to re-test if
you revise it for MCC.

[1] "wifi: rtw89: rx: fill band and freq by link chanctx"
https://lore.kernel.org/linux-wireless/20261221070818.21824-1-pkshih@realtek.com/

Tested-by: Fredrik Söderström <tirithen@gmail.com>

AI disclosure: An AI assistant (Antigravity/Gemini) helped me build the
test modules, put the test script together, and draft this reply. I ran
the test myself.

/ Fredrik
