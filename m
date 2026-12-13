Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127263;
	b=va0UGdx+58acuijBgmfQdXGmv3zAOJg6jDDWrRKdqjj3vYb4IqAZW+cSq4sa50xEbQBw
	 qWQxNcx6nozZNSfwIdASCpE/fZHBG8EmxgF1TSauN4yR3h045xd52EloGFdqIpq69RQwi
	 LpWkoPtyzaz7dDg6AVVAdgLDJVVv/VjIC46JA2JpBti0ZYpUv0aF66GeLALRZwjZrtwY4
	 8OT6SWRD1u7NZy7xrr9Qf3DFxWkd6JSRoIuOm84tLr4QppnGBa1GrlDJufXFLARls68Cs
	 16PNr/az/4lGDtYxQhNPPlbnY0EXPcgQvyfSQURCcfovjVtBkI2MvWhYHtg6O1s/Y0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127263;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KwmgSZp8PvM0uFTdj3KWRWKej/0+yYDW/VDCh83nhXo=;
	b=4iaZVbfZvOgJOR3yx//dY/uv/AyPe8w5YPNL1DaBtNyMXI1VZf2/2egWeA0mMVdHpYgJ
	 Kwaa17Dua7GINFHDtdVNAUM7keyd1l0f77dRqxGvoxbxPg4dJC+dvNyJCoP0MtSWR1j/8
	 Z+dVNSjXwXdhhKmjbRlKP8SSsirFSLkLYA6/bzzcSWOCAAuPNr3pqpOHW5zDhE4c7+xHf
	 SMdhSZuPFqosO3OoXcO9jxIiPZwipkxb96+CmwqtSHlASR6JGtNLp0OsofPEjMyXRezYN
	 bM3BHz22VLWRrQnMJ8qz4wo85E45PzmNoQwSkhvNrtV//PW7OeJ+yBefNun1z76YwIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PqeFgF2W;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB4D606A31A;
	Sun, 13 Dec 2026 02:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=PqeFgF2W
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD20wLG21903442, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797127258; bh=KwmgSZp8PvM0uFTdj3KWRWKej/0+yYDW/VDCh83nhXo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=PqeFgF2WMCtBeN3U9saSi3n4uzgjxDxSALTK5wpdCqn/EpW0JGsYfR31oYltS2JCD
	 1w7TaMxSVePyO+pYxGyjvKLixrdkrxWDtIXW8c29mS2uq5RJb3Xe49QRk1n4ueJtb+
	 miYmBSIlHdTzVjAjKIe4TyIhCd1c6j9jjQXHEji+SMK8cv49qtoDNxvCMq3Cl3w7in
	 o+0Pf1ynEv0q9glLkpWbRdgZplCYWoOLlqJxQ4YqPmk3FTE57ujhFTDK8okvPm+jx0
	 FdYaFLac8Lp9vlduYUbwjWyA7PBcmBzXKDBg+uOkzmh7IBqjOdjOywhj7q+T5ZDp/u
	 m0JZzsDnL05wg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD20wLG21903442
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 10:00:58 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:00:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 10:00:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 10:00:58 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Spencer0187 <sviatoslavsvii@gmail.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>
CC: DeanKu <ku920601@realtek.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [PATCH rtw] wifi: rtw89: fix firmware offload masked write values
Thread-Topic: [PATCH rtw] wifi: rtw89: fix firmware offload masked write
 values
Thread-Index: AQHdioTE2I5j+/V1fUO9ctDu1GVnwLdaNOXw
Date: Sun, 13 Dec 2026 02:00:57 +0000
Message-ID: <56396b58c766499daa5b03c54ad0fdd5@realtek.com>
References: <20261212220316.2818674-1-Sviatoslavsvii@gmail.com>
In-Reply-To: <20261212220316.2818674-1-Sviatoslavsvii@gmail.com>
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

Spencer0187 <sviatoslavsvii@gmail.com> wrote:
> During packed MAC initialization on RTL8852CU, the masked I/O
> callbacks receive data already positioned within the register mask.
> The raw I/O callbacks consume that representation, but firmware
> command offload expects field-relative values, consistent with the
> existing unmasked MAC byte write path.

This is enough for commit message.

>=20
> For example, configuring RX_MPDU_MAX_LEN with mask 0x003f0000 and
> value 23 queues 0x00170000. The firmware positions the value again,
> producing zero in the target field.

At most, add this example.

[...]

>=20
> Fixes: 6c095c657b31 ("wifi: rtw89: coex: batch PTA init with masked IO of=
fload")
> Closes: https://lore.kernel.org/all/20261212205245.2691988-1-Sviatoslavsv=
ii@gmail.com/
> Signed-off-by: Spencer0187 <Sviatoslavsvii@gmail.com>

Please use your real name.

> ---
>  drivers/net/wireless/realtek/rtw89/fw.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wirele=
ss/realtek/rtw89/fw.c
> index 21b548c63..baf302572 100644
> --- a/drivers/net/wireless/realtek/rtw89/fw.c
> +++ b/drivers/net/wireless/realtek/rtw89/fw.c
> @@ -13363,6 +13363,10 @@ void rtw89_fw_cmd_ofld_write32(struct rtw89_dev =
*rtwdev, u32 addr, u32 data)
>                 rtw89_raw_io.write32(rtwdev, addr, data);
>  }
>=20
> +/*
> + * Masked MAC offload writes expect values relative to the lowest set bi=
t
> + * of the final mask. Keep the original positioned data for raw I/O fall=
back.
> + */
>  static void
>  rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *rtwdev, u32 addr, u32 ma=
sk,
>                               u8 data)
> @@ -13378,6 +13382,9 @@ rtw89_fw_cmd_ofld_write8_mask(struct rtw89_dev *r=
twdev, u32 addr, u32 mask,
>         };
>         int ret;
>=20
> +       if (cmd.mask)
> +               cmd.value >>=3D __ffs(cmd.mask);
> +

I think the better way is to move shift operations from

   rtw89_write{8,16,32}_mask

to

   rtw89_raw_write{8,16,32}_mask

No need back and forth to shift data in rtw89_fw_cmd_ofld_write{8,16,32}_ma=
sk.

>         ret =3D rtw89_fw_cmd_ofld_enqueue(rtwdev, &cmd);
>         if (ret)
>                 rtw89_raw_io.write8_mask(rtwdev, addr, mask, data);

---

pw-bot: cr


