Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006200;
	b=pCpM7/4+bMpIv8cgxA9X1d0C3YONmT0lsihrCZaNltUyX/5pXy8hIdtKbi90kindMD9Y
	 SM4LwO/B34mtK/kY3uFX2FhqT/gqomG6mvT8qRH8a38Zy73ds45zg+uig8hzZoO4BiaBG
	 JbJVEzcoTXiUnA/jnypPQ5bGkJGNi7qheMyJA6U9iwbldGi9z/GfCNzwad6owUCqwjXQ2
	 q/IjpDfh8ECwzW36WOx4YQzyobNcidt4yBIXGwGWpUfLMe3wDDQWgPBAGhcG29+bD0aED
	 slEBhLgGEcKcyPHzeWj2mVuYSgc72tQ8fl5KbZgOJYWy/A4YTw6QPsUxqPwM2CG5/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006200;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6fRKo4mMPk6jy9xX1G4lB8L1qFOkw3LIVraexna9Cq0=;
	b=a1qiRrclAA8oimZ6V2BZTZrLaeLxb7cA3SSIO9/wopLsGt4XUa75ijtv5QBFmXU3Chhg
	 3uewnfWUFsPDPz9/XKyNZkMuiMZXg84BW8XLKkMvw6hF/N/p+RYnZXk6paTRUWKBdD1ba
	 OtEtVRfrAYxDD/03wrBCC3y1ZgFMl0YUfAEWge8S//L2NW8x6ZVp3aABtCjswWNfgWA+Y
	 e6w8xtkXtJMi5Rie7LE54RkyB8b9jZJwW6JRmLz7Y4Ec8Vu/PQPpfT8eutl9nkJa+gq0o
	 t0HnHU5D9ho4XbV35bv0ovx0HdzYWMpM5ml2QpOCJV8pxgaLDL2K7taXSlOsuyHz0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IZxoqFS4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5407606A339;
	Mon, 30 Nov 2026 02:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5407606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=IZxoqFS4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6AU2aYGs92992935, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796006194; bh=6fRKo4mMPk6jy9xX1G4lB8L1qFOkw3LIVraexna9Cq0=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=IZxoqFS4+JduBKW57TUmyuRg2YDuhZ0hoicNZ2+dwubK0vhgx/NfCo0a4Qhf5I9He
	 6k7WLOQYUMrm5wBNkzPc+4QgL0z9wBmhE4LYPpsL0OHl/6HusvNMXbCpfOlCgYuqBV
	 ZYJmN20YIpT1Cva5S4WhCxasO4YIV3KwDViqzP1JO6fvuhftsig1HWaJrsuQnvtgbb
	 aFFz/DXHAkSQ577RlZ6Wa7xmx0WaWqjQW7RQDJhPln3mhJWSO6DWFE/gODWrfnydqD
	 hwNHwWnr2Gc384u836IGx0NgoiJixH3I8udo9yeAHbtDIw8Yj9SgkiO0a9ZMnyfBnF
	 7qsCKIPU0KiMA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6AU2aYGs92992935
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 30 Nov 2026 10:36:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 10:36:33 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 30 Nov 2026 10:36:33 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Leonardo Montilla <leonardomo84@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: RE: [REGRESSION] rtw89: RTL8852BE-VT: Bluetooth A2DP link
 stalls/drops while Wi-Fi is on (v7.2 -> v7.3)
Thread-Topic: [REGRESSION] rtw89: RTL8852BE-VT: Bluetooth A2DP link
 stalls/drops while Wi-Fi is on (v7.2 -> v7.3)
Thread-Index: AQHdf0hUOe3x2RzyREy5Gmawr5yv6rdF5rFw
Date: Mon, 30 Nov 2026 02:36:33 +0000
Message-ID: <beb5ca62ddaf4c77866056ec8c344a36@realtek.com>
References: <CALOtkTaNHmqEPkVeTC-90Jr_1BDpN=BukR=09+dfYrmOQg-Vhw@mail.gmail.com>
In-Reply-To: <CALOtkTaNHmqEPkVeTC-90Jr_1BDpN=BukR=09+dfYrmOQg-Vhw@mail.gmail.com>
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

