Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461104;
	b=V6DJfG0vtb4IXdSmQbCd8zrNKpa0hAOVN/MZlF1YwjJnmgnAT7ieoT98bfrTGiBfEljY
	 mYO+Rpf4qN5E/znAPjneshXSQKZZhLV+LOzeSnL9+wkBhzjKhLvmyiajVoqamMnnHC/F2
	 AFTzATTSnnDo/VRPImhAJEIQ+780oeO86wwnLGvmZ7SJRiyoMLaDCToAgCahX/WY2gDGz
	 0t8njAkbNxhLOTI5lNEHcq42LDJrLrrMN2M5wzUlaail9flwlowR/1MnLjGWOLXSQqLTx
	 1mRKroBdGfayQxHLzzXnUbiMD4LUh6VrE+7PkgSwJNAMmxkWmuSPPj5atDsy/AwJcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
	b=1RpsAa4mSGNz9/YJjJ4OnPW0HiVN6Iqh7P9ojipuL20vYRMJrpKmKCaLE05WQZTXvbSu
	 +tRskSS1xvmq1dAkS8YEbo20hqNH5AKIf9+OKBQeD7TJKrjIi/0ipOEgFDtgbFh4g8ag4
	 UmgwUl26sBwA1TLa9nfr6vpvLBd4rbSwdAz4pZKNfVPmHx9WYlVoyBAGbEFCBvV/xcHZ3
	 hS31wlyjhonzVmT2hDwKMRtEWfAifU43Xj7LXzaSO+jGyYwwZ/ppeY0A7tWS8iwbNwpOc
	 YbdGjZkbHwn9GDTHOwigF2iUSqYzY5kapy0CgwbJD/kVYn5BnBSpy7Ne8djpbMqlArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=av68fNyr;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74638606A31D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 22:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74638606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=av68fNyr
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso25544366b.2
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 14:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461103; x=1798065903; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
        b=av68fNyraNPRf+CEe5vL7JNLOyJUub2p6CxAaEts7+hfnh9zvr2t+bu6FYg4GAVVNG
         UAuZzOyxfYJJ5O/Lr3O4qzO0oyRMuPsfm56xeJLsmtlEe3X+ki/OOHBgxxUyygGg10Jn
         eJQUp27VhbKlCdQFaagQOn9havqmlxa2iO/8/kIBrlGv3vsG9yNm5kKB3CnxrjueqIdA
         q/YzfAfPgX4rrxDsT8LOrV69Pj4V9Krix+3BqDEDmBlhQr1OtL8o6hWNDyhp8oGqZs3X
         kukD5RSl4wPW/mpT2TIQGE2ikJL93qgbpqB5r6mckGbFtSJSJmf0TfgrbJuYh5A7TcsS
         +XSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461103; x=1798065903;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nS6mxcfGIZyfQaI73Gxuq/fhuwbrNlm6ouiq5sEIlV4=;
        b=avH0+l91MPhowM3sD94UUfKHl+EK4usK/N319q/VkFpVryQ+OZcmHHkS5wHOeiBlUj
         MoZqQdtXgEtWY63OxoeIgIAXMliR+di5oJ91ZDS2QUOsOSu667oJa3DEroJYgDIR2w3W
         FOmnBcu15wtt8D05eQ9wQi0qUlD+vcfyOYXrYKDKwkExDyxuX4WOglGp/X79gqq9FBOv
         +hZAKMKprUudyq+rNctNqpgwhId5MU9Nk2ZsOsUotPoweIO2BW683cwI5MYtXOg9Ou1C
         4IQJFcyMcf9RcHmmpK+Tj3QbloPLUc7RP0Ipzdtd/j02jkkIuwKzANOJb5ytprT9ekNK
         j7PA==
