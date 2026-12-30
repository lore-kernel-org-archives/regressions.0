Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654380;
	b=kWe50FFZYOA3J6mpj4tbqQMGdil9zmpuGRgKD0/NlPaX4dcrGtrSzSY+WQLwhiAcoOvS
	 uJfRvils52kKOV/d+G7PLVD/DQfqFWnVrKIx7NfkKXQSrqocpBspf6lx7KEyqtxxf79M/
	 cxAynJNjiteE2Ycsk/oTPFd9CiQJ83v7fO8Nks/eEk33DK8/FR2M95jKKLue9j7hUCCQj
	 irsutPTlk+Vu8axF3BbZbtagoHUPuUZ6qVliAF/cFdVmLbqRLTX3eOJlI97Y3Byy5BDAM
	 Fpjyc14VFQTZQ4uLoFbzUb8UNeRodJ86kMzdZP9Azt5SdwxmyOYiN1l4is4IUYoTf3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654380;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aIY3yspzlX4IVdHCYYSP2/QRlLRxaVYdgmjx59eAUUw=;
	b=uAFa8nWWUfGxfwqV5y8jXZ145P6g2/q4U9zZ3D5qFvkAJkMm86cqxH0pqQyqlkQog36A
	 QoR07VvUS1WQ+Flw8moFjgun5RIQzYgN3Kt1cPhSWfLetLGw+9M4teq+eI7HvmKIrfyXU
	 x7Pg0HEQfP6cRMF5I1dl7/+6Q6zwO1fQ1YVbPwPx1foGEQUu2hTmb8OXm1ViGtSVH19hy
	 oj6vtoCDOipEnosVDWfmyKlRGHOFovGywD9w7bozu3T0vYD526TQPdsRzmxg4ej4FU59g
	 9dWJOysI0LcfSM+nf7Z6knRrUhxxMSeyXw/e21cgWISrazCz/BXkZ7MeK/+8ZPEpnhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=nSa4XjeV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.13
