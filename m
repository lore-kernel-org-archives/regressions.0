Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023594;
	b=FmO5sxM7mIeyPWhKNWNXQeT1t5AAxI7/l/VKBf1tw3nADIeWGeNKII4U6RKDZAH3BqDN
	 hM9WvGbSuVkUmVVfKrWMhHj/fTjLPygVN2yz4lHFKL7UZWx/VuO/CG6/74mEhkUK+Dpa0
	 P54BA3usANcRBFZ8W48R+fFHNVuqS3ydbv9qa80siaDjoy5300EuQ6csbf9I4Y5uvjrZf
	 M3dn1ahB7Dr1LMCUQ3v7GSZ1QwlRlC5aWW9v3DFTiWcB0e2MWWb1SeKyiIpqRTGoPSAM2
	 UwuTAkS74ZPxT31/oaJ9BRX3ghFGOwSLjjB7D8OP5g96kUa38lzGrs0k4thLeqfo1dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
	b=351YxUWARP8G6s9crgFISaGrNJDvKkI8ZnYSUsOjn6VH1XnuNS4caEcKuPWO28Es3+Os
	 LpqbR0qnHBZl5GU/UVCsU1/kCHgeFO6gpz955HyIMg42H/X3ZCwioakmHi22Lv5C6Aqcf
	 3F2pJ7eii56GP2DBia/mAnMY4XePlwrX3Gz23AIRFms4XKZs42Uu0rSJVM/v1yamXlztK
	 tk1gO3veJ+zwA0f0fmrXfm06P/H6RiWzH8lH5npleO+RFsPX2rtjq5znIfbg9RfEi24u7
	 tB/TJvhd1xddhE3j+d7ny7N3Ipzf7ihG/dUKsyXoGhZROVtFE9OsDJYa2PiCdeI11uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eH5tzZFF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD786606A31A
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 21:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD786606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eH5tzZFF
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9495d543b91so92160185a.0
        for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 13:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797023593; cv=none;
        d=google.com; s=arc-20260327;
        b=OVrvh4lkbqljmF9U4jdUg/24+1BfEOE1SyU2Af2zeZSvJf/C1NvTIDlOBfpQXrdOKg
         H5zGyZWWT18l8KMomamEPSjwqXCWnu2WwqM1SO/jKNk7lUKPLNHpVc1sWr1ktY8lFZTJ
         bbZcxXNX7DUeo386Ips5ZxdTN7hXFAmlTiHm7uay+mX+4zmSdIPG21ipEpdfBSr/SmvC
         5gmaPPlsshjYkVkJWqf9oveJPe2x/Ivb6SZPWnYl+3QyNm3gP5se+MJ5lMrPd3+E3FR4
         duyZswNzFPE4s+spX6FfiD6Fto/rarHCHhCPZYXWVECpFjvy1FcZvVTbonYpGfCPvBzZ
         cVcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        fh=9VQuHXocUA5H4cuB45JhvfQpRYbqm5vr/TeUyaCoVPk=;
        b=PyJF5wUi/d6W3igh5hxKSKjvPd0WegJp2AGNNXA06TVOfrtIJnpDsIiY286YGqx3hE
         MN0hwnksKt3hm46e60vxmzyM6xID/blak+1+KVVwOvo43MuZLvnEyy1mAnLljcG2v9WB
         s5l9RSiFxuol2otJl4Bq4ij+Uf7LTYJVuY9Av7pwsX/+nS9oyZmD//wF78DnVCbiogYJ
         LQ7AgkSIpRdO4Eke8yVNhFcfcwYZ7IjJqToLRYV03bWb3JCLFa3wOcJjmvZ1qnipmdL8
         mOC1Pz0GC/kLgpdDbwZEz3Q5DhMDVNhrroyFuknDBh0F4w4/qNhGJtRyhYjw64gBPMuW
         3GXw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023593; x=1797628393; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        b=eH5tzZFF20gU6rZ2VXvbeIAiWhFyqQh7H97V72mCOBciuqnUssfILbGyJNvTMLr24t
         g+Of/u6otJg/TpjAFStGF9a1XjzlrWwNCexs9EAIxR/wCPMOUZMK3l46UEHL+kWNOATJ
         8XRsA84j95dSGLnXgM0eh4hnRDDV/+2HmgBNx3DeVfMEPtzW9DqREQ+h/S13esLyfMfK
         5U4QJI6TvSEWx4fDqV/MwXuSLQf7vIMji8MJ28R4trvSUKCMVWDyJWOQlNNfNMpOu3jg
         384KPdUDj4zPJrR+Nejo96I2jcZxuVWSymewvn3rv1gkpjqdKsISPDgK4lAUoECePgRO
         BgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023593; x=1797628393;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FSmPalPjt09qwJvb1jDkalRS7gdGt16ZQjk5mf3cUB0=;
        b=L/IXAKZkuQY14lAJ24+Ddz5tWpIvWH9m+zuzJmxgK8dsWulFzMJO20b+0I5RLsGzzP
         k8UOZ6EVm7dmwru4Y8eQLkX3rPPaciEjGnoHJ2aVHFHtRrHSMkbS2HDkYQCHJcAS784l
         wQTXxP+LE22JIlH0yyNdsGSF7aJ1uiHiO9byij4Ht4i5K2LLdKE0jwlIZC4g4UwlCAqa
         4ebb5TKrMvsZbK2ShrG+MQN2zBxkiyARTN3l4r01CR81oUxqVk1Hz24PU8USX0FyGVf2
         rPEkZEoBgEnsRAmfUEq6w5FzQqvipsR8z9wTpCEQoicXAkQnkmxgKNrpvoYxJLSDXmJU
         xnIg==
