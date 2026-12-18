Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562461;
	b=v/wWvmmaEe1ACcwdvfYZHt4PbSqjpRbN51E4PYnoTd6eqzkJSDPglDd/MFyFTvolg4rj
	 xeM9VcUi1xp1EgiR7cFsjWFBFf+RJeN11IAjfVJovCpnSd5K7N6ybmMBLjt0t6F/pt1Fh
	 KBdIaMzce0rLUyfGhs2S+6Eub1B1nx4I2RQevn2bn3qwY2CDsLSDNhlRvfn3r6sJjKoia
	 oBuOtXf0/RkXJlPttHWMBpDy9rACJ7TcsMvYlesRoSVnYT/5ZmfpuNOF8O8OFS3XgBaMm
	 MJvTsW+8eOQzej70AAXERYtfsHC+AkPy6HyA4nGKP56xOfxaLhPtW9XHWweftiDKPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562461;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=nqHo3ykRN2hCQuC670fhnSNt4pB0qkqs293K/KbymC4=;
	b=oGPobjEdHtuxPVMH11kQF9vvXVNGV4l3e/ncP4hBL8ZeNLn4SZfi2uFnL8WXKToa4QAy
	 ZME1ZkP3FfKxii/PLo5vlJop+9muH6yG3/iiNbcJZP0yY7QrmQPDnGniwEs4qvofH9MsK
	 ZAoUE//8wnmU2UJU0CklbDOG8LsER2VM8Lb0/yO+kR7mit579U43JSk61CoRlDoaa9ZIZ
	 SfbLdLMpblV19B+c1peGv9lyGG6kVDvWO6lBwZK4hCCLd+fRr54XVvNyGnyCup9Hk6Pau
	 0CICAV5WwbsJ4OmJF5jnAWklDeqaVrkz6o0NocKgyEBqLILVleIxLxPT36wfde4SOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sSohzDrv;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA5B606A31D;
	Fri, 18 Dec 2026 02:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sSohzDrv
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI2sFL112150125, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797562455; bh=nqHo3ykRN2hCQuC670fhnSNt4pB0qkqs293K/KbymC4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sSohzDrvNtmmEaazElyHSYH/045hMR6CyK/jpLN2L0/jhOteotS+Wacz8jcbrBXDX
	 iYehtnqjQA2HffkiStbBCvZLEXIe9kVO01U2R26NQoGgg4CU0ssxU2J9Ti/Kk13l0E
	 IE/1Ftj4X7NwgVJN57UcI+EmYxxhAx0/zqWADXfj20ToU5t+IhtPHIDlxuY3GbfaYu
	 tJXJU5LeZv2q1VRf7Qlx3WS2ExXSndR3mKlQmlXiU7W0TySsgbgTIhlMuyN4bryk9e
	 hnEesTnZGdm/maDnOTZCVlkH0KRzzs+3zAxepsXONx7Nd0/mBJZmZwhAwDw0iVVngp
	 nZmMux7Cc1rYQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI2sFL112150125
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:54:15 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:54:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:54:15 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Fri, 18 Dec 2026 10:54:15 +0800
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
Thread-Index: AQHdjnRmLJZonKM2uUCenwUeBWLhA7diGArA
Date: Fri, 18 Dec 2026 02:54:15 +0000
Message-ID: <b259e31df5644450840b49be5ca03fbc@realtek.com>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
In-Reply-To: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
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

