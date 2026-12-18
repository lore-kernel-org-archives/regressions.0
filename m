Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554756;
	b=diTMXsnGzQZEd4qvssJbLcfU51812H/FvTmd/XxOnZxKuS/66MP1+9LRMrp+C+K6m4eI
	 ldC9JZov/B03qhBdIJqIlEnRg7wZkV/FAuEGfkhi0tvsv/NPJgbnFkO6SlZtL87crZloH
	 LmbYMu6Wbtd4L7ZLytdvyRsAIMAyVP1qxR8jAKEkT6LuIGJXUKAcb3paTM1cIaSmrtnNK
	 /IxrSVwyUjcRCYeyzYcj9JOQVfP/KtsDWIAGVwYjk39k9tH4v8YUhZCEfw29P4nrEojhY
	 nfS/BepIvuan2u+Czc4FDTWCNWuwZo7Y0pXYBhvRhdLM1yr0S+jzRZZ812Q6yYi74Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554756;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/uJIKJMD8Fs07tKr3dYbtHPPZiiL2v6krEzQyft2Wsk=;
	b=X7cCKyHcIMXxxJI9Xso37J2fnl0vj3ut78mlGNHbhGF6NwQ4QVy5pnTKNrgMa7rnXhgw
	 c9dAUTAd/NO0Cfc9os+f8PO89jVqeJ72+Y/QquvA5hKnV0Ll84+IbhScDogeU5DSUejCT
	 pv24xH/zBOz1SwZCX21YFRxAi0lWpDjz0UjdwP3k/azHS+yokKlsXsQWU9CB+yYNJDLU4
	 4k6HqQGZw8ULeXARB7G5n9ixCg6knIwnNIfNa/Ao81s2DuBgZxIFibmqfv1SqCnewgL6q
	 73d2GfzLFSDiP8qQrSEMa+5SMAT76FMQnj04JYuqACa9AH5UnXr2tz2AIqA9CKouwhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="SIus/Ie6";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FFA606A31D;
	Fri, 18 Dec 2026 00:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=SIus/Ie6
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI0jQlxD2069330, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797554726; bh=/uJIKJMD8Fs07tKr3dYbtHPPZiiL2v6krEzQyft2Wsk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=SIus/Ie60Esgi8y400xMNFAFU77s7IS67pF5vkce0W1wTowuVpBP8mrpZpZndy30T
	 CrgYLiTsd8lTOHPf2ZSuc/Kf9pk6m2sS0OMTr/gLM9tUl96tWCa4CZaUJ6AHDiItmi
	 RxNa5F5Vj1Sqg2uMokHSq1ijZapBcjIJvXzLYsJQXIkGDWjgzsznyUKKhunAYNwvsH
	 N/Lu7SYzqiluXFVwnap2U3MBN5k2rTfjaUCku04l0XzGR6heU/TxHAYu1YDFPsBZRK
	 3f2UFhCR5P3rv0ZliETeF4ylBybevY1XsUTSI01/d3erGwRNYZpNQK4laAVqG6ekBr
	 4EA0y0pBlTmfw==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI0jQlxD2069330
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 08:45:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 08:45:26 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 18 Dec 2026 08:45:26 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?utf-8?B?RnJlZHJpayBTw7ZkZXJzdHLDtm0=?= <tirithen@gmail.com>, "Thorsten
 Leemhuis" <regressions@leemhuis.info>
CC: Benjamin Berg <benjamin.berg@intel.com>, Johannes Berg
	<johannes@sipsolutions.net>, "linux-wireless@vger.kernel.org"
	<linux-wireless@vger.kernel.org>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: RE: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
Thread-Topic: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
Thread-Index: AQHdja8aNV7DU+zNcUKEWBxG0BauEbdgRXaAgABpeYCAAUXOsA==
Date: Fri, 18 Dec 2026 00:45:26 +0000
Message-ID: <93d611aa170a47039f873152b5833f42@realtek.com>
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
 <5e72f496-1dbe-42af-b9d7-b8b47f52fc58@leemhuis.info>
 <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
In-Reply-To: <06dc9634-b170-4355-a1ac-dd1ddf711fec@gmail.com>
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