X-Forwarded-Encrypted: i=1; AL+hErEgY4tszKTACGtFT5OhXLCRW9JYqvQ7NDMAJwBdKO4VtOSx53XvHwoDmpeet/6E5e+bOto+s8YQxUXxjQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8gmEoqFSnoi+9WYKoSc9w4n+D1OuTNMw70OamL1y1ThUYWiDtD
	R4uiOvYNbOjvz+sCIxc9Ub+2xKY7wH7sjryUi3YDL9x+QuJ4kys7dwX8Ppjz8037PHwo0DkEu44
	mvIq54tIxEZPW/0uKEYYtdYvZVZI5P/k=
X-Gm-Gg: AZFdTZefYZG4GHABwEZ+YzEKDAnhlO12fwjddWlagKOp7aKPJHbwXzrSR88GYZQNMdL
	sZlRcfGUp10Spm6rNf5hArCQpfuh9MB+m5ArYjVr8rgIFttGXjgB9WMfaXc8DhYYFh0vAbAsAux
	jj2Yb7Dt4OuMrW2SDOBF6JFZQKhpYcz43kAcNhVs4aH2D+7W9nYcOeNyNL20DeEHK+wqxWjeji5
	X08M3xLSHUeiQziZBf4RJTXHrSXypYNLvtAaj4HiHJ0jSCXpje5YT1NmS5v1Sd/8DMllGERhAqt
	56yNh3KrLiGbqgsa+A/QbLAOhN1QTx5WjEO9EuFJuIPh03kpuKjU5OJ1MOnmYP0z8/pmyey0GW8
	uvV3plmvRUlhda8zPX1Cax8lZ95OkJA6A1P73O9j51V6QtyZpgWGaOLBi1kk4NdbsvkQGYkDQIk
	+Df6We4btVDAzA/0NS6h6yLfM5DKhjR0rCq/a0PFZXgEXVeQ6tBw==
X-Received: by 2002:a05:620a:4712:b0:93f:2cf4:e6dd with SMTP id
 af79cd13be357-94ae6eea6dfmr624331785a.51.1797023592487; Fri, 11 Dec 2026
 13:13:12 -0800 (PST)
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 13:13:10 -0800
Received: from 95886125678 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 15:13:02 -0600
From: Will Hampson <hampsonw@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:13:10 -0800
X-Gm-Features: Aa3M54r9o77CRCuSUba98OlqavsAYooLSOB4xS1GMej7h3IzSlwjrclBLhuRURY
Message-ID: <CAN=pWWT-XZaXEHeFx0dRVyKx1DOq+OGiQrxCxL=LgHXoQ2MLOw@mail.gmail.com>
Subject: [REGRESSION] wifi: mt76: mt7925: 20 MHz rate power limits set to 0 at
 probe since "add regulatory wiphy self manager support"
To: linux-wireless@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

I used an AI coding assistant (Claude Code) for much of this work. It
drove the bisect, wrote the test-only debugfs hook and the test fix,
read the traces, and drafted this report. Consider this a proof of
human: there is a real person behind this report, and it is not casually
auto-generated AI slop. The bisect and root-cause work took about 11
hours of active work with me in the loop, over two days and many reboots
of my laptop. I ran every test on my own hardware and checked the
results. I've been living with this bug since August, and I've tried to
keep this report to verified facts so it doesn't waste anyone's time.
I'm happy to answer questions or test patches.

