Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545844;
	b=CU8ffGjKy1ifAD74eIT3I6Z06BFGVRpTaX1//M1V2tZKBwKnSncWCZHouogbeND7KHGs
	 DTM+Gax1ryW9EoPVtbGEGHtQ5AXmUDLiK1vnxDnl/eieMcqs0xt2vtMGnvSm8kZa4IhZc
	 TGq46wl1h3NqbbBRSfnq9GoIkaxn3rvNjmIAZ41o5FnG5VrGmZxVJyZ6VQGiEvlgmMm93
	 eD3sZbkVUCKus2giQFCOKZIawel2HXwG4EgiePtYQLiEzmTlbQUQuMQZ7BX1jOgNEwa28
	 PHc/zCtG3iZaQaSERyY7YH2W4YREwCaassF1vs/hO2Q+wzninRIyBNKpjRbZxYym9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
	b=f8+pwOzLf8sFHGKki4kOczZLn9wCJZNO9yhTBwHii+7Dvj4u6bP56w9aZYlB7ogFk31P
	 zumBFsy0PdFtOS0hSBle3GzOswKLClB2wTUBeIlnhuYfP6UvNE7TJe4kqej4Rluftd00H
	 neBgb/Jsn7A195mvjBTkhOAcepN3fnhWdVEzkFLq88+I5Gut1VAyN4fnHFBTq3Kdp9CB1
	 hUpuqIp4Gf+UaY7XG7nKsOkyenLIxg1Z+gcw9mGdHgKI4dVQdxydnKkp/xfVex2lyazut
	 iwZJId7wHN2bStePATjTn3heO3fUtVtpVpw1eXQVr1CJpsf4tVOdDJMTqoRVq57HViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syOQMXqM;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E11606A31D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 22:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syOQMXqM
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so897893e87.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 14:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545842; x=1798150642; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
        b=syOQMXqME6X+rfGk9LqV6ImAXKnzbGJKucvmJTObCDnxaHy0PQCitRhAzRtMtlzv7q
         gWsAEUyM4w0jOssArfSYf6PeqYSSscNt9dxY4UvkJpC7e7rWTNHcuDRFPgx6BgM2MM3W
         4ToVXWl9zQMXgEoma+VoXA75xN9Caq1BVY2aev6UD+UgCAe18ZYXBZr0che6YuAxw9vz
         zmOHOeFzTRhq1r3NTpMBxseqECKRGR+xBA4V3DUi6zx9dA74L5xCAWFC3Y0Xb1cl37WO
         4TnKQuQUM4hZE3sNDEua2Iik4fCaDopIczVoWD9lmPp4Mr+1HoCNN3FW3DogXXXIMN5O
         PyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545842; x=1798150642;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLhrqaui50KkWdFtoshwLXd3TF25m8nTjBQZoTnVaP8=;
        b=R+F+Emt/fN+/x9Tl3JsRxK8uxOG+o7Nm9MEiwRPsGtXmHqCunc3s6busbCpDt4gWi2
         ytdcs8lnpWqBHbSwIGfr69ML+QLomhAkrN41XCPV/dAoTW2u4jdrZ8ZhR4SbhfqnZ7Hu
         stHjlJY6EzIzojZNPjEJCNlDVevZi/ctIupCVy6VdEZHRFaWZEaUigUNDrM3Sy+wdD1S
         gtAbU+dN6oQYAcoIMX/k+jXFzEtd8akXuUIqOqvjmilRTKYdr0hPq9xbyci/+24smO5f
         tr9obqmxY03YKrzsL8NaIKzoSx01Dpg/SoiPiVAaew92T/sTgmzmk/uwU9ZO68/j85p9
         WPfg==
X-Forwarded-Encrypted: i=1; AL+hErEKyq+cGN6AVUw/3cACMuPSAwzYJrsmxVEeDWFps/EvpSLh1xOx2zlAoCWRlSJXLVFrXKvn2ZiSleiGAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFAvyoMse4Pp71y/bcZV1eyPOYVJL+uk49aKwLexc0p8SbRtRWE
	prw1ca3m3yHREqO93zt5TWy3K7N/dw6yqhYLiKkfKbdKXGi0QOUkVpBY
X-Gm-Gg: AZFdTZdxGuHgzy+k4nmfInwRW1CdYVCoBTgMmehBjXPe6j2rFg6MTXn7EppFrmORx1t
	KoGnDpPeQGv34mHG3sx+rXhHmcXLJjriin+w7YDDxSfk8HMq8CyxxTWFo1Wnx5psvvAIHouDcs+
	Sakqi2dNzN8lsWVCnq5H6lerbiC5E090KbSE8LzykVZLtpPWb1Ibfd7Txz085yz7KgLe9Jda6Il
	0QEmVwCF1IAMOWjzJxLVky+CGnNCep6UBz0M4ff2W+0q/w8JH4LS6LXCUdR5ZDVl29m3jNXwBh5
	NHYgmTuKUhlJFuViLlmbgT0PFW8z/wjmD3x/q/JAXeZQJBeqLhZcDdnlFg+y4p5Y5yVFWtbQR6j
	Tnqh4BY2VvQZDFRd42pCHTtBZBffgw0pH983nLNAEEeWZ19z2CmgeFinmfLjp2pULmwTpDY26A4
	TpkXd/EyqI+8nLONCiRTLVzOyz6WDmeHWR7AxaATifwq6RKjfUakx7RGxljE+hv+7PzqaOUJBez
	fKNUk1/OHwncGObZg77OvGGnZWuCtvQFNE1Q1ZHr/U3lWIlL2lJWkmoKZYMtHzrrWoeIotRcrqt
	+W91Uai025mZ8W5sASqWmrmXh67HpCM+gBFlAn9baCtHJakUBb6FFNhyl8NwMnaQdpA1hvZkvFK
	guOf1m3NbFroL6gVlK3rrStmX8RuBbxaZPVpnMgXG/Di0a1x6DkATUdeM9RN5CIO3caIizM0NK2
	gOIr84vE3IbjPw/l/kD51CdBg=