X-Forwarded-Encrypted: i=1; AL+hErEAPSx6vB9A6eNHr+WPGQqWmVgMEhrH/MV4+dyxBT4e/kYWDX7cjt8ZQBGtf87f/30yTuLU30sTyhpvMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5XnvidjNqG5A2sBvd++nZDU/PMgzYJ5ahaz0x9+h9sDHjfM4P
	6KmB64Ky8HXbtefxf6cllTIRyuPF8V92onfA1GhImTmKDSFZr8OHi4AZ
X-Gm-Gg: AZFdTZcAlz1BaZdQahEB98L4Aq7XPWO8/0SpD6BXbMrlY1S+ehhlEiGuyD71q2I9ZJK
	4PV2cUU0Fm1UV7KYI3/1lIkNK3gEtvdoEcYye7f6Crxc7QZeabYmon7L3xgleAjCkNtqaJEnGl7
	KGDH9W32X50s7vxpr9kTzJUJnSAJ3MxdS8w90BdJpkPkUVVDtedI+8avRDC1n0ABpJ7sn10nupO
	12OorrbHTJqJD2PtltTrKtAXTNU4dkLWVgFSD3erxYlQ1DiCrpX3vgPuLfPMqSAt/tC7dttBiDn
	mpGf7C4xMljy36Qtj+EzIAs4kOFhZwHWIK2hZyFi+IJDqQ/p1KWUfksh0phTZgvDbS4dah7az9P
	FKh1U57Y4la493Ck2hdreHgmlojWPhs8ZbTAnVa3Hw+xUlq/X/cvHxjyLD5C89rM16M6+qdsNBU
	app0ClNC/ZW9I8mF0zkTSaMp1IHRcvBR3p6Oyh3U7TFzRhSdFKvvFYgHCLVGZ/+/wowrKX7FTaO
	6qzTpsxDis2oMm0jWa+4HJ/onmf0tXSCFY3RFWq44rpEsv62mrE49ZHhjqI3nxdM+Pc1CxH5EgQ
	i5Oxf6PIBzyD3TzkvoADFsjORKH8e4yI5474SlmVoQrB+ptvZZoBbHdmT9mEjYuWCvbS1ABJeMg
	YN5KUeqhD8tPFKa5OdoSJ91en1UFe4eoSS8cqbHZKjvcyy/S60E2e8/orrsLziBwVJffqZCUUq9
	Aie6mOl2cr56Ywe7QspKtnLvX5j3lDHFKNXnusVQ/c566+RA==
X-Received: by 2002:a17:907:1788:b0:c3f:d8f2:f08e with SMTP id a640c23a62f3a-c569fc6373fmr10029866b.44.1797461102604;
        Wed, 16 Dec 2026 14:45:02 -0800 (PST)
