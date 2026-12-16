Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405675;
	b=rac4svYaNSZKaM6CDd+E8OET/XHwQwXBRVTKbhIjBqORHIXhBU4w6ikA0RK27pj8/rWD
	 YnpCLPNhTPGFhINSoDSUVL6T66C4MgEMjTTBr7+WxWVxV/GLavLPfOjZ5yzFwRN8HtC7R
	 15GiFOLADfdyIfqmULkyWa/UALZ/v+ANgWFzk066e/eCcM0s9OgSKGyUjkHWBVuZlkkmV
	 eDGHDZLtBE9ejQU593UcPB1nR9u2kFJ3+HW/BMGHaDhIV5MJGzyed4zygLtSBn1YVMXdI
	 ia83v590svXqcRvqddPkhQTLLxS73348iodaSXsl+NTdMg6f+p1j1VUJMCt4HXMZsEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405675;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=BBGfnC24W2ep2YTJykkGSfcZQiXOz+pLd2rYjQFPIbs=;
	b=nV1TH/ECeg7vxOnPJgR7QbvaHwK5X04zt28cV+VBFjI5P6jt3QHiJzJDaVbw8HK495uc
	 xlXrs9ALiE7d7ej9UMc9Wpi7bgdXyQ2oMuxYEXwDRFRBgwPP1/vb/p1oj8Ws3zp1ceWc3
	 P+pbdIdfhHRVfLxhH6QTMeXB4NW/NNFEl7HaPTJ5KcqpuQ6sWZ7X8Bc53lEcu0dQTyEk+
	 fxmizmZAZ0deiRX0sfjLexbXsX3MteymzucnEepsGRdsp/P8aXCPeqTpSthoQzzg+7GxI
	 VvJM/tjG1S2nSh/c2dvFdiSZ5hSDtDEfeidbNuT44IjgiCnsv41Ckad3upKkUVqz7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tSpda0G0;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EE7606A31D;
	Wed, 16 Dec 2026 07:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=tSpda0G0
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG7L7hrC567131, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797405667; bh=BBGfnC24W2ep2YTJykkGSfcZQiXOz+pLd2rYjQFPIbs=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=tSpda0G0x7lAtt8Ud+YOIQ2igcY3gQva9WIFiqCNHEQOiuoBRWS2yBGI60qAVTlK/
	 1xrFvfmtTk9bYUDZ9k+Hi+7cI1jscPV4wyOXgrQfxyg95zgHSjBvkeaabjthOHKclG
	 yA87dPIhdKDHLVXuRRrhjhQi3UcH+0hLYZ2EYrR7c6bhalQV9dbJfZ0XZ5ONXMiNFP
	 X2AkgZVA1K3TnqZNj0rZAEn/9+oEkDBMVrfQhZxtfs5q9IGOZqZCrEC3rYu307maie
	 kcrvIN+YhcHVx6j82/CrEcoFOUwAfS/WKn5BSwNbnh554CtPZzM/HlH88XzGEQ7QTu
	 GkRJQDqZlP4vw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG7L7hrC567131
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 15:21:07 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 15:21:07 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 15:21:07 +0800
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
Thread-Index: AQHdh8oKJwM1R+GU7kiP3ygGRFHn6LdVcBLggAnbKgA=
Date: Wed, 16 Dec 2026 07:21:07 +0000
Message-ID: <c7c1aa667dba42f5af6fdae3b6a98675@realtek.com>
References: <TY0PR02MB68310C08D595B80DDB5151BEF9552@TY0PR02MB6831.apcprd02.prod.outlook.com>
 <0e6e9bfa60b9469ebe5d2bcfd9e4fba2@realtek.com>
In-Reply-To: <0e6e9bfa60b9469ebe5d2bcfd9e4fba2@realtek.com>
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

Hi jujb233@outlook.com,

Ping-Ke Shih <pkshih@realtek.com> wrote:
> > While this storm is running, a normal deauth (wpa_supplicant leaving or
> > roaming) wedges a CPU forever inside rtw89_core_free_sta_pending_forbid=
_ba():
> > watchdog: BUG: soft lockup - CPU#12 stuck for 421s! [wpa_supplicant:119=
6]
> > RIP: 0010:rtw89_core_free_sta_pending_forbid_ba+0x6c/0xc0 [rtw89_core]
>=20
> I think this is an existing issue but rarely encountered.
> We'll investigate this.

Please apply [1] and revert firmware to 0.27.138.1 which causes SER storm.
We expect the soft lockup will not happen. Could you help to test that?

[1] https://lore.kernel.org/linux-wireless/20261216071215.52188-1-pkshih@re=
altek.com/T/#u

Thanks
Ping-Ke


