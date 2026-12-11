Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948999;
	b=ZYvr061KqI89kXhxPYxKlK2kWbBMhRxqIiI8SG0VlaalYPxXfIdCQiYkh50zRs6t6K7A
	 9/UBj9fNkvWfz2OojFd/zzhFQrQqOAnikQmkcUaPIUz6C+ddMg/tie5ojdwFxlScYSCSb
	 HN2RVyhQ6g9T1kOM7QfoBc7u6FFSHV2ulKz6DDFyT8c6KWhRQn9skQV9PH0g/BmbbOgaX
	 GoaXHpvVmhl5CO9aVBLCK0oLyBB33FXR90uhjxKe4kaR66OOfqsigu2TmR8mWd95n5YrF
	 zvogRsND0cdsjrVOUMvAJ0ki/TNYDutL/53JZaydu/ttuLf2F0DRdtyAWs61rIiDFdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948999;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=eFkcGiKoLS0au/2Ika7qRZwy2NsmoLfGLPkbDVxqi6Y=;
	b=iqIem8y7WpgkatI3QN+INMHgZC+Z4WJMC9tit/co7nuvyK3DpbxeQbri0rd1+J2VxTG1
	 uH733G0GOVgVH9WQnTsv1MIs8tA22yAm5oKCGj6U3bGf2tzTUmBI5dmnymH5ysEtMbA0n
	 Mu1WzvZXKFTHQKRuoK/f/UF3PqVXBp4PoRNPg6LqFy4jurKqsM/c5dBmN8rC/IrEJpW2D
	 h9KihMqsLUhHQDEvrfUckyl2B9rx4rosEc6T78kYErFRwp89U6kihlaF+npXe8hIam5J7
	 JvoCojYXcvJsNYHl65hgEWuNkouNMunswT2CEm8XnhIcFkG+jCntNDPWT8XI9rJucGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=u2et8acb;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C9606A31A;
	Fri, 11 Dec 2026 00:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=u2et8acb
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BB0TtIX24088484, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796948995; bh=eFkcGiKoLS0au/2Ika7qRZwy2NsmoLfGLPkbDVxqi6Y=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=u2et8acbDLKByy0O/iwkgXZnEYLNEZw3c/YZwwvYTtmVokEDrP0d3e7J0g+ojjZcg
	 3pFyZptHU6k+2haBJONn0lZIHWf4CNEzm1G0KFAtLfoV+QKJgGt4eACfPTwtVU+GDc
	 0rBd0dU8sPFBEAm2cNyeL6o2XQ53/+3uGSdSxbdaISBqsjPDia/Z6ZV65slJ7CK+/r
	 6f1bmqhTEHwzcVCd4jy5Ewp7UYL/O9WYDnl5xaidSk4Ryjt5nXPEFQrFEvb8QqQKTL
	 rQEiDPIRfK0BEZjzVcjXwxIXhgtaxs5r8EHAzve3W9OSmfWHISkKhjcVEVpUgUoHHH
	 AZV+i2YU5azGg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BB0TtIX24088484
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 11 Dec 2026 08:29:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:29:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 08:29:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Fri, 11 Dec 2026 08:29:55 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: TilumaYoikua <1156520991@qq.com>, linux-wireless
	<linux-wireless@vger.kernel.org>
CC: regressions <regressions@lists.linux.dev>, linux-kernel
	<linux-kernel@vger.kernel.org>
Subject: RE: [REGRESSION] wifi: rtw89: RTL8852CE rate stuck at 6Mbps and
 firmware PS failure on 7.3.7
Thread-Topic: [REGRESSION] wifi: rtw89: RTL8852CE rate stuck at 6Mbps and
 firmware PS failure on 7.3.7
Thread-Index: AQHdiJMFN4GlrJ1C4Ui0LWjCQuasurdW+9Ag
Date: Fri, 11 Dec 2026 00:29:55 +0000
Message-ID: <27e63000d7bd4a3381a3b116268a3cc7@realtek.com>
References: <tencent_362295FA19684BCF565EEF6EE0596F6D3C05@qq.com>
In-Reply-To: <tencent_362295FA19684BCF565EEF6EE0596F6D3C05@qq.com>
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

VGlsdW1hWW9pa3VhIDwxMTU2NTIwOTkxQHFxLmNvbT4gd3JvdGU6DQo+IFsgODQ1LjAwNTc1MF0g
cnR3ODlfODg1MmNlIDAwMDA6NjI6MDAuMDogU0VSIGNhdGNoZXMgZXJyb3I6IDB4NDAwMA0KPiBb
IDg0NS4xMDM0MDVdIHJ0dzg5Xzg4NTJjZSAwMDAwOjYyOjAwLjA6IGZpcm13YXJlIGZhaWxlZCB0
byBhY2sgZm9yIGxlYXZpbmcgcHMgbW9kZQ0KPiBbIDg0NS4xMDM0MDhdIHJ0dzg5Xzg4NTJjZSAw
MDAwOjYyOjAwLjA6IFNFUiBjYXRjaGVzIGVycm9yOiAweDQwMDANCj4gWyA4NDUuMTIwNDM2XSBy
dHc4OV84ODUyY2UgMDAwMDo2MjowMC4wOiBjMmggcmVnIHRpbWVvdXQNCj4gWyA4NDUuMTc5MTA3
XSBydHc4OV84ODUyY2UgMDAwMDo2MjowMC4wOiBydHc4OTogZmFpbGVkIHRvIGxlYXZlIGxwcyBz
dGF0ZQ0KDQpJIHRoaW5rIHRoZSBjYXVzZSBpcyBmaXJtd2FyZSB2MC4yNy4xMzguMS4gVGhlIG5l
dyBmaXJtd2FyZSB2MC4yNy4xMzguMyANCmlzIFsxXS4gSSB3aWxsIHNlbmQgaXQgdG8gbGludXgt
ZmlybXdhcmUgc29vbi4NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVs
ZXNzLzZhZDVhMmNlZWIyODQxMTE4MThhZjZjMTY2ZDQ2NGViQHJlYWx0ZWsuY29tLw0KDQpQaW5n
LUtlDQoNCg0KDQo=