Since Linux 7.3, Wi-Fi on my MT7925 is very slow. Pings to the access
point average 300 ms to 1.7 s, and tx retries and failures are very
high. On 7.2.x the same setup averages 8 ms. I bisected the regression
to:

  e9f3f1cc133f ("wifi: mt76: mt7925: add regulatory wiphy self manager support")

Its parent, 9ddb7487aa7, is fast. Loading mt7925_common with
disable_clc=1 works around the problem. I found no fix in
v7.3.6..v7.4-rc6.

Setup
- Framework Laptop 13 (AMD Ryzen AI 300), MT7925 PCIe, ASIC revision 79250000
- Firmware: WM build 20261016233029; patch
mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
- chip_cap = 0x132 (REGD_EN and 11D_EN set)
- Country "US" is set from user space, so regd_user = 1
- AP on 5 GHz channel 48, 80 MHz

Symptom
In the slow state, debugfs txpower_sku (units of 0.5 dBm) shows 0 for
every 20 MHz rate:

  OFDM  : 0 0 0 0 0 0 0 0
  HT20  : 0 0 0 0 0 0 0 0
  VHT20 : 0 0 0 0 0 0 0 0 0 0 38 38
  HE242 : 0 0 0 0 0 0 0 0 0 0 0 0
  VHT80 : 28 ...   HE996 : 28 ...

In the normal state, those rows are 36 (VHT20/HE242 MCS8-9: 35).

Cause
With MT7925_REGD_SUPPORTED, the country is first applied during
wiphy_regulatory_register():

  mt7925_regd_notifier("US")
    -> mt7925_regd_update()
      -> mt7925_mcu_regd_update()
        -> set_clc, set_channel_domain, mt7925_set_tx_sar_pwr()
      -> regulatory_set_wiphy_regd(US)    (asynchronous; reg_work
applies it later)

When the power limits are built, cfg80211 has not yet applied any
regdomain to this self-managed wiphy. So every channel still has
max_reg_power = 0. I logged this just before the US apply:

  wifi-test: band 0 ch 1   max_reg_power=0 max_power=30
  wifi-test: band 1 ch 48  max_reg_power=0 max_power=30
  wifi-test: band 3 ch 149 max_reg_power=0 max_power=30

mt76_connac_get_ch_power() then returns min(2 * 0, 127) = 0.
mt7925_mcu_rate_txpower_band() sends a limit of 0 for every rate on
every channel.

The firmware seems to keep the lowest limit it has received. A later
rate-power update with real values does not raise the table. Only a new
CLC download resets it.

Before e9f3f1cc133, the notifier ran after cfg80211 had applied the US
database to the channels, so the same messages carried real limits.

Reproduction in one boot
All tests used the v7.3.6 mt76 driver built out of tree. I used a
test-only debugfs hook that calls the driver functions directly. All
steps ran in one boot, with the driver loaded once:

  step                                     20 MHz rows   ping avg (50 pings)
  after probe (stock order)                0             1772 ms
  mt7925_mcu_set_clc(US,0) + rate power    36            9.5 ms
  all channels max_reg_power=0 + rate power  0           271 ms
  all channels max_reg_power=22 + rate power 0           322 ms  (stays 0)
  mt7925_mcu_set_clc(US,0) + rate power    36            9.2 ms

Tested fix
In the notifier path (wiphy_regulatory_register holds RTNL), I applied
the regdomain to the wiphy synchronously before the firmware update, in
mt7925_regd_update():

  wiphy_lock(wiphy);
  ret = regulatory_set_wiphy_regd_sync(wiphy, regd);
  wiphy_unlock(wiphy);
  mt7925_mcu_regd_update(dev, alpha2, ENVIRON_ANY);

With that change, max_reg_power is 22 on every channel when the limits
are built. The 20 MHz rows are 36 from the start. 300 pings averaged 8.2
ms with 0% loss and 0 tx failures. No warnings in dmesg.

This was a test change, not a finished patch. It only covers the
notifier path. The other callers of mt7925_regd_update()
(mt7925_regd_init during probe, and mt7925_regd_change from scan work)
do not hold RTNL. A proper fix may belong elsewhere. For example,
mt7925_mcu_rate_txpower_band() could skip the max_reg_power clamp while
the regdomain is not yet applied.

Separately, mt7925_regd_update() hardcodes max_eirp = 22 dBm and 6 dBi
antenna gain for every rule. The firmware rule data may carry the real
values.

I can test patches on this hardware.

Thanks,
Will Hampson

#regzbot introduced: e9f3f1cc133f
