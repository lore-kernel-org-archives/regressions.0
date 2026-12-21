Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825075;
	b=I6cC8BJtNsrIntnbnunm83ZPQC40PMfvJPaOJm/rjS5aQxZB3NwssFq2sBn0Li3iqnne
	 R41+NTdIzgvplVLu84AAIaaYLiJt1AqiMPY/wlRsg4ciQGrXWTDKcxHStQWDOc5IhIdFL
	 gA5Vr/FNDEmAUeRYU27wzU1e4VaSycnngf4ZRuJumKcxAH89OIabqD+YmK1s1QxiXXg1F
	 kGvQIDxj6V4UjFrGbC2eQK5IxDekmPyp2ORJv2ESbVvkfRZasKurxuZr0Rcdf4S0e4Khf
	 NY3tw+Ei3A+tIB2VOUcspn+eqfHSozmiA5sOkzV7dwdJwO6joIDv/e87c2ZwBvDYTVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825075;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4M2quUp+9H1hAiHMHj0eMG3UjOwCbaZpEyrSykkATak=;
	b=dVqh4EkwJYLCo+g/+G64jVz2OMPy3HRxxFCKIdC68nBUdfTp7ffaU9uZdp9cmx1w0d/x
	 yI8CJsnMroevTFVCkunJYP3Mii6JDRo/Tzx3HTZwpfKEbSNNbVKBjivy0fFrZ299wUwns
	 KpfNU7M/tl8yv8S8ZXjpG7irKp6/OUQn1rW8/W6Rw/G97UH3qeEwVnah64Ytr0nuVc6VV
	 d0kHOQD94PjZKSNxt72Zxw/2n3ObWfzBWmb3wQ40vWuVX3S2tUOXyhJxgqOtLdrW518b5
	 ulH7aBm0IGWg+ClLtVvOlhDVssCUVmXPDUgzJNK+rIrmhNuwLFg7AK9immRq+t36ybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lErODhdt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655DC606A31A;
	Mon, 21 Dec 2026 03:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=lErODhdt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL3p9tT5325167, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797825069; bh=4M2quUp+9H1hAiHMHj0eMG3UjOwCbaZpEyrSykkATak=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=lErODhdtWLw1d5UCIcyY9xuA8cYTuXXWy3k9X5kX+WYJkzS4Y31Mp+qGAfc8UPpca
	 TDPzzMTlqKtspnfeg1kfN9D93erO+En1pD85jpY+I3Wi0wmlmEyrRWra3oNSgWF0Z9
	 y/y2rxhV5d6g9pU3cZU3Tg5sg7SRn7KcXfDuJvqWpOS220rMJoDHYqQXySgaEzxJN1
	 5Fw74U5omZ5XGAEv7yp4hEwXoidcrfTIKOx9hUf1VdKqTEYhk0mdHNAIwVEKBuYzoE
	 1tOK0lOAqLfbU3PsH+JNmNt2NbCsJH1n4EJ3TpZHVIMPvKoTYO6QMd60+hqpngUWf9
	 u96MCDPJn2axg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL3p9tT5325167
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 11:51:09 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 11:51:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 11:51:08 +0800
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
Thread-Index: AQHdjnRmLJZonKM2uUCenwUeBWLhA7diGArAgABcsQCABEwecP//iduAgACSaIA=
Date: Mon, 21 Dec 2026 03:51:08 +0000
Message-ID: <7fc4ca28d3244d2aa399262565f4b674@realtek.com>
References: <38ee62aa-a3d6-4fe2-9645-4ca904207b5f@gmail.com>
 <b259e31df5644450840b49be5ca03fbc@realtek.com>
 <927457f2-2f45-437f-8f1c-73c5436d1be2@gmail.com>
 <8c5ba139f3fb46c1a8fa4915186bef88@realtek.com>
 <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
In-Reply-To: <0dc764cf-92f7-4093-9bf6-b063ab4193e4@gmail.com>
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

