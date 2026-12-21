Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821847;
	b=v4bD03pPO3apIGMG+KwC/AwAsOtFcIryP0SV5Dre2KtWTCwc8QoAWgKWVJsf9KbZNiC0
	 q1LWM57s/DMK0CvhvDGeqlzBbsGhdm0ub4/IWn5G90Rp/Fo73mf/ipvsH7O2HhOnYnGO+
	 dnMXeWU/37svkTAKFPuJclSthiHufXZAMgMkjANKZ16y84MOar0oQRBAHWWPWeb1HTy0B
	 YJEmzHnUM1HOOUGa7AMP+mSE50tGIuFaQv7H7Uyx8QalWZAHunp8cC6WXZIiAZD/HetKK
	 Vv97ozFdu7KC3hpj1NIt3itcmF8UFQofogiDrVjkbAzixWZaOfnvp6NiIBlB4AW/I3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
	b=e/4OkQjhpvA2yaaRQT1+epCFk8Zk9m+ah7AJb0Zn/3zpX0bwht6VhTHomdbCfzAl6Aa2
	 EUrDfG3XDvZPN9Ae63J2rp0KHryspZh9OZCFbeuC3ItqkG2gINL3WfEKH5yl5yy/j42YU
	 2I8vFRitBp2KgRsyCy+BTfI7nxoNavnNmqwgNSYXQEKrkKzX4H5O+PpoVNssnZf2P9Lni
	 ITDfDdTH7DAMJ/WayA++PO/YVlY4U4a4IV2K8X2MkZJdDYF//i9JHsPD6ICuXkYGmIa4P
	 wDS8wHFD520iIZeY+FuFtwi4HjGKSR+3IBamTagieYsnkAy5xUOodZCwrQt7JNaFglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQXgmJU+;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D977606A332
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 02:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D977606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQXgmJU+
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso3665371e87.2
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 18:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821845; x=1798426645; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
        b=SQXgmJU+vsPtev6HMQ5xgZypLXfskO3+HNHIZMXYK9RqezNFzSMr3ag8VVwTCdpKcS
         ky4FvEoQh1PQ8wPgcWwOuEihe7Z9TH4JWCCBsNE07DZ3p0xFGemsvJ6nR8ur7ss9bcrk
         18Es6D6CUzYbMEnvgtLvtQ5KS0DcNVLpt9812enpHnfUCvg/XtqbEKcpjIdLRPT8MLRI
         +f4ytaPE0vGAskNMHJw/W0qu4+XWHOPG5xbi2tVzn99hUT+3Mzc5UuOW3b8PL1sDYj8l
         foDPPmldSrwqA8DFSEONxM3Z9ObqabBiLCsjqvpvWP7bHt4az1gtuWTZO+O1nC0ntIHO
         F8pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821845; x=1798426645;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jv11/V6/f0nWJ0rfdVoGiZ31VLy9Aty0iZcYz8rxWng=;
        b=QNNmuKL6Imm91dvPeZYdEpbKGJ6RYhH/qolmRLiBUPHbGiULXOvEtbbAG7swpaL87D
         /AbuI6NG3eTQnE3Tj9+WY9QhZB5ehbj+89bKs6mOIwxC+glgY6z+8IV67jH0qk+JsAmO
         3jY8bF3nsOHJkb/3OPqBCNyhYVvl/VCjK3Qm07SxlaP2SiEh8U1PuWlc0Cguehu+N7S8
         HdD89YaZiTqRHoCvw9JVnvZEhggLM6b6n0upmV1Aji5a/o+X9H4AoocbkgNdww0BLT6Z
         Si6PDupNYkBkDfkfhbGbPpwYdpKLpwXCVh7FX8bGX+S/TZB3k5hfsSbkCbpRLB/JjvhX
         IAyQ==
X-Forwarded-Encrypted: i=1; AL+hErE5ugWYx+knBTwCq7cMD3ZI+YhgWpNX5gHpuY0gxMsDYrNPzTEDq9aN5HTpnUSrou296jd77DeEdc7/GQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvt15tEQbe7h4DqY4M2xzguSWrazCrz37R1qkFHnYfaRtJEy2k
	KpuH/ZoeNb4qD+ub5fIGWksTIHTsBwBZEv3qxAeUPoDIhosVLGWNURUk