TGVvbmFyZG8gTW9udGlsbGEgPGxlb25hcmRvbW84NEBnbWFpbC5jb20+IHdyb3RlOg0KPiBIaSBQ
aW5nLUtlLA0KPiANCj4gU2luY2UgdXBncmFkaW5nIGZyb20gdjcuMiB0byB2Ny4zLCBCbHVldG9v
dGggYXVkaW8gb24gbXkgUlRMODg1MkJFLVZUDQo+IGNvbWJvIGNhcmQgc3RhbGxzIGFuZCBkaXNj
b25uZWN0cyB3aGVuZXZlciBXaS1GaSBpcyBlbmFibGVkLiBXaXRoIFdpLUZpDQo+IHR1cm5lZCBv
ZmYgKG5tY2xpIHJhZGlvIHdpZmkgb2ZmKSwgQmx1ZXRvb3RoIGlzIHN0YWJsZSBmb3IgMjArIG1p
bnV0ZXMuDQo+IE9uIHY3LjIsIEJsdWV0b290aCBpcyBzdGFibGUgd2l0aCBXaS1GaSBvbi4gQm90
aCB0aGUgV2ktRmkgYW5kIHRoZQ0KPiBCbHVldG9vdGggZmlybXdhcmUgYXJlIGlkZW50aWNhbCBv
biBib3RoIGtlcm5lbHMsIHNvIHRoaXMgbG9va3MgbGlrZSBhDQo+IGRyaXZlci1zaWRlIHJlZ3Jl
c3Npb24sIG1vc3QgbGlrZWx5IGluIEJULWNvZXhpc3RlbmNlLg0KDQpDb3VsZCB5b3UgdGVzdCB2
Ny40LXJjPyANCg0KQ291bGQgeW91IGJpc2VjdCB0aGUgY2F1c2UgYmV0d2VlbiB2Ny4yIGFuZCB2
Ny4zPw0KDQpbLi4uXQ0KDQo+IA0KPiBXaGF0IEkgdGVzdGVkIG9uIHY3LjMNCj4gLS0tLS0tLS0t
LS0tLS0tLS0tLS0tDQo+ICAgLSBXaS1GaSBvZmYgKG5tY2xpIHJhZGlvIHdpZmkgb2ZmKTogICBz
dGFibGUgZm9yIDIwKyBtaW4gLT4gRklYRUQNCj4gICAtIFdpLUZpIG9uLCA1IEdIejogICAgICAg
ICAgICAgICAgICAgIHN0aWxsIGZhaWxzDQo+ICAgLSBpdyBkZXYgd2xvMSBzZXQgcG93ZXJfc2F2
ZSBvZmY6ICAgICBzdGlsbCBmYWlscw0KPiAgIC0gcnR3ODlfY29yZS5kaXNhYmxlX3BzX21vZGU9
eQ0KPiAgICAgcnR3ODlfcGNpLmRpc2FibGVfYXNwbV9sMT15DQo+ICAgICBydHc4OV9wY2kuZGlz
YWJsZV9hc3BtX2wxc3M9eQ0KPiAgICAgKHZlcmlmaWVkIFkgaW4gL3N5cy9tb2R1bGUvKi9wYXJh
bWV0ZXJzKTogICBzdGlsbCBmYWlscw0KPiAgIC0gUENJZSBBU1BNIGlzIEJJT1MtY29udHJvbGxl
ZCAobm8gbGluay8qYXNwbSBpbiBzeXNmcyksIHNvIGl0IGNhbid0DQo+ICAgICBiZSBjaGFuZ2Vk
IGF0IHJ1bnRpbWUuDQo+IA0KPiBUaGUgRmVkb3JhIGtlcm5lbCBpcyBidWlsdCB3aXRob3V0IHJ0
dzg5IGRlYnVnZnMsIHNvIEkgY291bGRuJ3QgY2FwdHVyZQ0KPiBidGNfaW5mby4gSSdtIGhhcHB5
IHRvIGJ1aWxkIGEga2VybmVsIHdpdGggQ09ORklHX1JUVzg5X0RFQlVHRlM9eSBhbmQNCj4gc2Vu
ZCBidGNfaW5mbyBmcm9tIGJvdGgga2VybmVscywgdGVzdCBwYXRjaGVzLCBvciBiaXNlY3Qgd2l0
aGluDQo+IGRyaXZlcnMvbmV0L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvIGlmIHRoYXQgaGVscHMg
bmFycm93IGl0IGRvd24uDQoNClBsZWFzZSBjYXB0dXJlIGxvZyB2aWEgYnRjX2luZm8gd2l0aCBk
dW1wX2J0Yy5zaCBbMV0uDQoNClsxXSBodHRwczovL2dpdGh1Yi5jb20vcGtzaGloL3J0dy93aWtp
L1RoZS1SZWFsdGVrLVdpRmktZHJpdmVyLW5vdGVzIzQtYnQtY29leGlzdGVuY2UtcHJvYmxlbQ0K
DQpQaW5nLUtlDQoNCg0K
