Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818525;
	b=lomz/MYiPPNJeuBlRdPmjfgx8Gl/NcjKA44Hq2go8Hkp3Pxcdu6LqICaMdlMjHFq6Mnq
	 EXP926Xi5FLdXrqhPObXydRpG2JjAQVgSWhjNfopORGOc8ooiQfXUC8a2ZnsN+r6N/1Wc
	 asNKx+h5Soz+QaBoxsaprdfyE/NuwikMUhV8n87Yw0rW95nlxsBlUlQiL99bQZTOo8nHy
	 DWhL7JwzW3dRXSiIPI5ngktEfi09HflinffwtQfOv/Z5sR54X515EW7h9MDp7CpF0giqi
	 WSdZIVYNp+wBqL04hea8RP5dObSS0l49sxvGp5ao6P/LS9eZpg3QI1W1vB6jm0sMd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818525;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=7ZMSW4YNLGEhT7pt/Tr5sPjUdAkWKaokhPiJek+o0r4=;
	b=5PWBmcEzxayVqpj6ZVKX/ETWMjeHHlmrkS2im+LI/KOlNZmjtLrdMxSpfII6Tf60FPzs
	 0Ln1u5dt9F5sGxQvW4S54nveib42tMMp1Uxm6ILpeS6lryyx8wYvD1kyue7aYYLl59Vfm
	 EsLEZ9kZR130njPylG/6oVYxdy+FA8GkBgWAHaGekgN6n7QOm0V8R7jAg5ytEWYfVJYzq
	 rrdaPVgglNJgdhwxWmB6S86SzfoOQkQiD5Ln5ybeaTH4cTzNlyZGAiuX5NddZjjM7+AfM
	 0zZvUZ1bWRwiAOYTUG2c/c3CAimI2Oll6ziHeV2BYb0T8PvcBzzh0zZ7T0450y0dDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TlCX2+gJ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D555606A31A;
	Mon, 21 Dec 2026 02:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D555606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TlCX2+gJ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL21xKC2264973, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797818519; bh=7ZMSW4YNLGEhT7pt/Tr5sPjUdAkWKaokhPiJek+o0r4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=TlCX2+gJSJx6zQVKV7Xl76dRVOPtIcrHL2S2G6pmStsbDjXW5fmZf6FDP3skyHd0z
	 4xxQ5XwcCHoRqp6ikFqhbz3nG2pf4gTMK+VhLcLJSrcRoM+nrlEve6hxrsABcyUnPe
	 d3m31dbjGudAT6ZWEJF9iGuUPyEosM0lcd5FUY9MbwRh77okgzv1F4rrKeL2/8lK7k
	 LmAq1Tid7tw77zCBJKrhN/A/RA/ACy2OgNC22Lfk2O56AOCbt+R0DOpUUMu0V/PCrr
	 djhFbiE5YxfqRywmmB83th29quEMNtkejl5zF9DPWx4eQBsDG3Nu2tCFSFKkS4nWTO
	 c26YfqJmkzXfw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL21xKC2264973
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 10:01:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 10:01:58 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 10:01:58 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?RnJlZHJpayBTw7ZkZXJzdHLDtm0=?= <tirithen@gmail.com>
CC: Bernie Huang <phhuang@realtek.com>, Zong-Zhe Yang
	<kevin_yang@realtek.com>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
Thread-Topic: [REGRESSION] wifi: rtw89: P2P-device shadows STA in ADDR_CAM on
 RTL8852AE
Thread-Index: AQHdjnRmLJZonKM2uUCenwUeBWLhA7diGArAgABcsQCABEwecA==
Date: Mon, 21 Dec 2026 02:01:58 +0000
Message-ID: <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
In-Reply-To: <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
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

RnJlZHJpayBTw7ZkZXJzdHLDtm0gPHRpcml0aGVuQGdtYWlsLmNvbT4gd3JvdGU6DQo+IDIuIEFm
dGVyIGFkanVzdGluZyBhZGRyZXNzZXNbXSBsb2NhbGx5IHNvIDMgYWRkcmVzc2VzIHJlZ2lzdGVy
ICh0ZXN0ZWQNCj4gYXQgdGFpbnQ9MCksIHdscDJzMCBhbmQgUDJQLWRldmljZSBzdGlsbCBlbmQg
dXAgb24gdGhlIHNhbWUgTUFDIHVuZGVyDQo+IE5ldHdvcmtNYW5hZ2VyOg0KPiANCj4gLSBOZXR3
b3JrTWFuYWdlciBzZXRzIGEgcmFuZG9tIE1BQyBvbiB3bHAyczAgd2hpbGUgc2Nhbm5pbmcuDQo+
IC0gUDJQLWRldmljZSBpcyBjcmVhdGVkIGR1cmluZyB0aGF0IHdpbmRvdyBhbmQgZ2V0cyB0aGUg
cGVybWFuZW50IE1BQy4NCj4gLSBPbiBjb25uZWN0LCBOZXR3b3JrTWFuYWdlciByZXNldHMgd2xw
MnMwIGJhY2sgdG8gaXRzIHBlcm1hbmVudCBNQUMsDQo+ICAgc28gYm90aCBpbnRlcmZhY2VzIHNo
YXJlIHRoZSBzYW1lIE1BQyBhZ2FpbiBhbmQgdGhlIHNhbWUgc3ltcHRvbXMNCj4gICByZW1haW4g
KEFERFJfQ0FNIHNsb3QgMCBzaGFkb3dpbmcsIGh3X3JhdGU9MHgwLCBTVyBkZWNyeXB0IGZhbGxi
YWNrKS4NCj4gDQo+IEFzIGEgbG9jYWwgdGVzdCBvbiB0b3Agb2YgdGhhdCwgYWxzbyBjaGVja2lu
ZyBkZXYtPnBlcm1fYWRkciBpbg0KPiBtYWM4MDIxMSdzIGllZWU4MDIxMV9hc3NpZ25fcGVybV9h
ZGRyKCkga2VwdCB3bHAyczAgYW5kIFAyUC1kZXZpY2Ugb24NCj4gc2VwYXJhdGUgTUFDcyBhbmQg
cmVzdG9yZWQgaGFyZHdhcmUgZGVjcnlwdGlvbiBhbmQgUlggcmF0ZXMgKHRlc3RlZA0KPiBhY3Jv
c3MgcmVjb25uZWN0cyBhbmQgc3VzcGVuZCkuIEkgZG8gbm90IGtub3cgbWFjODAyMTEgd2VsbCBl
bm91Z2ggdG8NCj4gcmVjb21tZW5kIHRoYXQgYXMgdGhlIHJpZ2h0IHVwc3RyZWFtIGZpeCwgc28g
SSBhbSBvbmx5IHNoYXJpbmcgaXQgYXMgYQ0KPiBjbHVlLg0KDQpQbGVhc2UgZGVsZXRlIFNFVF9J
RUVFODAyMTFfUEVSTV9BRERSIGFuZCB0cnkgYWdhaW4sIGxpa2UgYmVsb3cuDQoNCi0gICAgICAg
U0VUX0lFRUU4MDIxMV9QRVJNX0FERFIoaHcsIGVmdXNlLT5hZGRyKTsNCiAgICAgICAgcnR3ODlf
Y29yZV9zZXR1cF9tYWNfYWRkZHJlc3NlcyhydHdkZXYsIGVmdXNlLT5hZGRyKTsNCg0KUGluZy1L
ZQ0KDQo=