RnJlZHJpayBTw7ZkZXJzdHLDtm0gPHRpcml0aGVuQGdtYWlsLmNvbT4gd3JvdGU6DQo+IE9uIE1v
biwgMjEgRGVjIDIwMjYgMDI6MDE6NTggKzAwMDAsIFBpbmctS2UgU2hpaCB3cm90ZToNCj4gPiBQ
bGVhc2UgZGVsZXRlIFNFVF9JRUVFODAyMTFfUEVSTV9BRERSIGFuZCB0cnkgYWdhaW4sIGxpa2Ug
YmVsb3cuDQo+ID4NCj4gPiAtICAgICAgIFNFVF9JRUVFODAyMTFfUEVSTV9BRERSKGh3LCBlZnVz
ZS0+YWRkcik7DQo+ID4gICAgICAgICBydHc4OV9jb3JlX3NldHVwX21hY19hZGRkcmVzc2VzKHJ0
d2RldiwgZWZ1c2UtPmFkZHIpOw0KPiANCj4gVGhhbmtzLCBJIHRlc3RlZCB0aGF0IGV4YWN0IGNo
YW5nZSBvbiB2YW5pbGxhIHY3LjQtcmM3IChSVEw4ODUyQUUsDQo+IHRhaW50PTAsIG9uIGJhdHRl
cnkgd2l0aCBXaS1GaSBwb3dlciBzYXZlIG9uKS4gVGhyZWUgZmluZGluZ3M6DQo+IA0KPiAxLiBJ
dCBsb2FkcyBjbGVhbmx5IHdpdGhvdXQgdGhlIHdpcGh5X3JlZ2lzdGVyKCkgV0FSTl9PTiBhbmQg
cmVnaXN0ZXJzDQo+ICAgIDMgYWRkcmVzc2VzIChlMjp4eDp4eDp4eDp4eDpmZiwgZTA6eHg6eHg6
eHg6eHg6ZmYsIGFuZA0KPiAgICBlNjp4eDp4eDp4eDp4eDpmZikuDQoNCk15IHBhdGNoIGlzIGp1
c3QgYSBkcmFmdC4gVGhlIGUwOnh4Onh4Onh4Onh4Onh4IHdpbGwgYmUgdGhlIGZpcnN0IG9uZQ0K
ZmluYWxseS4gDQoNClsuLi5dDQoNCj4gT24gU3VuLCAyMCBEZWMgMjAyNiAwMjozMTowMiArMDAw
MCwgUGluZy1LZSBTaGloIHdyb3RlOg0KPiA+IElmIFAyUC1kZXZpY2UgaXNuJ3QgY3JlYXRlZCBk
dXJpbmcgdGhpcyB3aW5kb3csIGJ1dCBhZnRlciB3bHAyczAgZ2V0cw0KPiA+IGNvbm5lY3RlZCwg
d291bGQgaXQgd29yaz8NCj4gDQo+IFllcy4gRGVsZXRpbmcgUDJQLWRldmljZSBhbmQgY3JlYXRp
bmcvc3RhcnRpbmcgYSBuZXcgb25lIHZpYSBpdyBhZnRlcg0KPiB3bHAyczAgaXMgY29ubmVjdGVk
IGdpdmVzIFAyUC1kZXZpY2UgdGhlIHNlY29uZCBNQUMsIGFuZCBoYXJkd2FyZQ0KPiBkZWNyeXB0
aW9uIGFuZCBSWCByYXRlcyB3b3JrIG5vcm1hbGx5ICh2ZXJpZmllZCBib3RoIHdpdGggeW91cg0K
PiBuby1TRVRfSUVFRTgwMjExX1BFUk1fQUREUiBwYXRjaCBhbmQgd2l0aCB0aGUgY29yZS5jIHBh
cnQgYmVsb3cgb24NCj4gc3RvY2sgbWFjODAyMTEpLg0KDQpJZiB5b3UgdW5jaGVjayB0aGUgInJh
bmRvbSBNQUMiIGluIHlvdXIgZmlyc3Qgc3RlcCAiTmV0d29ya01hbmFnZXIgc2V0cw0KYSByYW5k
b20gTUFDIG9uIHdscDJzMCB3aGlsZSBzY2FubmluZyIsIGlzIGl0IHN0aWxsIGNvbGxpZGU/IA0K
DQo+IA0KPiA+IEl0IG1lYW5zIHRoYXQgd2xwMnMwICsgUDJQIHdpbGwgYmUgZmluZSBpZiB0aGV5
IHVzZSBkaWZmZXJlbnQgTUFDIGFkZHJlc3NlcywNCj4gPiByaWdodD8NCj4gDQo+IFllcy4gV2hl
bmV2ZXIgd2xwMnMwIGFuZCBQMlAtZGV2aWNlIGhhdmUgZGlmZmVyZW50IE1BQyBhZGRyZXNzZXMs
DQo+IGhhcmR3YXJlIGRlY3J5cHRpb24gYW5kIFJYIHJhdGVzIHN0YXkgbm9ybWFsLCBldmVuIGFm
dGVyIGJvdW5jaW5nDQo+IHdscDJzMCBkb3duL3VwIHB1dHMgUDJQLWRldmljZSBpbiBzbG90IDAg
YWhlYWQgb2Ygd2xwMnMwLg0KPiANCj4gSSBhbSBjdXJyZW50bHkgcnVubmluZyB0aGUgZGlmZiBi
ZWxvdyBvbiB0b3Agb2YgdjcuNC1yYzcgKHRvZ2V0aGVyIHdpdGgNCj4geW91ciBjb3JlLmggcGF0
Y2ggZnJvbSB0aGUgb3RoZXIgdGhyZWFkLCB0YWludD0wLCBiYXR0ZXJ5IHdpdGggV2ktRmkNCj4g
cG93ZXIgc2F2ZSBvbikuIFdpdGggYm90aCBhcHBsaWVkLCBmcmVzaCBsb2FkLCB3cGFfc3VwcGxp
Y2FudCByZXN0YXJ0LA0KPiBhaXJwbGFuZSBtb2RlLCBsaW5rIGJvdW5jZSwgc2NhbnMsIGFuZCBz
dXNwZW5kL3Jlc3VtZSBhbGwgd29yayBjbGVhbmx5DQo+ICgwLzEwMCBnYXRld2F5IHBpbmdzIGR1
cmluZyBzY2FucyB1bnBhdGNoZWQgdnMgOTgtMTAwLzEwMCB3aXRoIGJvdGgNCj4gYXBwbGllZCku
IEkgZG8gbm90IGtub3cgbWFjODAyMTEgd2VsbCBlbm91Z2ggdG8ganVkZ2UgdGhlIGlmYWNlLmMN
Cj4gY2hhbmdlLCBzbyBJIGFtIG9ubHkgc2hhcmluZyB3aGF0IHdvcmtlZCBsb2NhbGx5IChJIGRp
ZCBub3QgdGVzdCBXaS1GaQ0KPiBEaXJlY3QgdHJhZmZpYyBvciBNTE8pLg0KDQpUaGFua3MgZm9y
IHRoZSByZWZlcmVuY2UuIA0KDQoNCg==