Received: from GVZP280CU018.outbound.protection.outlook.com (mail-swedencentralazolkn19011013.outbound.protection.outlook.com [52.103.35.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E517606A683
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 18:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E517606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=nSa4XjeV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v38Hi8kGiodAn1O1/DsepvjWrfxp1GD10RcILWnTJgoHRRMsywWHAw67rY56K2SRyji1GKL5YaE2Lfm8shpZUZ4K7pTQybFm5Hrb9k+utYNdMyErMxXg61D2cGNd/wViDilKAa6vpy2Qgp80cnHiYoSqGQOUUGll+/V8jgsIEE4EgzA35xBf6KmayMQCt3/WXHkO087LQN/bGrilN1NBCxh0Sgnw8L75tOZRvUY5glNTP3OCzJYqhTV2WmrI9h6Hiu5A2MEIvSXEzKKEWCKjCBVPc6Xl8psm5fx8LuhCoDw07xBOtB5cWja5t+TgH8q2nN8mdpbXVqDJbv0/wns8Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aIY3yspzlX4IVdHCYYSP2/QRlLRxaVYdgmjx59eAUUw=;
 b=ZjBr9AFYb2TFOyLa7roIM27aLiAq6GdAlDmNAxMHZ9DqV5KEB7byycuA7jg2UetqrZrHVpOvSAM5R7D8+pU8reA0uTWUfL6aE5k52KNBDRhKRw13Vo7UNLRmCAn+yTpx+nXi6pvvpKT2dzwZRzOGQ4mbHV1/r7tB1+CSt0EvXy6t+bF6zqrCqprSQivHQ8BzddULqn3zpj5haXaQeFiDY3YSXtE7kkeo9LGg3Bs3EKRI7ZNirCrTDsNSRmQoM9IwhlKvADbC9+RgELuYWnJeTo79pD6CWhB1lzZNqE0niW7QMc67yV9QmJlUpLG0P1BTth78iSLjuuxAeTbmMXIWHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aIY3yspzlX4IVdHCYYSP2/QRlLRxaVYdgmjx59eAUUw=;
 b=nSa4XjeV9fk4eeikNlP1DcIMYheOb1Nv10/z5CS/1WwYPhqn56CNe5Z7O8knN+sAjnbB1fOYtbwfyaFa5gXTOPgIYquYGGdJlC6g+1m4x3axsG1Qncpzvi+OL47aCaqJE5Lxrx24jcggKQfG0jUW0XVx/YJ0JyMs7OM0LRTcGQb6ICKjwDdOw5A6i8EeKelpqSzWah4guRRDV9wj+5qOBIlfR9s9o70ujZgaBx9dC8RclOIVfVLUThGE7km/NRihH4s1HJlNhc513VNg9xJvsqS7z5y0lcVTU8JHTghEosG5RcjnTB0phmKSMwqsdIZgMeYz41UXcapFuzsq6r6GsA==
Received: from GVYP280MB0479.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:1a::20)
 by GVZP280MB0822.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:f4::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 18:12:56 +0000
Received: from GVYP280MB0479.SWEP280.PROD.OUTLOOK.COM
 ([fe80::2e49:1440:dddc:9560]) by GVYP280MB0479.SWEP280.PROD.OUTLOOK.COM
 ([fe80::2e49:1440:dddc:9560%4]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 18:12:56 +0000
From: Geoffroy Destrebecq <geoffroydestrebecq@live.com>
To: JB Tsai <jb.tsai@mediatek.com>
CC: Sean Wang <sean.wang@mediatek.com>, Ryder Lee <ryder.lee@mediatek.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-firmware@kernel.org" <linux-firmware@kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject:
Thread-Index: AQHdmIllsAI9XmTONEe4OlrP1Q5xgA==
Date: Wed, 30 Dec 2026 18:12:56 +0000
Message-ID: <QfNB3JRKW5LRrLSI.4460@live.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: GVYP280MB0479:EE_|GVZP280MB0822:EE_
x-ms-office365-filtering-correlation-id: a64d3799-7466-4862-5a74-08df66a08786
x-ms-exchange-slblob-mailprops:
 bHQ38DpbEWCyI6jAQxstdxgywVhfORYIfXz9NFFyr9p1JT4nwnGrLVjRpO3IrNUNL6Ybir1oGwjUPdk5m7xB2rOIUVhiViKUYYkt894GjTh8hsW801Vun8hYmBaxSXEM+NIdTeG5sCF546g2wN8V62XLo3gk20rB5sL7J2MlY5+UdwYsPYPHyHXIf59fQFaLVriFhRXVvBnTLltVS4e6uSgTNSdfHEl8OGTp7ecmjbFgdLlc1/bFrB+Vs/AnMHG8LhEqnVUzrxdxSkFVG0kWotF/A7JSBkZXmpV2A9QnoNwIU/C17AyokdSjOXfZHTtb/nWNXHBh/QRiZax7NP2nI/EbMPDnmoV+VnFqJU0l0AqUcITscIk9/B4tWyjzr16NciCw6tvx2zUskrwcDOjEKWxGoloatXAQc6tmQ5rPk8NwktMQyQOa9z8Fh4Ng51D0CQ6pVHL5IKbx0a+hyY/0BQqqgy0Wtfr7DEFwJViPrqfRV37Vr7TekiClff3/jRp5vD8QbyVKTy0Q/zfTNBZn8znM2BtT6VrDDy2abibqIIEQHpidgRE1zkRd56WfnuXv817uY5Ao8MWf+4R5SFpwKL/PjAvXmuemWtpOSenKbEGQklsvx+6seKUVEYtwQXKh/zvIR3rrLg/Su+EA++yaGtxpxM/5HBtQvP5KNguBQNAPRtgDQTdNaQ==
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|261223233016899003|39105399006|38102599003|8062599012|37011999003|15080799012|24021099003|31061999003|20031999006|25010399006|4140399003|10035399007|440099028|3412199025|4302099013|102099032|40105399003|1602099012;
x-microsoft-antispam-message-info:
 =?utf-8?B?T3ZjOWhmMDBkWVJ6dURSNW1QaGVVNng2UXlrdWt0YkRiQm5NVUxneWxPb1NU?=
 =?utf-8?B?Wk94MUl6enNlOGRRSGZ6SkNIU0g0dXpsNk9McE1jY1NLNi9VOVlCNHVDSWxS?=
 =?utf-8?B?cmZmTU5uR08wbFZVdC9ReTJlQXM5RDF5bEpzYTVRdmwwTFhQalpZWEJpcnlO?=
 =?utf-8?B?SFdyd3NKcG95bjQ3cGl2Ykc1ZHp0UUpMYVI2SlcyVEpLSHRrdkp0emwwWFVD?=
 =?utf-8?B?cDRVc2RTRjk0ZUs0VTBRQkFBMzdTL2paRzhwRzZBeGhWK2hNNmVTcWI0U3Ns?=
 =?utf-8?B?TnE2RFVTd2ptTnFOUngyNnJkU05VUFJVTWwxRGdyL25aZlZtUENMWVdyQmxE?=
 =?utf-8?B?Zk00VDhqbUlOWHpjbWlrK0hVUWMvelNoZnZRU1g3ZkM3eDl0Z3RkQzV4ZkQ0?=
 =?utf-8?B?czJ4NHdDb2YzNFRtUHFkVm5DcWp0MVF3U2Fqak9qOHVPQkdrQm9aMXo3VFhu?=
 =?utf-8?B?SzZ0K2ZjNmdnTVhGR0lsMWZ4YzVacTkvYXFvU3FYTHRkemFWK0twNmFDbjBV?=
 =?utf-8?B?bm9RS29tODN0NXBxTUE1TDB3NHNydVZXSnVTWXZPaXpMQ0ovNlZNZ1FMcUph?=
 =?utf-8?B?aXpQOGZQSWc3ek1CNWVSMkFBYi9jVkduWWxBRm9MVDducGt3OHBNOUNldWly?=
 =?utf-8?B?dkE4Y3pzclBKQnRpV2FWR216b3oxN2QyTTJTRHc4eVNOdS8vYkZJOGh2cmxt?=
 =?utf-8?B?eW9kQ2dhY0NlVG5KT2xjbUZyWVVjbFh3MDZoeVcrSzlCdU5lMUNhenphc3RJ?=
 =?utf-8?B?SGhVcy9QMmZvcStkT0lrdVVEbFhZTVFnejd4Zi9VVFNhRFJvUHhUZUFkWE03?=
 =?utf-8?B?Q01wKytIMXVEQmZQRWpvNDl2eHE1V0xEOUZTTVRSaWhNZ2xoZG4wOUIwanlM?=
 =?utf-8?B?T0VXS0p4eHdjclRvd2hvRHowZEdzYXU4amorU0NmMFpneFduaGZnaFVMaEJp?=
 =?utf-8?B?b2tKYllrNHRyMERJSEU2aVY2dnBIckxwM1UyQlZHS3RGVVYxVTJIYnpGeHZI?=
 =?utf-8?B?and6eER2RDE5aWFQWUtFbkEza1hLSHg1NTNRMUZISWV5QWZGZmtHZ0l4Qk9Y?=
 =?utf-8?B?OGRMV25xTTFIMVh1LzdqQ0VXK3BLcW5VSUQ1dGFZeGtSNUlNVkVRRjZYL2tx?=
 =?utf-8?B?T1hwNSsvRnpWci9kOWQ1WGRqUlFRemNqSVk5Qm5hUDM1RjhzK2ZvcjdoVWhl?=
 =?utf-8?B?Mm1abncwWXA5Q3dGc1F0WFdMaXhLUFhXRElQOVowUHlQaEYvVm9QSmgwSmVZ?=
 =?utf-8?B?aDBBNFJZNzdQNG01a003eHNFZVRwclBYWGNQTVNTRk1nZkFYcTFSb2QyWUU2?=
 =?utf-8?B?QVVMQ3UyUU10R3ZLOC9mVW0rRWV6ek1peUJaSi9zVkNPRVhTQlpFWG1sSU1q?=
 =?utf-8?B?SE9nMEZoNWJ1K2oweFVRZCtVdkVyQU12NmxmNE8vVXVubWQ3YTBOWFpoUDIx?=
 =?utf-8?B?d3FieUNuUWd3bTBmbFRzbExUNDQvdmpjQkEyVTRBPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bXZreERwRGFOT0hIYW5lZi9sN1VjMytxUW5rbzFORC9jSnpUV1o5VHcwMkNK?=
 =?utf-8?B?K0N1N1piOWJYcklQMWtoVGlGdTNzSHl1eEh3L051WnRTRFl3bmN2TjQ1c1M5?=
 =?utf-8?B?NVJiekJJZ0pUZnk1WjlkdE9OcXBrNXNJTFJRbzQxc2FrczhhQy9VWTdQakpw?=
 =?utf-8?B?MG5PSXJxM1ZxWWVvNDhTczdWZFQ4Y3NCcitCTDBsZTNuK3NOSUFqOU1Kc0dW?=
 =?utf-8?B?RUlIV28wMmNEUGFDY0RWanlYN2RsRW5hTFZWMUppbUFueEVGNzI3aVhRenBm?=
 =?utf-8?B?R2QvNTVPZC9XdVFFeENEWC9XUTdIa3dWa1gzTmU0NFZQMjYzbWxMZHJveWVJ?=
 =?utf-8?B?eVdZY2ZDbE1La2ZwblFEKzdEc0FjMjZMMWNOSW5DeERZT3hNZ3hhdzZFRGw4?=
 =?utf-8?B?a3k3bVI1R2NmbzNvYWJPekZYcVRYcFVXK3dqSFE1SENGZnkwejVlUlVYamtO?=
 =?utf-8?B?WEVSRktBelNiOFArQldSNytpTXk0bnlyeEpHWjAyTUtXdldtOXBhcEZXSFQx?=
 =?utf-8?B?Vi9jVnUrdUk1SEsrdHo1VXNsanhEM0VtRUVqL1FZVnpPV1VxMk1JVG0rWXVs?=
 =?utf-8?B?ZWJyQlUrWUQ0Z1dVYkJxMTBFOHpOU2FDcy9nREFFVEhZS3hrM3ZTTEVpUnRn?=
 =?utf-8?B?MTV6Y28zclhjUnlLWWR0b1YvSUdHcTRPSFRqVm5IVFpXeGhhODdFQlhkZWhF?=
 =?utf-8?B?NHo0U2d5VzdEQWRGcFN4aDAzMUwyMVo0MTZkS29ITVJuYzdRSWUvMmEyWFFZ?=
 =?utf-8?B?eTRqR3dTN2JNczltcndnZkpUaUNZWi9aalUxdmtzbDlaK3NEc0F4M2ZvVlda?=
 =?utf-8?B?NHdPMEdIOCs5MzBISHhSRUFiR1YrSDB3S0VxL20xM3hXR0p3N3o2aUh6Ti8v?=
 =?utf-8?B?Ti8xRzdDbTFDbGxBeUJtcUNuTDY2OHVRbmxsZHg5Vmx3MkR3N2RVMGlYUTR3?=
 =?utf-8?B?KzVoWkVCT1Q1UUNkazJPdmRobWZ4amw5bEVyUDdlY25rWkFkV0pkQXhVSUU2?=
 =?utf-8?B?cjhZRmRoY0NYOTl3U002RmczZloxRFJhTHZWMHY3TWtMUkovQ0pRRnVpT1l5?=
 =?utf-8?B?SzR6Q2owTjhFeld5TmF6a1ZPZXh2UmZNdlpTZ1A1ZWUwZ0xZVUR0STEvS3Zh?=
 =?utf-8?B?bGhZYmdoeDVuVHpFZWs4UGJBbkYwbVF3NytHMVdSRE1ud2txL1MyWXNSaUVC?=
 =?utf-8?B?Y0JHKzVMVjF5S2lYQWZLU1Vra1hsZmJ2Y1ZUVHpyTE1jWTN4bGErOUNrL1Zy?=
 =?utf-8?B?RGdtU0lBOVAzeGp3T2t0ZjhHeTRXeU5KTTFhRFE5RnlSVXlFQmxOcjc2YjJF?=
 =?utf-8?B?eFJSMW5JUjJGYVNpYUVyd1hyMVRYU1A1Sk9hT2xUalN2dVlGKzlBWmttc3JB?=
 =?utf-8?B?TDY0VWNITDZvWlU0NXV2U2tXajRJSWR3cmFkWmVVWkZSczkyQ080UkxaQVV3?=
 =?utf-8?B?amxzZjlrVlV3R2dLb0c2L1NMNHRrM0xldnNpelJxR3dkb3BibDRnUUtibllS?=
 =?utf-8?B?VFdqdXFaejFPOHhRaUlTbUNBYkJOa2JxeGMzR3VHQ2k5dDU1QTdFc1VucHNY?=
 =?utf-8?B?VXFYQkRUdXl1WFNFQjN1ckdIUS9VWVV2L2drWm5yMUxId29ZemxYb0xMeWo5?=
 =?utf-8?B?Tmhoc0E2ZllqclNpQ1lkazJYc3BjL3Bqc1oyTVRBcXV6dnVtMU5yZTNubC8z?=
 =?utf-8?B?YXRTZnltODlWRWhKKzF1S2FwbDM4WkJ5Tm9RVDBVTTBlZUNTYnJHd1ZHdVg0?=
 =?utf-8?B?ZHZnbUhlM2pLSDlUemV3d2E2bTdjdjJLdGhHUk52TlV3UHJjWnFETGtYTk5a?=
 =?utf-8?B?RFVPUVJkVjJkaHZ5N0V0U2ZLNW5vajhuWXJlc1AxMFFvb0pKRUhkSzNhVHJo?=
 =?utf-8?Q?rhuMlFZbwOwyK?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <74C72CB7AD027846A8E2A5E4CDF4D55A@SWEP280.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-10872.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GVYP280MB0479.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: a64d3799-7466-4862-5a74-08df66a08786
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 18:12:56.3950
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVZP280MB0822

SGksDQoNClRoZSBNVDc5MjUgV2lGaSBmaXJtd2FyZSBhZGRlZCB0byBsaW51eC1maXJtd2FyZSBv
biAyMDI2LTEyLTAxIChjb21taXQgMTUxMTA1NTY1MzFiLCBXTSBidWlsZCAyMDI2MTEyNjExMzEw
MikgY3V0cyBkb3dubG9hZCBzcGVlZCB0byBhYm91dCA1MCBNYml0L3Mgb24gbXkgbGFwdG9wLiBX
aXRoIHRoZSBwcmV2aW91cyBvbmUgKGNvbW1pdCA1YTNmNjI1ZjJlOWQsIFdNIGJ1aWxkIDIwMjYx
MDE2MjMzMDI5KSB0aGUgc2FtZSBsaW5rIHJlYWNoZXMgYWJvdXQgMTMwIE1iaXQvcywgY2xvc2Ug
dG8gdGhlIGxpbWl0IG9mIG15IDE1MCBNYml0L3MgaW50ZXJuZXQgbGluZS4NCg0KU2V0dXANCkxh
cHRvcDogICAgTGVub3ZvIElkZWFQYWQgUHJvIDUgMTZBR1AxMQ0KQ2FyZDogICAgICBNVDc5MjUg
UENJZSBbMTRjMzo3OTI1XSwgZHJpdmVyIG10NzkyNWUNCktlcm5lbDogICAgNy40LjAgKE5peE9T
KQ0KUm91dGVyOiAgICA4MDIuMTFhYywgc3VwcGxpZWQgYnkgbXkgaW50ZXJuZXQgcHJvdmlkZXIN
CjUgR0h6OiAgICAgNTI2MCBNSHosIDgwIE1IeiB3aWRlLCAtNTAgdG8gLTUzIGRCbSwgcnggbW9z
dGx5IDg2Ni43IE1CaXQvcyBWSFQtTUNTIDkgTlNTIDINCjIuNCBHSHo6ICAgMjQ2MiBNSHosIC00
OCB0byAtNTEgZEJtLCByeCAxMDQgdG8gMTMwIE1CaXQvcw0KDQpJIGNoYW5nZWQgb25seSB0aGUg
dHdvIFdpRmkgZmlsZXMgKFdJRklfTVQ3OTI1X1BBVENIX01DVV8xXzFfaGRyLmJpbiBhbmQgV0lG
SV9SQU1fQ09ERV9NVDc5MjVfMV8xLmJpbiksIHRocm91Z2ggZmlybXdhcmVfY2xhc3MucGF0aCwg
YW5kIHJlbG9hZGVkIG10NzkyNWUgYmVmb3JlIGVhY2ggdGVzdC4gVGhlIGJ1aWxkIHdhcyBjaGVj
a2VkIGluIGRtZXNnIGV2ZXJ5IHRpbWUuIEVhY2ggZmlndXJlIGlzIG9uZSBkb3dubG9hZCBvZiA3
NSBNQiBvdmVyIHRocmVlIGNvbm5lY3Rpb25zLCBpbiBNYml0L3MuDQoNCldNIGJ1aWxkICAgICAg
ICAgNSBHSHogICAgICAgICAgICAgICAgICAgICAgICAgIDIuNCBHSHoNCjIwMjYwNjA1MTg0ODA1
ICAgMTM3IDExMSAxMzEgMTMxIDEzMyAxMzcgICAgICAgIDY3IDY3DQoyMDI2MDgxMzExMzExOCAg
IDEzNCAxMDMgICAgICAgICAgICAgICAgICAgICAgICA2OSA2Nw0KMjAyNjEwMTYyMzMwMjkgICAx
MjYgMTM0ICAgICAgICAgICAgICAgICAgICAgICAgNzggNzcNCjIwMjYxMTI2MTEzMTAyICAgNTAg
NTUgNDggNDkgNTAgNTUgICAgICAgICAgICAgIDE3IDE5DQoNCk9uZSBjb25uZWN0aW9uIG9yIHNp
eCBnaXZlIHRoZSBzYW1lIHNwZWVkLiBBIHBob25lIG9uIHRoZSBzYW1lIFdpRmkgcmVhY2hlcyAx
NDEgTWJpdC9zLiBXaXRoIDIwMjYxMTI2MTEzMTAyLCB0aGVzZSBjaGFuZ2VkIG5vdGhpbmc6DQoN
Ci0gcmVsb2FkaW5nIHRoZSBkcml2ZXINCi0gdHVybmluZyBXaUZpIHBvd2VyIHNhdmluZyBvZmYN
Ci0gdHVybmluZyBQQ0llIEFTUE0gTDEgb2ZmDQotIFRoZXJlIHdhcyBubyBwYWNrZXQgbG9zcyB0
byB0aGUgcm91dGVyICgyNSBwaW5ncywgMS4yIHRvIDUuOSBtcykuDQotIA0KVHdvIG90aGVyIHJl
cG9ydHMgb24gdGhpcyBjYXJkJ3MgcmVjZW50IGZpcm13YXJlIG1heSBiZSByZWxhdGVkOg0KLSAN
Ci0gaHR0cHM6Ly9naXRsYWIuY29tL2tlcm5lbC1maXJtd2FyZS9saW51eC1maXJtd2FyZS8tL21l
cmdlX3JlcXVlc3RzLzE0NDggc2F5cyAyMDI2MTAxNjIzMzAyOSBhbmQgMjAyNjExMjYxMTMxMDIg
YnJlYWsgdHJhbnNtaXQgb24gNy4zLjUgdG8gNy4zLjcuIEkgZG9uJ3Qgc2VlIHRoYXQgaGVyZSB3
aXRoIDIwMjYxMDE2MjMzMDI5IG9uIDcuNC4wLCA1IEdIejogMzM4OSByZXRyaWVzIGFuZCAwIGZh
aWxlZCBpbiAyNDIzNCBwYWNrZXRzIHNlbnQsIGF0IDc4MC4wIE1CaXQvcyBWSFQtTUNTIDkgTlNT
IDIuIEkgaGF2ZSBubyA2IEdIeiBuZXR3b3JrIHRvIHRlc3QuDQotIGh0dHBzOi8vZ2l0aHViLmNv
bS9vcGVud3J0L210NzYvaXNzdWVzLzExMjggc2F5cyAyMDI2MDgxMzExMzExOCBsb3NlcyBwYWNr
ZXRzIGF0IHdlYWsgc2lnbmFsLiBJdCBpcyBmYXN0IGhlcmUsIGF0IGEgc3Ryb25nIHNpZ25hbC4N
Ci0gDQpJIGNhbiB0ZXN0IG90aGVyIGZpcm13YXJlIGJ1aWxkcyBvciBzZW5kIGxvZ3MuDQpDbGF1
ZGUsIHRoZSBBSSBhc3Npc3RhbnQsIGhlbHBlZCBkZXNpZ24gdGhlIHRlc3RzIGFuZCB3cml0ZSB0
aGlzIHJlcG9ydC4gSSByYW4gdGhlIHRlc3RzIG9uIG15IGxhcHRvcC4NCi0gDQpSZWdhcmRzLA0K
R2VvZmZyb3k=