RnJlZHJpayBTw7ZkZXJzdHLDtm0gPHRpcml0aGVuQGdtYWlsLmNvbT4gd3JvdGU6DQo+IEkgb25s
eSBoYXZlIFJUTDg4NTJBRSBoYXJkd2FyZSBhbmQgZGlkIG5vdCB0ZXN0IFdpLUZpIERpcmVjdCBw
ZWVyDQo+IHRyYWZmaWMgb3IgV2ktRmkgNyBNTE8uIEhhcHB5IHRvIHRlc3QgYW55IHBhdGNoIG9y
IHN1Z2dlc3Rpb24gb24gdGhpcw0KPiBsYXB0b3AuDQoNClBsZWFzZSBoZWxwIHRvIHRlc3QgaWYg
dGhlIGNoYW5nZSBiZWxvdyBjYW4gaGVscC4NCg0KUGluZy1LZQ0KDQotLS0NCg0KLS0tIGEvZHJp
dmVycy9uZXQvd2lyZWxlc3MvcmVhbHRlay9ydHc4OS9jb3JlLmMNCisrKyBiL2RyaXZlcnMvbmV0
L3dpcmVsZXNzL3JlYWx0ZWsvcnR3ODkvY29yZS5jDQpAQCAtNzU3OCw2ICs3NTc4LDI4IEBAIHZv
aWQgcnR3ODlfY2hpcF9jZmdfdHhwd3JfdWxfdGJfb2Zmc2V0KHN0cnVjdCBydHc4OV9kZXYgKnJ0
d2RldiwNCiAgICAgICAgICAgICAgICBjaGlwLT5vcHMtPnNldF90eHB3cl91bF90Yl9vZmZzZXQo
cnR3ZGV2LCAwLCBydHd2aWZfbGluay0+bWFjX2lkeCk7DQogfQ0KDQorc3RhdGljIHZvaWQgcnR3
ODlfY29yZV9zZXR1cF9tYWNfYWRkZHJlc3NlcyhzdHJ1Y3QgcnR3ODlfZGV2ICpydHdkZXYsIHU4
ICphZGRyKQ0KK3sNCisgICAgICAgdTE2IG5fYWRkcmVzc2VzID0gUlRXODlfTUFYX0lOVEVSRkFD
RV9OVU07DQorICAgICAgIHN0cnVjdCBpZWVlODAyMTFfaHcgKmh3ID0gcnR3ZGV2LT5odzsNCisg
ICAgICAgc3RydWN0IG1hY19hZGRyZXNzICphZGRyZXNzZXM7DQorICAgICAgIGludCBpOw0KKw0K
KyAgICAgICBhZGRyZXNzZXMgPSBkZXZtX2ttYWxsb2Nfb2JqcyhydHdkZXYtPmRldiwgKmFkZHJl
c3Nlcywgbl9hZGRyZXNzZXMpOw0KKyAgICAgICBpZiAoIWFkZHJlc3NlcykNCisgICAgICAgICAg
ICAgICByZXR1cm47DQorDQorICAgICAgIGZvciAoaSA9IDA7IGkgPCBuX2FkZHJlc3NlczsgaSsr
KSB7DQorICAgICAgICAgICAgICAgZXRoZXJfYWRkcl9jb3B5KGFkZHJlc3Nlc1tpXS5hZGRyLCBh
ZGRyKTsNCisNCisgICAgICAgICAgICAgICBhZGRyZXNzZXNbaV0uYWRkclswXSB8PSAweDI7IC8q
IExvY2FsIEFkbWluaXN0ZXJlZCBBZGRyZXNzIGJpdCAqLw0KKyAgICAgICAgICAgICAgIGFkZHJl
c3Nlc1tpXS5hZGRyWzBdIF49IGkgPDwgMTsNCisgICAgICAgfQ0KKw0KKyAgICAgICBody0+d2lw
aHktPm5fYWRkcmVzc2VzID0gbl9hZGRyZXNzZXM7DQorICAgICAgIGh3LT53aXBoeS0+YWRkcmVz
c2VzID0gYWRkcmVzc2VzOw0KK30NCisNCiBzdGF0aWMgaW50IHJ0dzg5X2NvcmVfcmVnaXN0ZXJf
aHcoc3RydWN0IHJ0dzg5X2RldiAqcnR3ZGV2KQ0KIHsNCiAgICAgICAgY29uc3Qgc3RydWN0IHJ0
dzg5X2NoaXBfaW5mbyAqY2hpcCA9IHJ0d2Rldi0+Y2hpcDsNCkBAIC03NTk3LDYgKzc2MTksNyBA
QCBzdGF0aWMgaW50IHJ0dzg5X2NvcmVfcmVnaXN0ZXJfaHcoc3RydWN0IHJ0dzg5X2RldiAqcnR3
ZGV2KQ0KICAgICAgICBody0+Y2hhbmN0eF9kYXRhX3NpemUgPSBzaXplb2Yoc3RydWN0IHJ0dzg5
X2NoYW5jdHhfY2ZnKTsNCg0KICAgICAgICBTRVRfSUVFRTgwMjExX1BFUk1fQUREUihodywgZWZ1
c2UtPmFkZHIpOw0KKyAgICAgICBydHc4OV9jb3JlX3NldHVwX21hY19hZGRkcmVzc2VzKHJ0d2Rl
diwgZWZ1c2UtPmFkZHIpOw0KDQogICAgICAgIGh3LT5leHRyYV90eF9oZWFkcm9vbSA9IHR4X2hl
YWRyb29tOw0KICAgICAgICBody0+cXVldWVzID0gSUVFRTgwMjExX05VTV9BQ1M7DQoNCg0KDQoN
Cg==