RnJlZHJpayBTw7ZkZXJzdHLDtm0gPHRpcml0aGVuQGdtYWlsLmNvbT4gd3JvdGU6DQo+IFRoZSBt
YWluIGRpZmZlcmVuY2UgZnJvbSBDYXRhbGluJ3MgcmVwb3J0IGlzIHRoZSBoYXJkd2FyZSBhbmQg
dHJpZ2dlcjoNCj4gaGlzIHdhcyBvbiBXaS1GaSA3IChSVEw4OTIyQUUpIGFmdGVyIHBvd2VyLXNh
dmUsIHdoaWxlIG1pbmUgaXMgb24NCj4gV2ktRmkgNiAoUlRMODg1MkFFKSBkdXJpbmcgc2NhbnMu
IFNpbmNlIDJlNTdhNTNjMDBkOCBjb3ZlcnMgcnR3ODkyMmENCj4gYW5kIHJ0dzg5MjJkIChhbmQg
aXMgbm90IGluIHY3LjQtcmM3KSwgUlRMODg1MkFFIHN0aWxsIG5lZWRzIGVpdGhlcg0KPiB0aGUg
bWFjODAyMTEgY2hhbmdlIG9yIHRoZSBydHc4ODUyYSB1cGRhdGUgdG8gd29yayBjbGVhbmx5IG9u
IDcuNC4NCj4gDQo+IEVpdGhlciBhcHByb2FjaCBjb3VsZCB3b3JrIHdlbGwgZm9yIG1lLCBhbmQg
SSBhbSBoYXBweSB0byB0ZXN0IGFueQ0KPiBwYXRjaCBvbiB0aGlzIGxhcHRvcC4NCj4gDQoNCklu
IDJlNTdhNTNjMDBkOCwgSSBvbmx5IHRob3VnaHQgcG93ZXItc2F2ZSBjYXNlIChhbmQgYSBsaXR0
bGUgTUNDIGNhc2UpIGFzDQphIHF1aWNrIHdvcmthcm91bmQsIGJ1dCBJIG1pc3NlZCB0aGUgY2Fz
ZSBvZiBzY2FubmluZyB3aGlsZSBjb25uZWN0ZWQuDQpJIHRoaW5rIHRoaXMgY2FzZSBjYW4gYWZm
ZWN0IGFsbCBXaUZpIDYgY2hpcHMsIHNvIHdlIHByb3Bvc2UgYSB3YXkgYXMNCmJlbG93IHRvIGJl
IGEgd29ya2Fyb3VuZC4gUGxlYXNlIHRlc3QgaWYgdGhpcyBjYW4gaGVscC4NCg0KVGhlIGJldHRl
ciBzb2x1dGlvbiBpcyB0byBhZGp1c3QgZmlybXdhcmUgdG8gcmVwb3J0IGZyZXF1ZW5jeSBvZiBw
cmltYXJ5DQpjaGFubmVsLiBXZSBhcmUgd29ya2luZyBvbiB0aGlzLg0KDQpQaW5nLUtlDQoNCi0t
LQ0KDQpkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9jb3Jl
LmggYi9kcml2ZXJzL25ldC93aXJlbGVzcy9yZWFsdGVrL3J0dzg5L2NvcmUuaA0KaW5kZXggMzQz
YzA5MmM3MDJjLi42MzcxYThjNzQ4ZGIgMTAwNjQ0DQotLS0gYS9kcml2ZXJzL25ldC93aXJlbGVz
cy9yZWFsdGVrL3J0dzg5L2NvcmUuaA0KKysrIGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvcmVhbHRl
ay9ydHc4OS9jb3JlLmgNCkBAIC05MDg4LDYgKzkwODgsMzMgQEAgc3RhdGljIGlubGluZSB1MzIg
cnR3ODlfY2hpcF9jaGFuX3RvX3JmMThfdmFsKHN0cnVjdCBydHc4OV9kZXYgKnJ0d2RldiwNCiAg
ICAgICAgcmV0dXJuIGNoaXAtPm9wcy0+Y2hhbl90b19yZjE4X3ZhbChydHdkZXYsIGNoYW4pOw0K
IH0NCg0KK3N0YXRpYyBpbmxpbmUNCit2b2lkIHJ0dzg5X2ZpbGxfcnhfc3RhdHVzX2J5X2xpbmso
c3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2LA0KKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHN0cnVjdCBpZWVlODAyMTFfcnhfc3RhdHVzICpyeF9zdGF0dXMsDQorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgdTggbWFjaWQpDQorew0KKyAgICAgICBzdHJ1Y3QgcnR3ODlf
dmlmX2xpbmsgKnJ0d3ZpZl9saW5rOw0KKyAgICAgICBzdHJ1Y3QgcnR3ODlfc3RhX2xpbmsgKnJ0
d3N0YV9saW5rOw0KKyAgICAgICBjb25zdCBzdHJ1Y3QgcnR3ODlfY2hhbiAqY2hhbjsNCisgICAg
ICAgZW51bSBubDgwMjExX2JhbmQgbmxfYmFuZDsNCisgICAgICAgdTMyIGZyZXE7DQorDQorICAg
ICAgIGd1YXJkKHJjdSkoKTsNCisNCisgICAgICAgcnR3c3RhX2xpbmsgPSBydHc4OV9hc3NvY19s
aW5rX3JjdV9kZXJlZmVyZW5jZShydHdkZXYsIG1hY2lkKTsNCisgICAgICAgaWYgKCFydHdzdGFf
bGluaykNCisgICAgICAgICAgICAgICByZXR1cm47DQorDQorICAgICAgIHJ0d3ZpZl9saW5rID0g
cnR3c3RhX2xpbmstPnJ0d3ZpZl9saW5rOw0KKyAgICAgICBjaGFuID0gcnR3ODlfY2hhbl9nZXQo
cnR3ZGV2LCBydHd2aWZfbGluay0+Y2hhbmN0eF9pZHgpOw0KKw0KKyAgICAgICBubF9iYW5kID0g
cnR3ODlfaHdfdG9fbmw4MDIxMV9iYW5kKGNoYW4tPmJhbmRfdHlwZSk7DQorICAgICAgIGZyZXEg
PSBpZWVlODAyMTFfY2hhbm5lbF90b19mcmVxdWVuY3koY2hhbi0+cHJpbWFyeV9jaGFubmVsLCBu
bF9iYW5kKTsNCisNCisgICAgICAgcnhfc3RhdHVzLT5mcmVxID0gZnJlcTsNCisgICAgICAgcnhf
c3RhdHVzLT5iYW5kID0gbmxfYmFuZDsNCit9DQorDQogc3RhdGljIGlubGluZSB2b2lkIHJ0dzg5
X2NoaXBfcXVlcnlfcHBkdShzdHJ1Y3QgcnR3ODlfZGV2ICpydHdkZXYsDQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBydHc4OV9yeF9waHlfcHBkdSAqcGh5
X3BwZHUsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCBp
ZWVlODAyMTFfcnhfc3RhdHVzICpzdGF0dXMpDQpAQCAtOTA5Niw2ICs5MTIzLDExIEBAIHN0YXRp
YyBpbmxpbmUgdm9pZCBydHc4OV9jaGlwX3F1ZXJ5X3BwZHUoc3RydWN0IHJ0dzg5X2RldiAqcnR3
ZGV2LA0KDQogICAgICAgIGlmIChjaGlwLT5vcHMtPnF1ZXJ5X3BwZHUpDQogICAgICAgICAgICAg
ICAgY2hpcC0+b3BzLT5xdWVyeV9wcGR1KHJ0d2RldiwgcGh5X3BwZHUsIHN0YXR1cyk7DQorDQor
ICAgICAgIGlmICghcGh5X3BwZHUtPnRvX3NlbGYpDQorICAgICAgICAgICAgICAgcmV0dXJuOw0K
Kw0KKyAgICAgICBydHc4OV9maWxsX3J4X3N0YXR1c19ieV9saW5rKHJ0d2Rldiwgc3RhdHVzLCBw
aHlfcHBkdS0+bWFjX2lkKTsNCiB9DQoNCiBzdGF0aWMgaW5saW5lIHZvaWQgcnR3ODlfY2hpcF9j
b252ZXJ0X3JwbF90b19yc3NpKHN0cnVjdCBydHc4OV9kZXYgKnJ0d2RldiwNCg0KDQoNCg0K