X-Received: by 2002:a05:6512:a88:b0:5c5:9b4:b485 with SMTP id 2adb3069b0e04-5c55ac75919mr881536e87.1.1797545842248;
        Thu, 17 Dec 2026 14:17:22 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56af7c7b2sm107695e87.12.2026.12.17.14.17.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:17:21 -0800 (PST)
Message-ID: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
Date: Thu, 17 Dec 2026 23:17:20 +0100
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
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
Subject: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Po-Hao Huang <phhuang@realtek.com>, Zong-Zhe Yang
 <kevin_yang@realtek.com>, linux-wireless@vger.kernel.org,
 regressions@lists.linux.dev
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Ping-Ke, Po-Hao, and Zong-Zhe,

Wi-Fi on my Lenovo Yoga Slim 7 Carbon 14ACN6 (82L0, Realtek RTL8852AE)
works fine on Arch Linux v7.3.8 (7.3.8-arch1-1), but regressed on
untouched vanilla v7.4-rc7 (not tainted) using the same firmware and
userspace. Besides a separate 5 GHz scan frequency bug [1], I tracked
this second regression via git log and confirmed by reverting commit
69628cef92cf ("wifi: rtw89: add p2p device declaration").

In short, wpa_supplicant now creates a P2P-device interface sharing the
same MAC address as wlp2s0. Under NetworkManager, P2P-device takes
ADDR_CAM slot 0 ahead of wlp2s0 in slot 1 on connect, and this ordering
persists across wpa_supplicant restarts or wlp2s0 down/up. Incoming
unicast frames match the P2P-device entry first: since it has no
encryption keys, hardware decryption is bypassed (falling back to
software decryption on the CPU), and RX rate reporting for wlp2s0 stays
at 0.

Environment:
- Card: RTL8852AE [10ec:8852] (CV: 1, RFE: 1), fw 0.13.36.2
  (linux-firmware-realtek 20261124-1, identical on v7.3.8 and v7.4-rc7)
- Userspace: Arch Linux x86_64, wpa_supplicant 2.12,
  NetworkManager 1.58.1
- Network: 5 GHz WPA3 (80 MHz, ch 52)

Observed on vanilla v7.4-rc7 (reproduces automatically on connect under
NetworkManager):
- iw dev (excerpted, MAC masked identically on both interfaces):
    Unnamed/non-netdev interface
            wdev 0x900000002
            addr xx:xx:xx:xx:xx:ff
            type P2P-device
    Interface wlp2s0
            wdev 0x900000001
            addr xx:xx:xx:xx:xx:ff
            type managed
- /sys/kernel/debug/ieee80211/phy*/rtw89/stations (excerpted, verbatim
  fields, MAC masked):
    VIF xx:xx:xx:xx:xx:ff
        [0] xx:xx:xx:xx:xx:ff
            bssid_cam_idx=1
            addr_cam_idx=1
            sec_cam_bitmap=25 00 00 00 00 00 00 00
    VIF xx:xx:xx:xx:xx:ff
        [1] xx:xx:xx:xx:xx:ff
            bssid_cam_idx=0
            addr_cam_idx=0
            sec_cam_bitmap=00 00 00 00 00 00 00 00
- ftrace during a 25-ping test: 31/40 calls to
  ieee80211_crypto_ccmp_decrypt invoked software aead_decrypt.
- rtw89/phy_info: RX rate [0, 0]: Legacy 0 BW:20 (hw_rate=0x0)
- rtw89/btc_info: [port_0] rx[rate:0/busy_level:0/drop:0]

Deleting P2P-device live on vanilla v7.4-rc7 ("iw wdev 0x900000002
del", without reconnecting) immediately fixes all three metrics
(software decryption fallback, phy_info, and btc_info), even with wlp2s0
staying in addr_cam_idx=1:
- ftrace during a 25-ping test: 0/27 calls to
  ieee80211_crypto_ccmp_decrypt invoked software aead_decrypt.
- rtw89/phy_info: RX rate [0, 0]: HE 1SS MCS-11 GI:0.8 BW:80
  (hw_rate=0x18b)
- rtw89/btc_info: [port_0] rx[rate:395/busy_level:0/drop:0]

Reverting 69628cef92cf also resolves the issue. As a diagnostic test
(not proposed as a fix), keeping P2P-device enabled on the same MAC and
allocating NL80211_IFTYPE_P2P_DEVICE from the end of ADDR_CAM so wlp2s0
precedes P2P-device (slot 0 vs slot 127 on RTL8852AE) also restored
hardware decryption and RX rates across wpa_supplicant restarts,
disconnect/idle, and a ~2-hour suspend.

Note on [1]: Bug [1] only drops frames during scans, so the untouched
vanilla v7.4-rc7 reproducer and "iw wdev del" A/B test above were run
with zero patches. The revert and slot-127 tests were run alongside a
fix for [1] so multi-hour and scan testing could run cleanly.

I only have RTL8852AE hardware and did not test Wi-Fi Direct peer
traffic or Wi-Fi 7 MLO. Happy to test any patch or suggestion on this
laptop.

/ Fredrik

[1] https://lore.kernel.org/linux-wireless/06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com/

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs
and draft this report. I ran all builds and hardware tests myself.

#regzbot introduced: 69628cef92cf