X-Gm-Gg: AZFdTZcqhxYd24eX3BPIYWwyvT+PvTUYz0F3U0VyV0UmpnxtPz/cpHC/8do+DufaxPZ
	KhX3vA35TsX1jwajgBZyE4kip/30GHfOSQcYjKH+HNR44d7ZN2jQdiMPzJ8OZ4EmTyUutd4fTZ1
	BDyNxNijcoQXHiB90pfx9xqjcIALSdxLkwogINyXoC5Fj5/daxAkRGlbXnPUEcDR8RotjvI+xpO
	msXrOQFJxIScTpCB4xemnMuoVPWJcUmZDWEBj2lJcvZm4qqDdbrJS8jWyJNHr2UYir7DensXGpO
	PLFjyKP06OaHcKkT6I7I1Cp2N6SlV1ZE5Kmn4zodqWapPT1BnaBU3oFc8Ui2FeZfeGzcFzAPp5D
	+kpEulFdTz45IEEsQQj0zIHPCZfq3JnA460Lg8fRDvAPxzwmPhydOEORVCjrtM/T/D/qI15J8/C
	yp9HBSQtLJCusLT/m0PayKrbNi7zpkcaU+Vczat7+DzWepRZcf4Exvqpe+GdxkqgDWLJ7if5ESg
	taxyx69pbPw7ZrbnQUh8hfj6snO4LDMamX6secBzECMImTuFOFoQYwadl3t72Abt1qSJLtQV79G
	lbP8EOryZmne7njht2M9gVuVDuZib8Qn2QHjRXhP9lZrfISGnmd1zm839M7Dt6QnAGg3ZjXrUqv
	PlJZSg21io3iO12gOgmQzA4NkC5JSlRUOaI6lJr2USZKaXFrjKL/D6C9w7OPxYrHo9CBpJFjP5M
	ilwoCA5CgvaChtfz6d1qAE5jo=
X-Received: by 2002:a05:6512:a353:b0:5c5:5249:1807 with SMTP id 2adb3069b0e04-5c580a3291emr645619e87.38.1797821844292;
        Sun, 20 Dec 2026 18:57:24 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6695sm1172949e87.9.2026.12.20.18.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:57:23 -0800 (PST)
Message-ID: <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
Date: Mon, 21 Dec 2026 03:56:23 +0100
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
Content-Language: en-US
From: =?UTF-8?Q?Fredrik_S=C3=B6derstr=C3=B6m?= <tirithen@gmail.com>
In-Reply-To: <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 02:01:58 +0000, Ping-Ke Shih wrote:
> Please delete SET_IEEE80211_PERM_ADDR and try again, like below.
>
> -       SET_IEEE80211_PERM_ADDR(hw, efuse->addr);
>         rtw89_core_setup_mac_adddresses(rtwdev, efuse->addr);

Thanks, I tested that exact change on vanilla v7.4-rc7 (RTL8852AE,
taint=0, on battery with Wi-Fi power save on). Three findings:

1. It loads cleanly without the wiphy_register() WARN_ON and registers
   3 addresses (e2:xx:xx:xx:xx:ff, e0:xx:xx:xx:xx:ff, and
   e6:xx:xx:xx:xx:ff).
2. Because addresses[0] has the 0x2 bit set, the permanent MAC reported
   for wlp2s0 (ethtool -P / phy macaddress) changes from the factory
   eFuse MAC (e0:xx:xx:xx:xx:ff) to e2:xx:xx:xx:xx:ff. Keeping
   addresses[0] as efuse->addr and shifting i << 2 preserves the
   factory MAC (and avoids an all-zero perm_addr if allocation fails).
3. Under default NetworkManager, wlp2s0 and P2P-device still collide
   (now both on e2:xx:xx:xx:xx:ff) on fresh load, wpa_supplicant
   restart, and rfkill airplane mode, with hw_rate=0x0 and software
   decrypt fallback.

Answering your two earlier questions in the same thread as well:

On Sun, 20 Dec 2026 02:31:02 +0000, Ping-Ke Shih wrote:
> If P2P-device isn't created during this window, but after wlp2s0 gets
> connected, would it work?

