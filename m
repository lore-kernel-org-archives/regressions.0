Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904219;
	b=geaFr95yq8YpFA92rcevd2fyJ1m6yGm7YejRYX7vf5NgE5PLGfQAzBxB8rSR6U7PZHiv
	 Vb1h6rqsFZbwcblY1yP5N71/tiA3+jwpD9f+/qhxzIkE7czULMr6MrW8VBVuOy84Kqb8q
	 JZtUjH+AwnyDaDO7bZ9xqMnFA8Yn6+UhbQZ0OxEZl2qMtqVRvyy/E/QWDwyNqZ0FAP6t+
	 W1YzQ6BabdET8KDrMN1Gq/ve/diA0fVPpByXVddaFNv/1duJwsxjuXVbpr08Tk79qLMRx
	 1hNsnX0G07P6zmTqNM6q2HtF51/V7NSYmAxdVh/7x9kKc41Bua3OKRKZTLpa0alyfPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904219;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=D15wObnbU1k7oyhg80SCz0L5/O2q4njYEX+r+B9fCm8=;
	b=RsgqMyA+8aPhPyBHIE9esGhxktqxy5P1C7Z6O4aku3SqjciSTnkGbNVLW7A+0DpONtqC
	 HIKa0B3cKKCQEGeUifPkQXyZOZ0p0B5yubDvx1j911y2lGnOv+7qiOoQgaV/5udg8r+WS
	 dQNr1Z25CoBOKIyCQmwiqPhKA3yJ6H1vxBCjxEav71DA+MHl0MqnqWKC6cYftH39VPE/y
	 N1AOEsG18L9e2uaQKkUUNNrVxRLaugtM/HSYaLLDEeqTMds3wbMKNFHc/wXX6HgzieQRl
	 Yn07H6hiXhAAZHjRv+iSWYGfNIPXqMSxRVTGCPTl76Bh9x2g81JLZdhrFe/LbkBkXzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ua7eSWkk;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2CA606A337;
	Tue, 22 Dec 2026 01:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2CA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ua7eSWkk
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM1npJpB1299997, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797904192; bh=D15wObnbU1k7oyhg80SCz0L5/O2q4njYEX+r+B9fCm8=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ua7eSWkkui5C8MnbUbKCkT77DIMZQtylsAH5d0wk8/LPlc/tMcEfbihE5liiYSJbr
	 AvEn1EnOF5p9CFrntAxG78G+v6QTeY05msVeU7AakYKgTf3DppZSObYehnrVWLvI1L
	 oOKq9KY9UhtrTWotLLk1Bj6HtLpQ0AQ16mIJ52+JriYLBPeaLN2ADsD+8YE3bJWiDo
	 Al3i1RiRq3o1fCnwqkPNCQQyes0k/gfT4JxH2PfXz0MMkhbKkTw4Q3kNJh75Zk1xaZ
	 X6BDtRmAPgBUaqM82TTp9WmlHoB2rBQUmzKnGCE6B4a0zbQ+4rV5gLhTKVt5p+L0iQ
	 lZ2rpwgC8P/sw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM1npJpB1299997
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 09:49:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:49:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 09:49:51 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Brahmajit Das <listout@listout.xyz>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>, Benjamin Berg
	<benjamin.berg@intel.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [REGRESSION] rtw89: 8922ae: no RX data on 80 MHz channel since
 v7.4 (rx_status->freq is center freq)
Thread-Topic: [REGRESSION] rtw89: 8922ae: no RX data on 80 MHz channel since
 v7.4 (rx_status->freq is center freq)
Thread-Index: AQHdkWrQEa9tgAMrhkCu/Z4VMxFP1LdoSfzw
Date: Tue, 22 Dec 2026 01:49:51 +0000
Message-ID: <edc353c68b6b4ce78c81d7d3b76bea0b@realtek.com>
References: <aylWeshoVHjM_LYY@listout.xyz>
In-Reply-To: <aylWeshoVHjM_LYY@listout.xyz>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Brahmajit Das <listout@listout.xyz> wrote:
> Hi,
>=20
> Since v7.4, my RTL8922AE [10ec:8922] associates fine but receives no data
> frames: ping to the gateway shows 100% loss. v7.3.10 works fine on the sa=
me
> setup.
>=20
> AP: 5 GHz, channel 161, 80 MHz VHT (center1 5775 MHz).
>=20
> All data frames from the AP are dropped in mac80211 with
> RX_DROP_U_SPURIOUS (0x10005). A kprobe on sk_skb_reason_drop shows
> rx_status->freq =3D 5775 for these frames, but the primary channel is 580=
5:
>=20
>   spur: reason=3D65541 len=3D134 freq=3D5775 fc=3D0x4288 ...
>   kfree_skb: ... location=3Dieee80211_invoke_rx_handlers+0x2df/0x7b0 [mac=
80211] reason: 0x10005
>=20
> rtw8922a_fill_freq_with_ppdu() sets status->freq from the PPDU chan_idx.
> On an 80 MHz channel this decodes to the center channel (155) instead of
> the primary (161). The driver has always done this, but commit
> 6d531b9af16e ("wifi: mac80211: rework RX packet handling") added
> ieee80211_rx_valid_freq(), which requires
> freq =3D=3D chanctx def.chan->center_freq. The station lookup fails, so t=
he
> frames are dropped.
>=20
> Reverting 6d531b9af16e (and its follow-up d765df59033f) on v7.4 makes RX
> work again.
>=20
> Other rtw89 chips (8852a/b/c, 8851b) have the same fill_freq_with_ppdu
> logic and may be affected too on 40/80/160 MHz channels, but I have only
> tested 8922ae.
>=20
> I'm happy to test patches.

[1] [2] should resolve the issue.


[1] https://lore.kernel.org/linux-wireless/20261207071006.45778-1-pkshih@re=
altek.com/
[2] https://lore.kernel.org/linux-wireless/20261221070818.21824-1-pkshih@re=
altek.com/T/#u


