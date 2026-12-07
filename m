Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627862;
	b=TNMKgMre8iKzyMpKuLAneRCxXlCOQ/6z1gVIRKCsjh79gAKrbHTlSaYcPoi+JTm0v3uE
	 LrhZB4zceLLePkTV87pcCP29qyugCsrLYUwDWTaczchziCnwy9yCLP/AfxtzOUZsKIoEE
	 w8wPdYCpakz2fRYyKZAMYOTiFcSK46MOPfiPxRE7INhVuz3sshtjjRe3doySxkIhvCz1C
	 4ZL+94BfN5hU32X65zC4iS4O3kZZ79k6Fo1sGBttuzgw5LMgqJLrp3gFC4MaQXx7MxdJ9
	 XqkXbC5ITLopAGiXuaRyLnEzx/IyvPA+RDhyMKoq+LtFD56imqVMSQx6cIZJYcyO2qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627862;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=C/zQgFn78pf4DeYs6s8zPJTXuIhAcOJyzeH+/1up5EI=;
	b=CK8wyXLbnp3dHfxrB/I0T829H3ncTyVo5aXzW2K2LJ+YAyxjvkBm8mYRaotTDxhDLLnU
	 1RKMegK34mqtqwvxzEuVouc5ldeR8b6Sp4YWeNkqzor/u7h8E9A13ju5yHFkkzbQVsZxo
	 kblZKcww/fY+/Y3D1HGrIGJ6Bn6LuMGlXuoa4qlvKHgARgc9SxrmaM7UgoJDOJnrxdLDt
	 qEB2AEmYkVglmsEEi9wfFmXYcE9M1l9VxpF8wxo6ZXRK3tSKomk8u6yZ0wqMP8oo0aKvT
	 t50u6d1YfGMnyoZbo0TA5BXLSI1YLLH1mfDAOrJeNVNdKG0dNKrvk8vFV2jDl6WjYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ANitzD4k;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EB4606A31D;
	Mon,  7 Dec 2026 07:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ANitzD4k
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B77HVAo8712946, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796627851; bh=C/zQgFn78pf4DeYs6s8zPJTXuIhAcOJyzeH+/1up5EI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ANitzD4k2PoBkc+m2H9+jnFgxk7k/JdNPvVkhbkzGk8iDeBVhyhdC5wcNE2uyhM8o
	 VY47q7CXvgHXUAA9qqcOmKPI186bxS5L/ioeBHaNcwpGu9T3IhFzJ+BHUQyP3+0BMq
	 bmc8qV+fhDwn7XdEetmwffNi7KF0GgF2Xi1Us/bO4t+b+1rovy5W+jYh/5Vu6Aj7yP
	 7mf2wWVFd/D/hRIt3NQcVJJU9Sigj2GlgTr8JgYrG+kVhd0HxJf6PvwRqS0pktawDM
	 7B3cohInCjcMfH0zZurKuOQHCciALV2IgE082AYICRxJk/daJgUUKwHaQylWu3zRNA
	 VXc40Aw7X38PQ==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B77HVAo8712946
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 15:17:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 15:17:31 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 15:17:31 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: "Berg, Benjamin" <benjamin.berg@intel.com>, "iacobcatalin@gmail.com"
	<iacobcatalin@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: RE: [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported
 on channel center frequency
Thread-Topic: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Thread-Index: AQHdg0YiRi09Q0o2r0CYfJon3+W7G7dLBDEAgABCQICAAOZBgP//8oyAgAUOXJA=
Date: Mon, 7 Dec 2026 07:17:31 +0000
Message-ID: <56cea3c7ecbf443893b4ba40d0afd6c9@realtek.com>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
	 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
	 <axHSkgKqLqbhSANJ@toolbx> <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <e618dce9c12c58ed3540cf22ec6b921f24d93557.camel@intel.com>
In-Reply-To: <e618dce9c12c58ed3540cf22ec6b921f24d93557.camel@intel.com>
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

QmVyZywgQmVuamFtaW4gPGJlbmphbWluLmJlcmdAaW50ZWwuY29tPiB3cm90ZToNCj4gSGksDQo+
IA0KPiBPbiBGcmksIDIwMjYtMTItMDQgYXQgMDI6NDkgKzAwMDAsIFBpbmctS2UgU2hpaCB3cm90
ZToNCj4gPiBDYXRhbGluIElhY29iIDxpYWNvYmNhdGFsaW5AZ21haWwuY29tPiB3cm90ZToNCj4g
PiA+IE9uIFRodSwgRGVjIDAzLCAyMDI2IGF0IDA1OjA0OjU4UE0gKzAwMDAsIEJlcmcsIEJlbmph
bWluIHdyb3RlOg0KPiA+ID4gPiBTbywgdGhlIGZpZWxkIGlzIGRvY3VtZW50ZWQgYXMNCj4gPiA+
ID4NCj4gPiA+ID4gICogQGZyZXE6IGZyZXF1ZW5jeSB0aGUgcmFkaW8gd2FzIHR1bmVkIHRvIHdo
ZW4gcmVjZWl2aW5nIHRoaXMgZnJhbWUsIGluIE1Ieg0KPiA+ID4gPiAgKiAgICBUaGlzIGZpZWxk
IG11c3QgYmUgc2V0IGZvciBtYW5hZ2VtZW50IGZyYW1lcywgYnV0IGlzbid0IHN0cmljdGx5IG5l
ZWRlZA0KPiA+ID4gPiAgKiAgICBmb3IgZGF0YSAob3RoZXIpIGZyYW1lcyAtIGZvciB0aG9zZSBp
dCBvbmx5IGFmZmVjdHMgcmFkaW90YXAgcmVwb3J0aW5nLg0KPiA+ID4gPg0KPiA+ID4gPiBhbmQg
SSBhbHdheXMgdGhvdWdodCB0aGF0IHRoaXMgd2FzIHN1cHBvc2VkIHRvIGJlIHRoZSBjb250cm9s
IGZyZXF1ZW5jeQ0KPiA+ID4gPiByYXRoZXIgdGhhbiB0aGUgY2hhbm5lbCBjZW50ZXIgZnJlcXVl
bmN5Lg0KPiA+ID4gPg0KPiA+ID4gPiBXb3VsZCBpdCBiZSBwb3NzaWJsZSB0byBjaGFuZ2UgdGhl
IHJlcG9ydGluZyBvbiB0aGUgZHJpdmVyIHNpZGUgdG8gc28NCj4gPiA+ID4gdGhhdCBldmVyeW9u
ZSBhZ3JlZXMgb24gdGhlIHNhbWUgZGVmaW5pdGlvbj8NCj4gPiA+DQo+ID4gPiBJIGxvb2tlZCB0
aHJvdWdoIHRoZSBydHcgY29kZSwgaXQgZG9lc24ndCBzZWVtIHRyaXZpYWwgdG8gbWUgYmVjYXVz
ZQ0KPiA+ID4gcGFydCBvZiBpdCBjb21lcyBmcm9tIGhhcmR3YXJlLCBlLmcuIHBoeV9wcGR1LT5j
aGFuX2luZGV4IGluDQo+ID4gPiBydHc4OTIyYV9maWxsX2ZyZXFfd2l0aF9wcGR1IGFuZCBzaW1p
bGFyIGNvZGUgZm9yIG90aGVyIFJlYWx0ZWsgbW9kZWxzDQo+ID4gPiBhbmQgSSBkb24ndCBrbm93
IGhvdyAibm9ybWFsaXplZCIgd2hhdCB0aGUgaGFyZHdhcmUgcmVwb3J0cyBpcy4gSSBleHBlY3QN
Cj4gPiA+IFBpbmctS2UgU2hpaCB3aWxsIGFuc3dlciBhcm91bmQgZmVhc2liaWxpdHkgb2YgZG9p
bmcgdGhpcyBmb3IgUmVhbHRlay4NCj4gPg0KPiA+IFVuZm9ydHVuYXRlbHkgdGhlIGhhcmR3YXJl
IHJlcG9ydCBpcyBjb250cm9sbGVkIGJ5IGZpcm13YXJlLiBJJ2QgYXNrDQo+ID4gZmlybXdhcmUg
dG8gY2hhbmdlIGZyb20gY2VudGVyIGNoYW5uZWwgdG8gcHJpbWFyeSBjaGFubmVsLiBIb3dldmVy
LA0KPiA+IGl0IHRha2VzIHNvbWUgdGltZSB0byBkZXZlbG9wIGFuZCBkZWxpdmVyIHRvIHVzZXJz
LiBDYW4gd2UgYXBwbHkNCj4gPiB0aGlzIHBhdGNoIGluIGFkdmFuY2U/DQo+IA0KPiBTbywgSSBj
b3VsZCBhbHNvIGltYWdpbmUgdHdvIGFwcHJvYWNoZXMgaW4gdGhlIGRyaXZlciByaWdodCBub3cu
DQo+IA0KPiBPbmUgd291bGQgYmUgdG8ganVzdCBub3QgcmVwb3J0IHRoZSBpbmZvcm1hdGlvbiBm
b3IgZGF0YSBmcmFtZXMuIFRoZQ0KPiBsaW5rX3N0YSB3aWxsIGJlIHNldCBhbmQgbWFjODAyMTEg
anVzdCBkb3VibGUgY2hlY2tzIHRoYXQgdGhlDQo+IGluZm9ybWF0aW9uIGlzIGNvbnNpc3RlbnQu
DQo+IA0KPiBUaGUgb3RoZXIgY291bGQgYmUgdG8gc2ltcGx5IHJld3JpdGUgaXQgaW4gdGhlIGRy
aXZlci4gVGhhdCBzaG91bGQgYmUNCj4gcHJldHR5IGVhc3kgdG8gZG8sIGF0IGxlYXN0IGlmIHdl
IGtub3cgdGhhdCB0aGUgZnJhbWUgd2FzIG5vdCByZWNlaXZlZA0KPiBkdXJpbmcgc29tZSBvZmYt
Y2hhbm5lbCBvcGVyYXRpb24uDQoNClRoYW5rcyBmb3IgdGhlIGhpbnRzLCB3aGljaCBJIHNlbnQg
Zm9sbG93aW5nIGEgcGF0Y2ggWzFdLiANCg0KVGhlIHJ0dzg5IHNob3VsZCByZXBvcnQgZnJlcXVl
bmN5IG9mIHByaW1hcnkgY2hhbm5lbCBmb3IgYWxsIGNoaXBzLA0KYW5kIHdlIGFyZSBwcmVwYXJp
bmcgbmV3IGZpcm13YXJlIHRvIGVsaW1pbmF0ZSB0aGUgZ2FwLiANCg0KQ2F0YWxpbiwgY291bGQg
eW91IGdpdmUgaXQgYSB0ZXN0Pw0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgt
d2lyZWxlc3MvMjAyNjEyMDcwNzEwMDYuNDU3NzgtMS1wa3NoaWhAcmVhbHRlay5jb20vVC8jdQ0K
DQo+IA0KPiBUaGF0IHNhaWQsIG9uZSBjb3VsZCByZWxheCB0aGUgY2hlY2suDQoNCk5vdCBzdXJl
IGlmIG90aGVyIGRyaXZlcnMgaGF2ZSBzaW1pbGFyIHByb2JsZW1zLi4uIA0KDQpQaW5nLUtlDQoN
Cg0K