Yes. Deleting P2P-device and creating/starting a new one via iw after
wlp2s0 is connected gives P2P-device the second MAC, and hardware
decryption and RX rates work normally (verified both with your
no-SET_IEEE80211_PERM_ADDR patch and with the core.c part below on
stock mac80211).

> It means that wlp2s0 + P2P will be fine if they use different MAC addresses,
> right?

Yes. Whenever wlp2s0 and P2P-device have different MAC addresses,
hardware decryption and RX rates stay normal, even after bouncing
wlp2s0 down/up puts P2P-device in slot 0 ahead of wlp2s0.

I am currently running the diff below on top of v7.4-rc7 (together with
your core.h patch from the other thread, taint=0, battery with Wi-Fi
power save on). With both applied, fresh load, wpa_supplicant restart,
airplane mode, link bounce, scans, and suspend/resume all work cleanly
(0/100 gateway pings during scans unpatched vs 98-100/100 with both
applied). I do not know mac80211 well enough to judge the iface.c
change, so I am only sharing what worked locally (I did not test Wi-Fi
Direct traffic or MLO).

Happy to test your next patch on this laptop.

AI disclosure: An AI assistant (Antigravity/Gemini) helped analyze logs,
write the local test diff below, and draft this reply. I ran all builds
and hardware tests myself.

/ Fredrik
---
diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 5220f74d15..6e0167edc2 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -7460,6 +7460,30 @@ void rtw89_chip_cfg_txpwr_ul_tb_offset(struct rtw89_dev *rtwdev,
 		chip->ops->set_txpwr_ul_tb_offset(rtwdev, 0, rtwvif_link->mac_idx);
 }
 
+static void rtw89_core_setup_mac_adddresses(struct rtw89_dev *rtwdev, u8 *addr)
+{
+	u16 n_addresses = RTW89_MAX_INTERFACE_NUM;
+	struct ieee80211_hw *hw = rtwdev->hw;
+	struct mac_address *addresses;
+	int i;
+
+	addresses = devm_kmalloc_objs(rtwdev->dev, *addresses, n_addresses);
+	if (!addresses)
+		return;
+
+	for (i = 0; i < n_addresses; i++) {
+		ether_addr_copy(addresses[i].addr, addr);
+		if (!i)
+			continue;
+
+		addresses[i].addr[0] |= 0x2; /* Local Administered Address bit */
+		addresses[i].addr[0] ^= i << 2;
+	}
+
+	hw->wiphy->n_addresses = n_addresses;
+	hw->wiphy->addresses = addresses;
+}
+
 static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 {
 	const struct rtw89_chip_info *chip = rtwdev->chip;
@@ -7479,6 +7503,7 @@ static int rtw89_core_register_hw(struct rtw89_dev *rtwdev)
 	hw->chanctx_data_size = sizeof(struct rtw89_chanctx_cfg);
 
 	SET_IEEE80211_PERM_ADDR(hw, efuse->addr);
+	rtw89_core_setup_mac_adddresses(rtwdev, efuse->addr);
 
 	hw->extra_tx_headroom = tx_headroom;
 	hw->queues = IEEE80211_NUM_ACS;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index 588f26611a..87ba928720 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -2221,7 +2221,10 @@ static void ieee80211_assign_perm_addr(struct ieee80211_local *local,
 
 			list_for_each_entry(sdata, &local->interfaces, list) {
 				if (ether_addr_equal(local->hw.wiphy->addresses[i].addr,
-						     sdata->vif.addr)) {
+						     sdata->vif.addr) ||
+				    (sdata->dev &&
+				     ether_addr_equal(local->hw.wiphy->addresses[i].addr,
+						      sdata->dev->perm_addr))) {
 					used = true;
 					break;
 				}
@@ -2281,7 +2284,10 @@ static void ieee80211_assign_perm_addr(struct ieee80211_local *local,
 			val += inc;
 
 			list_for_each_entry(sdata, &local->interfaces, list) {
-				if (ether_addr_equal(tmp_addr, sdata->vif.addr)) {
+				if (ether_addr_equal(tmp_addr, sdata->vif.addr) ||
+				    (sdata->dev &&
+				     ether_addr_equal(tmp_addr,
+						      sdata->dev->perm_addr))) {
 					used = true;
 					break;
 				}
