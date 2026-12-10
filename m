Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863904;
	b=hJeUXjRmxBcm63lU0IzNe921VYW4lPZ60CRk0/zRkRIyyQ5SHpV3zr514Yz38dVgqWgg
	 4RQo9edFEx46hJvE3rRyGsntnPMmc4NF3S0xUQfkJN0KVQo1wZsSUC0Sww/cM/UaitS8O
	 rNWpCS3apEZHu8RtQ51jZYtQZ8R6P2NeqrKg4KRjkzYbHaxOPPeut6QDbk3yfd8OxG2nc
	 NHI3v/bbq8LafnYUQFt8s9DqrOx1But9SUaZJP515bRlyK/E2ooMe0RQJEiLHuvkrfqxi
	 lCEsZGXvaRTaTfyCfvLyR+eHl7RCAASk3CbZXcBI22XwgOug1u/bKuVx3cGh/ELynLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863904;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=iSr+XAasBQXtMZCS2YyvekJ851YVYOgUwGQgb9QDdsk=;
	b=M6epT7rAs4nLN3+WXZlXjbQzK3OPutJQtc4No1E1Eej1J9IhMg4EqAtZpLzCQ6UIUgoV
	 LewCremTqNFfPcnwcpI/CkXW8mOIEghyz7JFKE1BVUJXV0tcJzcBnlJAs1e3NpKrcrzVF
	 EhqhMU3XpDSyvaGPV9q9Wm/vJI4N1yk7k+XbjAusihQ3VdnmInCu/lXCCxhSRy7t+xgFt
	 Z7epeo36n7VwlurLIxTsGhfTFDyBZRQknnU5Tf71uD/QbpjVtZuTJom9KEdT0oTUlP83/
	 g8XVZPgOsiZm03cT5GxlQKxkZPJdc51SUTb3GFF8b6exkGpgXwM8vajmvcXmDDZu8KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ggiR6v9C;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A3A606A31A;
	Thu, 10 Dec 2026 00:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ggiR6v9C
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA0pScnD3173176, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796863888; bh=iSr+XAasBQXtMZCS2YyvekJ851YVYOgUwGQgb9QDdsk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ggiR6v9Ca0Nyk3Lal7g+dx5ySJICvJZArjky7IsPl7XUOqZRoQ/pFfKUU7x0/yYrg
	 ann/U9I10Gi4fKO4ftyZJSxFeG1ov5lAIYxVJAgpp+v7HaYHvkii/yaBD5zgwyKQ7W
	 PICpt/8wodve8NqjDv6rrHrfFEky08SeSQABwljSwNP19ZpYHik1Xhnqb10GcwVTas
	 kNCNIMZvKVnWMEA0i3UlcV/d+fZR1MClQTZ5zlyr3/WuTfd+H7YWJF71hYuXTdEEk/
	 QP88M+4wixI8N0hV/9jOZ/TiPJ9n++xueAAtLFZIyNN4ZEFXjh3NHWtoZXpqeGCMkw
	 gHpj9bqLj9AUg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA0pScnD3173176
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 08:51:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 08:51:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 08:51:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: ju jb <jujb233@outlook.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
CC: "kvalo@kernel.org" <kvalo@kernel.org>, "johannes@sipsolutions.net"
	<johannes@sipsolutions.net>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [BUG] rtw89: soft lockup in rtw89_core_free_sta_pending_forbid_ba
  (RTL8852CE) during deauth, triggered by a SER/power-save failure storm
Thread-Topic: [BUG] rtw89: soft lockup in
 rtw89_core_free_sta_pending_forbid_ba  (RTL8852CE) during deauth, triggered
 by a SER/power-save failure storm
Thread-Index: AQHdh8oKJwM1R+GU7kiP3ygGRFHn6LdVcBLg
Date: Thu, 10 Dec 2026 00:51:28 +0000
Message-ID: <0e6e9bfa60b9469ebe5d2bcfd9e4fba2@realtek.com>
References: <TY0PR02MB68310C08D595B80DDB5151BEF9552@TY0PR02MB6831.apcprd02.prod.outlook.com>
In-Reply-To: <TY0PR02MB68310C08D595B80DDB5151BEF9552@TY0PR02MB6831.apcprd02.prod.outlook.com>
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

ju jb <jujb233@outlook.com> wrote:
> Hi,
> I would like to report a rtw89 issue that can hang the whole machine, and=
 I
> can also describe the trigger (a power-save failure storm) that makes it
> reproducible on this laptop.

I sent a new firmware 0.27.138.3 [1] for test, which is expected to resolve=
 SER
when entering power save.

[1] https://lore.kernel.org/linux-wireless/6ad5a2ceeb284111818af6c166d464eb=
@realtek.com/

[...]

> Environment
> * Laptop: Lenovo Legion Y7000P IRX9 (DMI 83DG / LNVNB161216),
> o BIOS NMCN36WW 09/04/2026
> * Wi-Fi: Realtek RTL8852CE, PCI 10ec:c852, subsys 17aa:5852,
> o driver rtw89_8852ce
> * Firmware: rtw8852c_fw-2.bin, "Firmware version 0.27.138.1 (3e6fe838)",

I think this firmware is the cause.

> o from linux-firmware 20261124
> * OS: NixOS 27.05, kernel 7.3.7 (NixOS build of the stable tree,
> o PREEMPT_DYNAMIC with default PREEMPT(lazy), HZ=3D1000)
> * Taint: O (nvidia open kernel module, out-of-tree) + E (unsigned modules=
).
> o The lockup itself is inside in-tree rtw89.
> * Userspace: NetworkManager + wpa_supplicant, KDE Plasma Wayland
> What happens
> After updating from linux 7.3.5 to 7.3.7 (the same distro update also mov=
ed
> linux-firmware to 20261124), the driver enters an endless power-save reco=
very
> loop. About 30 s after association, on every boot:
> rtw89_8852ce 0000:08:00.0: [ERR]fw PC =3D 0x20150b6a
> rtw89_8852ce 0000:08:00.0: SER catches error: 0x4000
> rtw89_8852ce 0000:08:00.0: firmware failed to ack for leaving ps mode
> rtw89_8852ce 0000:08:00.0: c2h reg timeout
> rtw89_8852ce 0000:08:00.0: rtw89: failed to leave lps state
> ieee80211 phy0: Hardware restart was requested
> repeating about once per second: 34,481 "SER catches" and 16,903
> "Hardware restart was requested" lines in a 6h43m uptime. It happens on
> 2.4 GHz and 5 GHz APs alike. On 7.3.5 the same machine used Wi-Fi for ove=
r
> an hour with zero SER lines (only that one boot is still in my local jour=
nal
> with kernel logs, so unfortunately I cannot give more than that).
> While this storm is running, a normal deauth (wpa_supplicant leaving or
> roaming) wedges a CPU forever inside rtw89_core_free_sta_pending_forbid_b=
a():
> watchdog: BUG: soft lockup - CPU#12 stuck for 421s! [wpa_supplicant:1196]
> RIP: 0010:rtw89_core_free_sta_pending_forbid_ba+0x6c/0xc0 [rtw89_core]

I think this is an existing issue but rarely encountered.=20
We'll investigate this.

Ping-Ke

