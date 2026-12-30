Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798662449;
	b=BTFvByGr1yMhd1xqoz+aMJfx5RsL8+G13/ytjn7c5GaLjyxVZ0XlnoE0tUo1evzNfPUB
	 tFz7yeBKsLivENJS2Ay/eFEr8Tq6CL8paS9uhd7oz+NhjqXD/wp2DS+PtdAWx9AH810/8
	 MEFoLqmPQArekAHv3DhUDiuNt8PrVMvEtCZabQwyoQj0a8+X6k4n+kqPJtUn+S8FLXZMB
	 fnlas5UvSk4Dfd4Jaa7KpyJaagq/vePfreW1wNHsonehQdtC1gvAvjRCUKeCeb2oIDJbo
	 kwaD1G++8PojB36S3rSrXoVF0ZekqUfM/Xrffjn6ouUJSxJyux2Cbvwvo266CmTiUSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662449;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=1Rgl5a2CxmjK+gZXDAM8JFvQEz/wridnPPiVF/HIVlY=;
	b=Eyh7+x4WpM9I0adPeZhrhXfd4XV7T405p3ef19hPLFGaMcBKp45bOzqhrbU/KPW93e7T
	 w4gaaDLcVR5vVzF/tWjQCuYWXlwfVcy/TnW9iIbmH2arsh2ZhsnKSzS78S4z3KcRV5f6Z
	 Sc91ZCya9E7P3uRer4COIJR+sFrzS15ingdmVv/tNwZQLZjiZOow1BV0VH+0pHIc0OxC9
	 kBpDFu99xS7ynHw/m/7yoQAErmXL/nmzykf9+GO7caizYzukhgKFuoinhK3T2tNqYj/r5
	 AyTJ0XP27uO5BpM7jaydAoMty6ouOAvZur5KBg2pQE1f1wWBYpXF+Ctu6WYmhTD0Qjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=q6SZsjfX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.83
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013083.outbound.protection.outlook.com [52.103.35.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21DA606A685
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 20:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21DA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=q6SZsjfX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EdbIsy3Zewft7UVKofQO+NQNazpTjsZIIeeoeRkwJxpxeaBgO+hTot5YfdIQwWBTDnnHxZ0Mc8DZWwKlrhxZUgUI2fWoufVpfJFl4nV6lCnd87/KbJj4Sod6BT4BAuzoM5Pm6YQ1C0LjaiQxpnl4Ak77gGhZAFLWpIxjCd59U6acIityjcGyT15xuwyWnCQRvuzu1LWSpWgBKj5Zx5IvtsxG7h1TSCI+Jv7+ZsuS5BWXyDUBtLs8SE3i65lWsSpzDBRcCB6G77ek/GADmS/wTryV88wufa5IOSDWujyKe8+YUo3LBns/kZNJqFUPlPUAV1Oq0vaynr4JPY6k+SHJKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Rgl5a2CxmjK+gZXDAM8JFvQEz/wridnPPiVF/HIVlY=;
 b=mesik/PP5eb8SDkB3Roa/e6RvZOYAwzDRIu3yyign7LPPdZcuTqmPmYPH6WWZpD3vc23EhLGW8ysaQv19PDqfrJXpHVX1Ht76Wrg2Eg5vcPoDGSaMG4E46qfuvOra+62eq7QBUKfZdqm+RQ7phdhhHFySqzp/JwdTfBY9pvCy8XvXGd+gqemdGmqBSIdUu3G9q8w02/b9Z/4VgLeFyht3PGFjhbv/HjACMF/MPuGwUkvIoXWPVa3Jc3XpqkPxDUwMeipxy1aHQqONl3n+XhCHvier1uuBIdw89p1LCv3DnuyYuRsreBx32HEG+iK/tlhEyMv2B4LpJ/cxksZBAdK0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Rgl5a2CxmjK+gZXDAM8JFvQEz/wridnPPiVF/HIVlY=;
 b=q6SZsjfXQXIGztG10VuW9uhZ1bvV+1lFTyFJLWRfoywQ/cOjujRAlT9v4C9QMYlKsWgMf5M5Ig4YBKMAGhljV5UkF6HjHpCJl/E4/mJindicYxkjl+CZBRaeFCspyUOkZpxVNhrQqMAn8oLJIaSrpp5NZzJz1avDn62lX1FUL6HJapv57tdqvHPzH/5TsfCq+IzrWwrolbOwdB9oKjirxxyJj9yUDjLWxGjoLd3XoAjNWI6QBrg6k7FYaDVTa4YF03s8wfZzh22FRtvDVWjMnXv2nzx8dGLoZjWmgKVt+xu0skPUTWRiK/S8iE+7lm5jc7DQncYhRDvQkgMz2AxaEQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2311.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 30 Dec 2026
 20:27:24 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 20:27:24 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Thread-Topic: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Thread-Index: AQHdlSaSa3mOkk6MYE2c2/hiRZXqmA==
Date: Wed, 30 Dec 2026 20:27:24 +0000
Message-ID:
 <DU4P194MB29719ABE1203E817F160DC9FA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
 <20261229144606.38012a6a@kernel.org> <20261230071835.2855e6bb@kernel.org>
In-Reply-To: <20261230071835.2855e6bb@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2311:EE_
x-ms-publictraffictype: Email
client-request-id: 2a484572-772a-4cdb-a95a-ef56236526ad
request-id: 04c981f3-8769-480b-7bf4-08df66b35045
x-ms-office365-filtering-correlation-id: 04c981f3-8769-480b-7bf4-08df66b35045
x-microsoft-antispam:
 BCL:0;ARA:14566002|8060799015|31061999003|38102599003|51005399006|55001999006|25010399006|37011999003|24021099003|15080799012|24121999003|25031999004|8062599012|22091999003|19110799012|261223233016899003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?b2JNN3h3MnEvYXZZYk5RTHlsVGs0b2RYV2YxYVNnSTBEZjFSNnFadnVqc1Fm?=
 =?utf-8?B?R2xjQklVOUV2YlNHZFRtTXkzVzBDZ0JDOWZsUVlseXh2MnRqZFlzWWZNN3JY?=
 =?utf-8?B?TmJzeFhuQXp5MXN4ZHI4T0NKMkwxRGxjMDZKaTg0cDhvVkxMY3Q4KzJHSjF1?=
 =?utf-8?B?djhuR2xnaTdjY1p5ZUF2cC9La0JaRFBOWHpOVVFIcmV4RnZmVUZPTE5WRTFp?=
 =?utf-8?B?SnVaSkU5bnJHMUJiOFNlOE4vTHhyOXQrTUFyTVFrejBLZkpLY2hjeFN1MUcz?=
 =?utf-8?B?bEFUc3lubFJsZ3pleUQ5YTczdUN2VnM5Sm1xZGxMQ2pzY01FQk5KUW1keWw0?=
 =?utf-8?B?RE9tbjRnMnBGYnV1WE9IZ0hqQkJMRVQ1UC9mRzdFQ2ptdFVwL2pCazNxVXBW?=
 =?utf-8?B?NFp2V3BYUkVlVytlTFFidElqVGpVSktWc2pDY0g2eFR5WEllemtUVi9xaTl1?=
 =?utf-8?B?M2IybDJLbEY3V3lINjNoeVVsMjV2clp4Ni9RMTk5czA3VmhnOTFreWJlVGFa?=
 =?utf-8?B?SUZPL2dTTFFmdVRWNGQvaWIvS3d0YnZnbzZRblhlQUdxN0doWHlHc3ozMUgy?=
 =?utf-8?B?Tk5lSGJoZEVEdTFVWnhCVnRyWlJCU2VRbXRVdzViOWxwcGFGbGpsYlUxOEty?=
 =?utf-8?B?Y0tSeThiN0psYzhUMlpBY0JpTHpQODN2NVd3bUQ0YVBaRE9MaVE0elMxSHZO?=
 =?utf-8?B?bm5mOEExNUd0Nkw2QmN3ZDRkSmVYQmc1R2FIcldQUUpWRDB2blU3cEg1TTNO?=
 =?utf-8?B?eGhpbWcwVGVHb3BrcTN4K3JaYS9IS2xkUytPbXM4d2ZiZ3ZXS0xHS3I1dGor?=
 =?utf-8?B?RnF6eFNTcFd6V3M5M2ZJTTRScHgydnppbVZCb2wwOUM5TStsNXJnejQzR2Qy?=
 =?utf-8?B?QTVaSFUvZXFhang1QjVwcUFZMGpDYWtXaUNJSFhHaUJiV21WVTlmd1RVNkUz?=
 =?utf-8?B?ZWY3RmlZTGNoQkU0Ump1NDhHd1VETUtLS0xkTitXelAxalRQbVd5SC9COHdQ?=
 =?utf-8?B?RkVDN2NnSEFPOEdvOVIxWklkZm90NW1QQlBxMXd0YTFXNkpzUStaODVTZXgw?=
 =?utf-8?B?TWFkR3NUTUoxRGgyWmJER2hOa3BQaTRjUG5hZ2JMQnVJVVVnN2o4T2Y5TTV5?=
 =?utf-8?B?QVJ6MHE3LzFLZDZ4UFBFZm5NNEIxaXFSdCsxQlpjOE1ZbFpwQ2FhLzdJVm9a?=
 =?utf-8?B?SEx0ODJ0dDlGVEhHTm1wM1grUHFCM3pZdzFhd1hlMi9IOFlYYmR5aFlnK0xZ?=
 =?utf-8?B?UUpLUzJiT0pmSjdmMXRxcG1YTDZpYUxheHRjdVBvL0lJT2hJUUFYWUZVdHha?=
 =?utf-8?B?VlJhNEtveW90V3BmQ1RjUndKc1pFRXIxN2RGa08rUkM0dWtzQVZjajdRUFli?=
 =?utf-8?B?MWg3YXNGcTdOdENVR2VLeHFJazR1ckhnNm5wNnlhYmFOOGs1VHVGNW9EM213?=
 =?utf-8?B?Tng4LzhJb2dXVzhra3RHYUJUaVUwNUdZYTV6Q3l5VFQ4azRsQjdqeVJQZWd0?=
 =?utf-8?Q?xZiA7Mm5t7xiDLHNmbVuB1gGTHS?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MmZlTSsvRzZlR0M0RDRGNnF3OXh5MWtLZGJPU0pJb2o3NXd6Vm9hOXA5L0Z3?=
 =?utf-8?B?L0tXVjB5eTZRaE4xZmtwWVMwQm85OGJ0RUgxTEl0aXE2Um5OeFYwVmc1WTdF?=
 =?utf-8?B?VVlEbUl0SFBwYU5YWkg4cW94SnZYNUhOK3JWOWFrb0xvblVDQ0poaENkWmJi?=
 =?utf-8?B?NXBpVmNhUzQrRHF4YXFFbTN3WUZrNXRXNXJIMC9tdmpIazIyV04rQlFtWGxy?=
 =?utf-8?B?RHpjeVIwUXY5bnN5bHQ2bnlaZlk2R2c3UTB1ZnlEcGViVElEb0dqQWEyZ3pp?=
 =?utf-8?B?YkJXSHZnb1N4ajBhWXplRUV5ejREU0hXSkpTWU9WaEtkZjgwSzQraHMxWSto?=
 =?utf-8?B?SHBaVEx4Wnhjc2ptc2docWQ3d1J5cXRtWU9xVlVUMmh2N2EwaWVidnZZNjkv?=
 =?utf-8?B?QkRvR3ArVGt3Vyt4Y3BjQUViNy9uTWxaaTlwOFUzS1JVV3VVRWVMeWcxWUFO?=
 =?utf-8?B?MFJKaHBxYUg1T24ranBZWUFobjdsdnpPWHA2dG5BSmlIdzRmZXA5aER5SGdt?=
 =?utf-8?B?Q0VjNm4xR29FTjBzNU91MGNOVVh4alhQY2xKWnUycmtxNW5rS3JSNmtsTkdC?=
 =?utf-8?B?Y2NPTHhoeUZVZWhUQVBYNk55RzZKbjlnYzVsYjBmakxkOHBuMjNEcmJoY2cw?=
 =?utf-8?B?M1hIZDFjdkNQMHlmeHhpUWZUcVpYZHVpUEpiRWJRYjEzS0g1elcvcVV2NEFk?=
 =?utf-8?B?dmdBZUJ1QzI5cUpyM3pUT1FhcG1sYUpGYVFPa1ViOXRPeEk4UFNHTWFxR0g1?=
 =?utf-8?B?ay9sdkxUZHRrVlFCejlVWXV4dXNTalMyTVY5NzZwQWN5K3RUdkxnMmo5UVVh?=
 =?utf-8?B?MjVmUkkyblNMMVh3ZWhvWTU1RW9FYkFuVDkrNFh6MmJMaHRRWlNHZE4yYXJY?=
 =?utf-8?B?THBPcnRGL2MzVHlyaVg4dnVtaVIycGx6eFpGTFI1ZGN6eDZQeExveFk3TFZ1?=
 =?utf-8?B?RTM4eHArR1NLNnNPMlU1MGlsSVdGcW0wSzVJcHVLMWhGOEhvNW5FWmdpV2cz?=
 =?utf-8?B?WGFybHJpUllSRmIrck5OVEVZWklqOWs0RWFhNE1NWTJ0WGVhdTFrdTJEU2tr?=
 =?utf-8?B?ZXpYY1pVdzNmMWkzY2dka0s5UTNzd2hCNmNPMXJSdWtESGU3YkFMbjZnMW9h?=
 =?utf-8?B?N2kxUEYwalRyQ0paVjc1TFVSWGtybWVDZ1Ribm94TGUyUGlma3U4NElFVjFY?=
 =?utf-8?B?cHJsVUZGcnptcGNnVFpDYytxeDkxUUZvVzJwTE9EaGJONjk2SjBDbWZsMUFV?=
 =?utf-8?B?L1ViVC9aY3FrRWcyUG5KOUpsRWpxd2N1bm1MK2gyeTQrd21JcDNHN0w3QVhG?=
 =?utf-8?B?eDhVbUZJWStDVTZDRzhvTnQ1eWZYYnBrbERRZ3FsNGlrV2p0bjJXTlU1TDVk?=
 =?utf-8?B?a2l0T2Uzd0t6bXpmSzVtOTlCSnpUMjViVlh1RHIwa3N3dnd2VEdVcjU1aGZY?=
 =?utf-8?B?M0U0YXhadWpSbGp5RmJBbHZBb24rOFIxZUZmWW1Bd1o3bHpxTytEYi9ad0M5?=
 =?utf-8?B?UDEvdGJYY1dNcjM1dFI1Q010Q1NwaTdzTVJRL2FWdW04czhQL09rcElLTzBv?=
 =?utf-8?B?RlRZSlludmlybzhLKzd5RERObkt1TEpyZHlVd0pOck1MR01mRmozTWd5QmVW?=
 =?utf-8?B?ZEozU2w1ejAzTXpISDNOOTFxd0IwY1kzdHhQMkVxMktReDlqNnpnbmhSeFhl?=
 =?utf-8?B?MWljbVZWbEIyYTN0ZXF6VUJBUktTaE5YZjFhMk16MC83U3dkV2hPUUNIcFpo?=
 =?utf-8?B?OHVyUU10and6U1BYV09FMFBtTXdtMmgzMHY0alpwYXFCekZqaW4xQWVtSGFY?=
 =?utf-8?B?amkrRVJaRDB1YWpIck9UYmZSbHBHVGpMcW5ZWWQxOHNoVi9RODM4R1I3TXpo?=
 =?utf-8?Q?82nuaQGrBaaEF?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CAA70096EAD5834DBDD3BDC7B107F782@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 04c981f3-8769-480b-7bf4-08df66b35045
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 20:27:24.1438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2311

SGkgSmFrdWIsDQoNCk9uIFdlZCwgMzAgRGVjIDIwMjYgMDc6MTg6MzUgLTA4MDAsIEpha3ViIEtp
Y2luc2tpIHdyb3RlOg0KPiBGV0lXIEkgaGF2ZSB0aGlzIHF1ZXVlZCB3YWl0aW5nIGZvciBhIGNv
d29ya2VyIHRvIHRlc3Q6DQoNCkkgdHJpZWQgaXQgb24gYTc5NTQzYzEwYjIwIChhcm02NCBndWVz
dCkuIEl0IGRvZXMgbm90IGNoYW5nZSB0aGUgNjRLIE1TUw0Kc3RhbGwuIE1lZGlhbiBHYml0L3Mg
YW5kIGZpbmFsIHNrX3JjdmJ1ZiwgMTIgcnVucyBvdmVyIHRocmVlIGJvb3RzOg0KDQogIGRldmlj
ZSwgcmVhZCBzaXplICAgICBtYWlubGluZSAgICAgIHlvdXJzICAgICAgICAgSmlheXVhbidzICAg
ICBib3RoDQogIGxvLCA0SyAgICAgICAgICAgICAgIDc2LjEgIDEyOEsgICAgNzQuOCAgMTI4SyAg
IDExNS41IDEzMTdLICAgMTIzLjYgMTMwMksNCiAgdmV0aCBtdHUgNjU1MzUsIDRLICAgNzYuMiAg
MTI4SyAgICA3NS4yICAxMjhLICAgMTE3LjcgMTMwMksgICAxMjAuNCAxMzAySw0KDQpJIHNhdyBu
byBjbGVhciBjaGFuZ2UgYXQgTVRVIDE1MDAuDQoNCkkgYWxzbyB0cmllZCBzb21ldGhpbmcgY2xv
c2UgdG8geW91ciBjYXNlOiB2ZXRoLCBNVFUgMTUwMCBzZW5kZXIsIDkwMDANCnJlY2VpdmVyLCBY
RFBfUEFTUywgMjAgbXMgUlRULCB0Y3Bfcm1lbVsyXSA9IDYgTUIuIEZsb3dzIHdpdGggc2tfcmN2
YnVmDQpzdGlsbCBhdCAxMjhLIGFmdGVyIDY0IFJUVHMsIHdpdGggYSByZWFkZXIgdGhhdCBwb2xs
cyBldmVyeSAyMDAgdXM6DQoNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBtYWlu
bGluZSAgIHlvdXJzDQogIGFzIGlzICAgICAgICAgICAgICAgICAgICAgICAgICAgIDIzLzYwICAg
ICAyMy82MA0KICB3aXRob3V0ICJjb3BpZWQgLT0gaW5xIiAgICAgICAgICAxMi8zMCAgICAgIDAv
MzANCg0KU28geW91ciBwYXRjaCBmaXhlcyB0aGUgdGhyZXNob2xkLCBidXQgd2l0aCB0aGlzIHJl
YWRlciB0aGUganVzdC1hcnJpdmVkDQpkYXRhIHlvdSBtZW50aW9uIGlzIGVub3VnaCB0byBrZWVw
IHRoZSBmbG93IHN0dWNrLiBSZW1vdmluZyB0aGUNCnN1YnRyYWN0aW9uIHdhcyBvbmx5IGEgd2F5
IHRvIHNlcGFyYXRlIHRoZSB0d28sIG5vdCBhIHByb3Bvc2FsLiBXaXRoIGENCmJsb2NraW5nIHJl
YWRlciB0aGUgc3RhbGwgd2FzIHRvbyByYXJlIHRvIGNvbXBhcmUgKDEvMzAgYW5kIDAvMzApLg0K
DQpJIGRpZCBub3QgdGVzdCBhIHJlYWwgTklDIG9yIGEgMTYwIG1zIFJUVC4NCg0KQW4gQUkgYXNz
aXN0YW50IChDbGF1ZGUpIGhlbHBlZCB3aXRoIHRoZSB0ZXN0aW5nLCB0aGUgYW5hbHlzaXMgYW5k
IHRoaXMNCm1haWwuDQoNClRoYW5rcywNCkphbWVzDQo=
