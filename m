Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124814;
	b=tkIwe20zDPaflFcwyV3gvEwyBUg2zRzQIgy7b7fmBJ87/fxjT9Xmm2GZXts3Ts3eowar
	 EQFzRYoZvrYi8Ru0rQzDpLLqSlcSdcVLrCL678jWIYvUY3pXw84hNS2je/4+0yEHmeLXK
	 OQOutNNXQzn9ofZK5Vy/Udlzb5MtcYPFX9gqoMsOtt6YBcEMBpM29pehXCo8VKQJ2DExR
	 6F/LgpxnWzyRy7L16eY0PbBqbrlSNEO1Qd7rzfaSVrPUQ0UWqgb8fCiLRKaNc4cZdTdov
	 rATWXedaM6QmMV9tAFHE3nbaItvExlK1eSS+QqQ6AtqqR/UxjVYtEs92rkR4x4F+6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124814;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GG233Nkm1nJbHuThUFwM/zWSL2diDk+AtPfbgqFGbrY=;
	b=WDpyXJaqj+Bqiqkbe2XM1OylLN5L66QVDPol3aMjniLRGW1GOryve/3tKrpP4recppd+
	 FikFasFKhRkpdM9s2DuV1f5gdbQSx4mHCepgk0Y7VpXU0ZlBpwnZE+w6fX+Ulm/95KukD
	 1NdoyMJUC/ZykFO2lg0hsBIDeJJdIBEB4PwhDsQwcz6fVrR4LM+1Z50vSad75xM5aTjHU
	 xSyoWwYn2NPhR2U6fzcdKQVkB67VTmvjTgVmvGM7kaQQpbk1CoEucsSyP8I3sBCiI+2FC
	 8dpPJ9vLp0XFBMp5sbjN8hcvpkZSwOBU+XJiWEKPOcLYRJWUd0I86O3TObsTraMcSoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eeIA3n24;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52284606A31A;
	Sun, 13 Dec 2026 01:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52284606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=eeIA3n24
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BD1K1Z901890834, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797124801; bh=GG233Nkm1nJbHuThUFwM/zWSL2diDk+AtPfbgqFGbrY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=eeIA3n24MHKfaA1keL9Pnxg+NrrmY0IfBxddHo5gXg7HJDPYIgao9IxMh+2W2v8QL
	 /4IS5qafOL9fbWeqYzlNR7bPYIVBgge3M5x9nswYOy61LielOCJd2wBC8IFs03c/Lx
	 DwnUUHSP/oDQjvLVkAiwILwMwIVpyiivvuHJvfcFH9uapBYN3kPXHQd6e86ZT+xDaX
	 UWsYaew9Z0Xa9aQ1IUFr7KB1vqECKTyuQ4VVMx7Ipf+zav0v9YempkmV5MQTmWIFYz
	 7z0H0dV0kgJR/mZRrpec4RrSy/Qidj/a51gjgv8DNZW0ms/ZVqWzDS/jl+qRfECG31
	 y59d1fmEW3F2g==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BD1K1Z901890834
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 13 Dec 2026 09:20:01 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 09:20:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 09:20:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 09:20:01 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: TilumaYoikua <1156520991@qq.com>, linux-wireless
	<linux-wireless@vger.kernel.org>
CC: regressions <regressions@lists.linux.dev>, linux-kernel
	<linux-kernel@vger.kernel.org>
Subject: RE: [REGRESSION] wifi: rtw89: RTL8852CE rate stuck at 6Mbps and
 firmware PS failure on 7.3.7
Thread-Topic: [REGRESSION] wifi: rtw89: RTL8852CE rate stuck at 6Mbps and
 firmware PS failure on 7.3.7
Thread-Index: AQHdiJMFN4GlrJ1C4Ui0LWjCQuasurdW+9AggABWQgCAAty44A==
Date: Sun, 13 Dec 2026 01:20:01 +0000
Message-ID: <c80978343bdc474fab9b9f62612480e1@realtek.com>
References: <tencent_362295FA19684BCF565EEF6EE0596F6D3C05@qq.com>
	<27e63000d7bd4a3381a3b116268a3cc7@realtek.com>
 <tencent_21EF069E25D68E23B8A93580C2F51AE53509@qq.com>
In-Reply-To: <tencent_21EF069E25D68E23B8A93580C2F51AE53509@qq.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

VGlsdW1hWW9pa3VhIDwxMTU2NTIwOTkxQHFxLmNvbT4gd3JvdGU6DQo+IEhpIFBpbmctS2UsDQo+
IA0KPiBUaGFua3MgZm9yIHRoZSBxdWljayBkaWFnbm9zaXMuIFRoYXQgZXhwbGFpbnMgaXQg4oCU
IEknbGwgd2FpdCBmb3INCj4gdjAuMjcuMTM4LjMgdG8gbGFuZCBpbiBsaW51eC1maXJtd2FyZSBh
bmQgdGhlbiByZS10ZXN0IG9uIDcuMy43Lg0KDQpGWUkuIFRoZSB2MC4yNy4xMzguMyBsYW5kZWQg
aW4gbGludXgtZmlybXdhcmUuIA0KDQoNCg==