Received: from ?IPV6:2001:9b1:4012:dd00:7078:c9a5:6da6:c135? ([2001:9b1:4012:dd00:7078:c9a5:6da6:c135])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm122636866b.62.2026.12.16.14.45.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:45:02 -0800 (PST)
Message-ID: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
Date: Wed, 16 Dec 2026 23:44:53 +0100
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
Subject: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Benjamin Berg <benjamin.berg@intel.com>,
 Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org,
 regressions@lists.linux.dev
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following commit 6d531b9af16e ("wifi: mac80211: rework RX packet
handling"), mac80211 validates rx_status->freq against the active
link's primary channel frequency and drops frames that report another
frequency.

On RTL8852AE (firmware 0.13.36.2), polling R_MAC_PIN_SEL (B_CH_IDX_SEG0)
during hw_scan on an 80 MHz 5 GHz link (primary channel 52, center
channel 58) shows that firmware writes the center channel (58) instead
of the primary channel (52) into B_CH_IDX_SEG0 during scan home-channel
returns. As a result, rtw8852a_fill_freq_with_ppdu() reports 5290 MHz
instead of 5260 MHz and mac80211 drops RX data frames (44-60% ping loss
across every ~4.3s scan).

Extend the chan_idx_code center-to-primary channel remap introduced for
RTL8922A/RTL8922D by "wifi: rtw89: correct reported RX freq to prevent
dropping by mac80211" to rtw8852a. Since RTL8852A stores raw channel
numbers directly in B_CH_IDX_SEG0 without rtw89_encode_chan_idx(),
compare and remap the raw channel numbers. For the MCC case, return
early to leave status->freq unset as on RTL8922A/RTL8922D.

Fixes: 6d531b9af16e ("wifi: mac80211: rework RX packet handling")
Signed-off-by: Fredrik Söderström <tirithen@gmail.com>
---
Based on pkshih/rtw (rtw branch), on top of Ping-Ke Shih's Wi-Fi 7 fix
(commit 2e57a53c00d8):
  "wifi: rtw89: correct reported RX freq to prevent dropping by mac80211"
  https://patch.msgid.link/20261207071006.45778-1-pkshih@realtek.com

Tested on my laptop (Lenovo Yoga Slim 7 Carbon 14ACN6 82L0), RTL8852AE
[10ec:8852] subsys [17aa:4852] (CV: 1, RFE: 1), firmware 0.13.36.2
(52acc807), 5 GHz ch 52 (80 MHz, center ch 58, country DE, WPA3-SAE).
Testing v7.4-rc7 (regression from v7.3.8, taint=0), gateway ping during
hw_scan went from 270/540 (50% loss across 12 scans) unpatched to
360/360 (0% loss across 7 scans) with this patch.

Untested: MCC mode was not tested on hardware (only SCC 80 MHz 5 GHz),
and other AX chips with chip-specific fill_freq_with_ppdu handlers
(rtw8852b_common.c, rtw8852c.c, rtw8851b.c) were left untouched as I
only have RTL8852AE hardware.

Disclosure: An AI coding assistant (Antigravity/Gemini) helped analyze
debug logs and draft this patch and commit message; I reviewed the diff
and built/tested it on my own hardware.

 drivers/net/wireless/realtek/rtw89/rtw8852a.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/rtw8852a.c b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
index 5207df4f9c..aa43db6e0e 100644
--- a/drivers/net/wireless/realtek/rtw89/rtw8852a.c
+++ b/drivers/net/wireless/realtek/rtw89/rtw8852a.c
@@ -2,6 +2,7 @@
 /* Copyright(c) 2019-2020  Realtek Corporation
  */
 
+#include "chan.h"
 #include "coex.h"
 #include "fw.h"
 #include "mac.h"
@@ -1354,6 +1355,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
 				    const struct rtw89_chan *chan,
 				    enum rtw89_phy_idx phy_idx)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	bool cck_en = chan->channel <= 14;
 	u8 pri_ch_idx = chan->pri_ch_idx;
 
@@ -1371,6 +1374,8 @@ static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
 		rtw8852a_bbrst_for_rfk(rtwdev, phy_idx);
 	}
 	rtw8852a_spur_elimination(rtwdev, chan->channel);
+	code->center_ch = chan->channel;
+	code->primary_ch = chan->primary_channel;
 	rtw89_phy_write32_mask(rtwdev, R_MAC_PIN_SEL, B_CH_IDX_SEG0,
 			       chan->primary_channel);
 	rtw8852a_bb_reset_all(rtwdev, phy_idx);
@@ -2177,12 +2182,19 @@ static void rtw8852a_fill_freq_with_ppdu(struct rtw89_dev *rtwdev,
 					 struct rtw89_rx_phy_ppdu *phy_ppdu,
 					 struct ieee80211_rx_status *status)
 {
+	struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_ppdu->phy_idx);
+	struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
 	u16 chan = phy_ppdu->chan_idx;
 	u8 band;
 
 	if (chan == 0)
 		return;
 
+	if (chan == code->center_ch)
+		chan = code->primary_ch;
+	else if (rtw89_get_entity_mode(rtwdev) == RTW89_ENTITY_MODE_MCC)
+		return;
+
 	band = chan <= 14 ? NL80211_BAND_2GHZ : NL80211_BAND_5GHZ;
 	status->freq = ieee80211_channel_to_frequency(chan, band);
 	status->band = band;
-- 
2.56.1

