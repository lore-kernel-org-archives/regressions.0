Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733875;
	b=G5JqclRHt61I/wuuvUi6VK8ByCdfTC+wTIFbjSK1i6qDqHTO6+iq5ytQkqq5upBk3lAE
	 AH1Wc06zKl3+7gSJRvMf/LgNAzIe7pqbqnlB4+5ViRZgiGkMlqV3+Trk6xRDaBI4BOKwP
	 oeM/uqaF0ZfmrY68sN3Ne8fRzBrVJu9qOJGMsWYfi1D3+ZUzx/pyWPAtIo9FclRTTtYo6
	 6/odAKb0hL+eKRsGjbRfMrlakGpQFN3L0EGS7OldH8d5B92tda4k8bGUkPDUAJTQ8I5Et
	 fGOWGAe7P301YmVBZWgHDPwP/+AND9VQYi5wqxIAKSZ5mW9qplV/ECKZ7PmfMAcBK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733875;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KCmX786FMGxEszq1tWmwiLJde+GSV9+xB+IYB0IRglo=;
	b=FluIR3mVNQQWAFBKMVL7lJ3AVmsEbeMAC5H5UxYx3jIVyvAbpQWyYWRC1y35hIVJtsc6
	 +qpzNqd2vXj/RNs6BQt9XwyT5VQXjue6ZlYbtCMZysFYihlLOSzsAO0GJHX7Vr9qwZzT3
	 rP3VBbI1qx0xAZQ64cX2ReISJY+7KFcoRFVyPOS0yUx1ifANEroTFPGCAGpPeuCNY1E2D
	 /SMYLzFf+WWiNuV7tUQmRNw+mQoxrd8vXCquNP90+Zjcwh+teY0TX5JVNq/YkkCtmUywR
	 v4K2Avpt+6NCXDb+dBvd6GiS6i1gL0Hg12RL4CRpdzkxnFgePNm05eTNtjOIHa9noZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kHTF+Eq4;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EC2606A31A;
	Sun, 20 Dec 2026 02:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=kHTF+Eq4
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BK2V2lsC3754703, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797733862; bh=KCmX786FMGxEszq1tWmwiLJde+GSV9+xB+IYB0IRglo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=kHTF+Eq4F21DBtSR1ynxBjsTNKIn7jRmzhm8MgMGkbyoXDXLL08Mu1rNCNvfX0QxF
	 nOE8qOOxIOQFfOWZ21ISimUxHFVXDBPAvOQG9iF+yT4H12SMV+HoOd1G244XyXUw71
	 ZxTa3x4Hd0FzY2dHLJZXwnOO+zAdub3AuL6dMqYq9Blm7BjzlJxqW9mH/97EgsS37s
	 O42f0NhIlcfoiQKQe05r0ko1wr86yZXKN6HWue9xisF/WbYvlengOFS2TP06YzV6xT
	 9MKEMbpFa88vWLC2HivqVFFZYIDEXZxg8MYUtBwA+cs/LUHHrSqD/1YG3/UfqP6KDS
	 +iAS8S4dHYISg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BK2V2lsC3754703
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 10:31:02 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 10:31:03 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 10:31:02 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Sun, 20 Dec 2026 10:31:02 +0800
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
Thread-Index: AQHdjnRmLJZonKM2uUCenwUeBWLhA7diGArAgABcsQCAAsFKcA==
Date: Sun, 20 Dec 2026 02:31:02 +0000
Message-ID: <ae29ec249f46401387b47182a083af36@realtek.com>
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
cGVybWFuZW50IE1BQy4NCg0KSWYgUDJQLWRldmljZSBpc24ndCBjcmVhdGVkIGR1cmluZyB0aGlz
IHdpbmRvdywgYnV0IGFmdGVyIHdscDJzMCBnZXRzDQpjb25uZWN0ZWQsIHdvdWxkIGl0IHdvcms/
DQoNCj4gLSBPbiBjb25uZWN0LCBOZXR3b3JrTWFuYWdlciByZXNldHMgd2xwMnMwIGJhY2sgdG8g
aXRzIHBlcm1hbmVudCBNQUMsDQo+ICAgc28gYm90aCBpbnRlcmZhY2VzIHNoYXJlIHRoZSBzYW1l
IE1BQyBhZ2FpbiBhbmQgdGhlIHNhbWUgc3ltcHRvbXMNCj4gICByZW1haW4gKEFERFJfQ0FNIHNs
b3QgMCBzaGFkb3dpbmcsIGh3X3JhdGU9MHgwLCBTVyBkZWNyeXB0IGZhbGxiYWNrKS4NCj4gDQo+
IEFzIGEgbG9jYWwgdGVzdCBvbiB0b3Agb2YgdGhhdCwgYWxzbyBjaGVja2luZyBkZXYtPnBlcm1f
YWRkciBpbg0KPiBtYWM4MDIxMSdzIGllZWU4MDIxMV9hc3NpZ25fcGVybV9hZGRyKCkga2VwdCB3
bHAyczAgYW5kIFAyUC1kZXZpY2Ugb24NCj4gc2VwYXJhdGUgTUFDcyBhbmQgcmVzdG9yZWQgaGFy
ZHdhcmUgZGVjcnlwdGlvbiBhbmQgUlggcmF0ZXMgKHRlc3RlZA0KPiBhY3Jvc3MgcmVjb25uZWN0
cyBhbmQgc3VzcGVuZCkuDQoNCkl0IG1lYW5zIHRoYXQgd2xwMnMwICsgUDJQIHdpbGwgYmUgZmlu
ZSBpZiB0aGV5IHVzZSBkaWZmZXJlbnQgTUFDIGFkZHJlc3NlcywNCnJpZ2h0Pw0KDQoNCg==
