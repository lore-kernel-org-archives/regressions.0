Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209664;
	b=d1jcfE8rjw2x9lM3TZHgkj4XKQkIfnVPa5MvVpwJ6IpwuQyCJG3EiuSPJncQczYKVhO7
	 g6IV4PDhMs+U3E5O73LxDoyp0BCPn+gxoPWkCDeukQ5EtwvAd3LXSN0EkarjxMijy8M8b
	 Hzwjz/8YXJY0PpjufdsE5eoCKvd6HDZlRewSxdYogAsqDckDnIly79EAIr2ag49OqSdRH
	 sWRxxR01ARWtfhw+k+S26oCzhUAdC5EJ8NRMFM5o+2fgHNa2YLv+bLZdU6qyRddqQHbsV
	 zxmBHnrm5kmlN1VtYgOadMr7LKTlmeN6owiEe8p8N12qlqmSMKPGqGb5FoaN3aQnTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209664;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PJtmAouHjGpJelipWzJv0xaToVI297+3r/XclfvaJjk=;
	b=xFpJrJXtgCOq3Tj20JDGUf3nHv+afybOIsCYbta9aBDQuClUELdYGc5pTTMYt1aCbDKN
	 5SCv9zDD9Vdc0RXnc8qZWybUhQEA64i4HkMIGFe0LegtP/xmwbCm8xvytxPw5aP1x82BV
	 jDzHdBELL5Opu33g9wDN6Ifgjyhe/zc2qgbDkWAc3PvfHXuvM/Qf/deh4HYlyP+k5M7kD
	 0kFoys6yvhZQVmtgqGbMZp81mTPDH8L2UDoJtKVGTFs3OCnlzaCxszrna+nG8qHexqukk
	 dH/zpprs5JpoXPk/VUr/LcNGAV468WJiQVL+hWSqbkMR0SkiFzCU0BkMTq+6BEj3XkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sJoTFfHN;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB53606A31D;
	Mon, 14 Dec 2026 00:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sJoTFfHN
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE0sIcA52669786, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797209658; bh=PJtmAouHjGpJelipWzJv0xaToVI297+3r/XclfvaJjk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sJoTFfHNNdP4jhfQuwoAq9ODAc766wOPyAGJTsV9hR9ARIrt3hYwVXZk9Knpde+cU
	 u/QTDw6OHJdusnOkLar8/fWdv8izKWDrHwQy4Imt24htxbyxR5UdMsjo1WC8tX64EF
	 k9HCfiiVGStMNKjXIOMWwez+2n57Df29WdK3z+VDXVHTsdXCkKLuJamJuOrRKXh1W5
	 FWHDGWzpCsPQ2ihTxgHrwkrjD9g2fDi+zZsPRRTCGZOJiAD87RVpT32DnECXcdp5YJ
	 MR+PpnC6wilEWK7KQ+t3SJ4jZAY30m3G4UK4g0TUwbzGt0X+ccz/QxFmPsC5isNWUJ
	 AQBB1qUFh2xAw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE0sIcA52669786
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 08:54:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:54:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:54:18 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 14 Dec 2026 08:54:18 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Sviatoslav Savynskyi <sviatoslavsvii@gmail.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: DeanKu <ku920601@realtek.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [PATCH rtw v2] wifi: rtw89: fix firmware offload masked write
 values
Thread-Topic: [PATCH rtw v2] wifi: rtw89: fix firmware offload masked write
 values
Thread-Index: AQHdi1L+yyH4WvnNpECJt0nl7ugyTbdbs3UQ
Date: Mon, 14 Dec 2026 00:54:18 +0000
Message-ID: <14a1bae775004304a37b6e451a1900c3@realtek.com>
References: <20261213224020.18879-1-sviatoslavsvii@gmail.com>
In-Reply-To: <20261213224020.18879-1-sviatoslavsvii@gmail.com>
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

Sviatoslav Savynskyi <sviatoslavsvii@gmail.com> wrote:
> @@ -8400,6 +8400,9 @@ rtw89_raw_write8_mask(struct rtw89_dev *rtwdev, u32=
 addr, u32 mask, u8 data)
>  {
>         u8 orig, set;
>=20
> +       if (mask)
> +               data <<=3D __ffs(mask);
> +

'mask' must be not zero, so no need checking as rtw89_write8_mask() does.

>         orig =3D rtw89_read8(rtwdev, addr);
>         set =3D (orig & ~mask) | (data & mask);
>         rtw89_raw_write8(rtwdev, addr, set);


[...]

>  static void
>  rtw89_fw_cmd_ofld_write8_set(struct rtw89_dev *rtwdev, u32 addr, u8 bit)
>  {
> -       rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, bit);
> +       u8 data =3D bit ? bit >> __ffs(bit) : 0;

Similarly, no need to check bit, just __ffs(bit)

> +
> +       rtw89_fw_cmd_ofld_write8_mask(rtwdev, addr, bit, data);
>  }


