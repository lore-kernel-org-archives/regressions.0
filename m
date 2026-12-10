Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867268;
	b=oAQrXeLDGhfGaonmc8zMtmZYs/FnpoayorykqKNnj8beOpCLxuyDp20uufRcdd8MuDwv
	 MMV15/z5sKIk+ge1mlbyHC5MyMnZ9Xsj0J2RBfvukF68WC1gWvNr7TtUcC0Usk3btSzYL
	 yoliMYvM6S9bpQ8MvJwS8Luunt6BExZWXNDZGiFqXbeHDMSIjSAIVxPIts2LmO45A8g10
	 WBh32ZlAIZrpNlU4QZMFFmX/8yA3a0glKPGgqcKT4xN2QANRU4a+IMeunkkhxf0njiFaJ
	 7qGE1pFu4WkfZ/BbQn35eev73UouUNEvt8MV0Rky61/UttyWu7hC6ygawS7SmlP8CMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867268;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tGPPQ7DkemnsByq9BYXFcmiJVjt74WUMKtyAcVuK+uQ=;
	b=srt19P+/Jf/qxEWubLu3RVO3dx/AE3SkpqHZk49WD8y3x6q/g/gouInC3ZPwh5cDHCu4
	 z1ziSkBmcPoTmsZ/+iieQ5WXIfpVyH2l5UqXUJzgBmNUa+XT2vG5IfxfAgYGLMPwnHMxp
	 qQRsVmcGHFn6SO64dFlMXaqoJ410wDJ9BwNjnNoGmY2NeqRwMKgtGtfUzpL11CgH9Y1k6
	 yZGe2Sc1ZwWE093qLMnoGvIuuNPRSu2C0E3aAMgY2jkR991tBEX3pGOfZvvuqfY399b4U
	 xyH77DzV8M7UvW+UUcYA5YySZ5umrFPX4EZzhbqMHxtt0onk2tLR7dUApQVgt4bCafw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mengguyi.com;
	spf=pass smtp.mailfrom=mengguyi.com;
	dkim=pass header.d=mengguyi.com header.i=@mengguyi.com header.a=rsa-sha256 header.s=selector1 header.b=Qnl8bm6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.128
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022128.outbound.protection.outlook.com [40.107.75.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C50606A323
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 01:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C50606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mengguyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mengguyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mengguyi.com header.i=@mengguyi.com header.a=rsa-sha256 header.s=selector1 header.b=Qnl8bm6s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l569R5oco3PtD426KHwPLMNBAsI0bT5HnR8igwhpMM7n2u/v8z+OU/dHuOKy1AWneDXZNFJ33N2R6xvElvvs/2gu94maYOghYrFqORa2OqUM6pIQXgVGjbkYieYM5P4qMsl0QmAlJ8iF59HnWpByIE1eGp4CJ3SDbrFr3Io/KIIUk3OQgBjafftCoSKquN31I28Rl+9gQgcwM5S8oTNkgGa0v7qvb6sBwfXMkbV7OJ2TlQf1nXbEFIyEHvRWuA9U0E5aw2USYJyINopviU/SFbX9eEb2BgrhwDhBE6EhekjAgBm4joxQmB4U0jXDupeNT3mjfE6uITasmSqu0W0+lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tGPPQ7DkemnsByq9BYXFcmiJVjt74WUMKtyAcVuK+uQ=;
 b=DpdOl9YGHdSk+X0xnel/1nRBCXIvYWABHJzBdUKtNBb/3Rs3a1FiKkqKL2jqVn1uVwesjzmjr5bjUcOZUoaJSNptO2EUNzeC9WBApkoL1I5QiaDPpyWaJUiZ2HEczlzcPSeYUNWTGHZyW2p8g1bo6yvjNovANUqcE6ozqhOFShvlP6k+j7r3wUD0WQn5pGXOJNQ2j/1sBRWpoWZHhkbh1Q+UF+UfQnNJXK1w6dVnU8/OoDIM3E8DoAy5Qey50r+V/x2zIkzr0XlDy9+w8aNqbNnbtvHfTU/qIHwNs3QO+Ip70RvJbuyOcwiUACtpKFls0+gZezk5qXrd5j7hkocGTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mengguyi.com; dmarc=pass action=none header.from=mengguyi.com;
 dkim=pass header.d=mengguyi.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mengguyi.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tGPPQ7DkemnsByq9BYXFcmiJVjt74WUMKtyAcVuK+uQ=;
 b=Qnl8bm6syLKPRb7JY5wbEKEYkilR7DB9Kj2FUIlArXVb5P5q05Zeq+ZMh/S5/0b8HBa3uo/wMaqm3oY67i0BUv3dXFAodnbZRgT/pBSNY9+uYSHec+sFMDVSdT+yAe6B2saxgGhjqTIriVtZwrrIOpGk+UWh2TdxHCRc8dNXp5C+wfs0xydYxeSxgi+e9m0b0taNnjft4iwwcN8Ww4/2IhYS40qlhLtl4RvkqdQPut823vOBMEfWh2pgDZfwF3OrWy4LUhHWJxkVxOynUh21nhRhQdKiKXlnE3tjS724DvHUtnhaCJZJpuPCzbu/8yvI0DF3+oiG0XU2F5iMFlvxKA==
Received: from KU2PPFE2091EF50.apcprd03.prod.outlook.com (2603:1096:d18::42f)
 by TYZPR03MB8462.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 01:47:42 +0000
Received: from KU2PPFE2091EF50.apcprd03.prod.outlook.com
 ([fe80::d24a:51c9:d301:db9]) by KU2PPFE2091EF50.apcprd03.prod.outlook.com
 ([fe80::d24a:51c9:d301:db9%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 01:47:42 +0000
From: Meng Guyi <i@mengguyi.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "saeedm@nvidia.com" <saeedm@nvidia.com>, "tariqt@nvidia.com"
	<tariqt@nvidia.com>, "mbloch@nvidia.com" <mbloch@nvidia.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: [REGRESSION] net/mlx5e: ConnectX-4 Lx rejects a switchdev TC DROP
 rule
Thread-Topic: [REGRESSION] net/mlx5e: ConnectX-4 Lx rejects a switchdev TC
 DROP rule
Thread-Index: AQHdiEeGA/VifXfvI06U3sPboSPjTA==
Date: Thu, 10 Dec 2026 01:47:42 +0000
Message-ID:
 <KU2PPFE2091EF506ED187E09C4215D8C2FADF542@KU2PPFE2091EF50.apcprd03.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 =?gb2312?B?TVNJUF9MYWJlbF9kZWZhNDE3MC0wZDE5LTAwMDUtMDAwNC1iYzg4NzE0MzQ1?=
 =?gb2312?B?ZDJfRW5hYmxlZD1UcnVlO01TSVBfTGFiZWxfZGVmYTQxNzAtMGQxOS0wMDA1?=
 =?gb2312?B?LTAwMDQtYmM4ODcxNDM0NWQyX1NpdGVJZD01YjEzY2Q1OC03MWQ5LTQ2OTMt?=
 =?gb2312?B?YTEyYi0zYWViMWQ0NDVhMzI7TVNJUF9MYWJlbF9kZWZhNDE3MC0wZDE5LTAw?=
 =?gb2312?B?MDUtMDAwNC1iYzg4NzE0MzQ1ZDJfU2V0RGF0ZT0yMDI2LTEyLTEwVDAxOjQ3?=
 =?gb2312?B?OjQxLjc4Mlo7TVNJUF9MYWJlbF9kZWZhNDE3MC0wZDE5LTAwMDUtMDAwNC1i?=
 =?gb2312?B?Yzg4NzE0MzQ1ZDJfTmFtZT3L+dPQ1LG5pCiyu8rcz97Wxik7TVNJUF9MYWJl?=
 =?gb2312?B?bF9kZWZhNDE3MC0wZDE5LTAwMDUtMDAwNC1iYzg4NzE0MzQ1ZDJfQ29udGVu?=
 =?gb2312?B?dEJpdHM9MTtNU0lQX0xhYmVsX2RlZmE0MTcwLTBkMTktMDAwNS0wMDA0LWJj?=
 =?gb2312?B?ODg3MTQzNDVkMl9NZXRob2Q9U3RhbmRhcmQ7?=
x-ms-traffictypediagnostic: KU2PPFE2091EF50:EE_|TYZPR03MB8462:EE_
x-ms-publictraffictype: Email
client-request-id: f0cf9606-6147-4878-b56b-18e5b169cc8b
request-id: 876ac5b6-59d5-4449-a79b-08df565f9469
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|41320700013|1800799024|366016|376014|34036016|5023799004|11063799006|6133799003|3023799007|18002099003|10067099003|261028144727099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info:
 MF2X12z5dNCthKeNEOIebOguWYCs1+ms7wmAi7oZWpz6a5u2EE2tIwMsQ+enwK8MeaDKDqWvdqmYeKrKR9NXJAc1P2FHa3zDT+mUPKKdVewI7V9hpdycpwZjs2QtYA2Pm51WQGbddFpVu8yOokHDbUBx0egHGHxXSbk0iezoByxTVGCgzHJWuuDnJ4EKPm27UwEJqFo+2XMUJLSQbKlQhLA0hNVPVx82861yd9DKm8low90M7Ephdxr9g9NLtynC/HUjYyiqQ45B1ZItgy/wgVx3tICOTz/Q9yZrx6lZoi0RGJMtC2c1bqHy6pRr0qY03I0u84iEj8pdAk6bBgvalMUHmPVl+SOmd+S25K7AwrJPFPi+h55KGIVFLKMkfXZSctMX6d5CSeD7hWEBwJq1LOCnIHpROdMOT1JS4pArvNl4NEG4pivoGx+Jbn8P1as7yetQc2b61IregTWmHM0BRnZVsn9u770bWvX4xvSFi2jzfke+13tO8O4aqQ2SEPNz/d49NHZARKklJXeSec1YoLwe6kMY5J7PnVfODFaQRUaVAVjURrVpERJ7EybjpaGAFuFj8iXmxcivTFInkVzymw5RUaK+XhE2m3pp05m5eaB4zPho8RGLwb8qU9Yma448mXdj1tq/dxwcdfPjFbZmrlvLe/Ifv0PzyqyWcNJomb4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(41320700013)(1800799024)(366016)(376014)(34036016)(5023799004)(11063799006)(6133799003)(3023799007)(18002099003)(10067099003)(261028144727099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?eEszQm9MVXJySUVwUkdDZHZSQlphcjVyMHdTVTQxWjRCUTI0WVlsT1ZBb2xM?=
 =?gb2312?B?aXo0ODBSZDRnM0swdzJ5a2NSNzd5RTFRaGZVdnNZb0s3a2QrQ1JMZER1YVlW?=
 =?gb2312?B?bDNTaW4rVjRlQmkvcW5WMlR2MU9aRysxaFdzejRYaTFvRFdpZUVpVnNBYmtH?=
 =?gb2312?B?aFloT1NuVkN4WFJlb3huMk5QbGhuK3JuZ3U4VEZPRzdDTmpqVU1acDk5N2Y5?=
 =?gb2312?B?c0ZGRjRXZlpyM3JXSjhyODNkZXdZTHlyVUJnL2hneXJHYk9za1U5VUUzUmVq?=
 =?gb2312?B?TCtMaUxwVHBsbkREaHAzK1NpNnMwYzRWNUxFRzVkV0xnL0FjQ0tCeU9WalVq?=
 =?gb2312?B?a2FlWlRpNjRKS1p6c3BCSmVoMG1xRlpJcldhcGZ3NnFKVXJ1MldxL1grYTdY?=
 =?gb2312?B?STdwVzgxR25CWEtZbmUvYmhoWDczcUR5TzFoZG5xcHdtcmF2dW1UZ2ovanhz?=
 =?gb2312?B?Yk5QQlh5TlVQbXFQMXNWYUQ5NEtvVXlMaWk2ZGYrNlNleERRNnJBT0M2WkRs?=
 =?gb2312?B?bzlOZzlWanBGUU1SQWF0eTZycDROMlF0OGJyUmlMTUFKTndRL3BYZTVKUER4?=
 =?gb2312?B?bkpQT3I1RVQ1aHhMMFJFKzR3NzNlQ2wvOTdnSkdzL0xkZzh4WG5sd3lDTzUz?=
 =?gb2312?B?dHlrcWkvVHpJWXhlSFpBS0lUQjRRaytJQldRcEI4Y3Z5aW5OdVR5T0Vndy9D?=
 =?gb2312?B?V2ZQQ0plTmFXakYvWUtmNnJscjBBcDJXTnpudFlUSk15K2pINUhHQkhYSmxP?=
 =?gb2312?B?L01JMUw5cVFRVThEVHhUangvbTlHMEZsNTI0KzZwNnZJdW94Vkgwd1pIRUFF?=
 =?gb2312?B?WVlJaHgrbkxzTjVZclg4V1Nzbit6aTZpeHRCdlhlbGZXdzI4Y3ZHWG5XUmUz?=
 =?gb2312?B?MkpFUjQvY1BQK1FDbnNGeGRxQzJzSW9zd0c4UzJzbm5zc2RNMkkySytkaXJX?=
 =?gb2312?B?ZzhwNk1xVzJKbUJaV0RGUC9jSXlkRFlrRHIwUFJWbXBYOEhydk41Vms3a0Mz?=
 =?gb2312?B?VExUYnpGNllBTnp4ckRJZHg4YVIzeng1SmZjV3BMZzZEeEdSeEFVWnRYWElJ?=
 =?gb2312?B?TzQ3enNKTzZmcDZjbEZ0aHd1QmtRMWVaeGpoTjZoU2lUTmJkYUxlNHlIU1Jr?=
 =?gb2312?B?U1dXb3lnT3NJTGhIQU02RDd0VGI4N2tETGc4UjhRempvNHV3ck9vc1c4Ykti?=
 =?gb2312?B?aXZnOWhhZVRwUkFiLzJCTmtmRXh6YjB4UVlHQ1NnQWluWlhQRmlNRTVSck05?=
 =?gb2312?B?SnpWczhaNTE1K1JKS1dNVVJtSzIvYlh1cm0xaW1ZSG9zOFp1QVpGclB1UHFD?=
 =?gb2312?B?NDdZaFFhL3NhNUtDVDdwWGtsVmRxcHdQSXVyaXZOQ2J6bWt3NVEwd29yZTFZ?=
 =?gb2312?B?L3hjdFdLZy9DWUdOeFhHeXJEK25nUWVscXE5RW9lbW10d29JRitoK2tKOCtz?=
 =?gb2312?B?bkFOTVdSY0pXTlZ3d1VrZFpHU3V0VkNNRGxvQUU2RGdZY08xVDlZZWJyakVQ?=
 =?gb2312?B?L0t4NzN5eWxITE0vMlhNTnBTRFl3U0hnZ0wrS2tzNFFGMlN6UXpGbEtDbGZZ?=
 =?gb2312?B?QjZxVVhRUG95NWY3amhiV1NRWkRKKzNzazI5TUpuaGc0bWpwNkFJVVZkT0hL?=
 =?gb2312?B?ejEvMzRQWTBpNVErZ0tZSWdiemgrRzFVT2xLZHcvM0VOdUdWUjZ1T1R0aFRz?=
 =?gb2312?B?OWRRRE9ZZll4SmpjZndOZXVPbzhBNE80WEhpMXcyaUNhbjRtSXZwLzNjRWxu?=
 =?gb2312?B?VllYWmU0dmN0THdtVW9SYSt3SXdabzU2amhaVUhnR2RqdmhQQTFWZEN0SjFu?=
 =?gb2312?B?VDg1UU1sWDZNZWhtdEU2b3hkQmRhTjg0RGZ2SXRWR0JJTVlqSWN5eU1KM0xI?=
 =?gb2312?B?VG9sTVV2WkVaM04zTXAzK2RyQ1JqcGwxdld0NTQrRHBqL1RNNWdsK1FPWVRK?=
 =?gb2312?B?Q2tPc0xmOHVreUVGU0xQSmtKeEwrWk9NWVd1b0s3NVlydS81MzZJVU54MkZu?=
 =?gb2312?B?WUJ6MnphUWpiU2haZXRmYzJqYUhRYkwvRVNSNXFUL2h5SExRRkdFbGFtSUJa?=
 =?gb2312?B?bnR0eHM2Q3Z0MUc4UXM2MTFPNmwvUVlvcldrWVBGcHlUYXZkTXpPS0xWdHZX?=
 =?gb2312?B?eWpxYyt4ZlZXMURKazZZVjkyWGR4ZWl0KzhBbHY5YVY5NHBibGtQdVE5Qmtj?=
 =?gb2312?B?OFB6ZFJvR0xGT1drTjVEWGhyMVljRmMyNHUvL1diRDk2dXZ4V1VadVFoUkp1?=
 =?gb2312?Q?Sqv6YbtWWVhTyOHJbYoJnYQLFPMFj6WLR6p8Fok9ik=3D?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: mengguyi.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KU2PPFE2091EF50.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 876ac5b6-59d5-4449-a79b-08df565f9469
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 01:47:42.1190
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5b13cd58-71d9-4693-a12b-3aeb1d445a32
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: y2Rt7JZqBEjEIZEnvgbv9PPzS/mNeNLMXN9l2hG8pPK2NEzOndJznOlQp0jgZKV7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB8462

SGksCgpBIHNvdXJjZS1NQUMgQVJQIGRyb3AgcnVsZSBvbiBhIENvbm5lY3RYLTQgTHggc3dpdGNo
ZGV2IHVwbGluayBpbnN0YWxscwppbiBoYXJkd2FyZSBvbiBEZWJpYW4gNi4xLjE5NC4gT24gYSBQ
cm94bW94IFZFIDkuMy4xIGhvc3QgcnVubmluZwprZXJuZWwgNy4wLjE0LTMyLXB2ZSwgdGhlIGFk
ZCByZXR1cm5zIEVPUE5PVFNVUFAuIFRoZSBydWxlIGhhcyBubyBWTEFOCm1hdGNoIG9yIFZMQU4g
YWN0aW9uLiBUaGlzIGFmZmVjdHMgYSBWRiBMQUcgc2V0dXAgd2l0aCBhIGZpeGVkIFZMQU4gcGVy
IFZGLgoKSGFyZHdhcmU6IGR1YWwtcG9ydCBNVDI3NzEwLCBQQ0kgMTViMzoxMDE1LCBzdWJzeXN0
ZW0gMTViMzowMTAyLApQU0lEIE1UXzAwMDAwMDA0MTQsIGZpcm13YXJlIDE0LjMyLjEwMTAgdGhy
b3VnaG91dC4KClRoZSBtaW5pbWFsIGNvbXBhcmlzb24gdXNlZCB0aGUgc2FtZSBzcGFyZSBwaHlz
aWNhbCBwb3J0LCB3aXRoIHplcm8KVkZzIGFuZCBubyBib25kIG9yIE9WUyBvbiB0aGF0IHBvcnQu
IERlYmlhbiBjb250cm9sbGVkIHRoYXQgcGh5c2ljYWwKZnVuY3Rpb24gdGhyb3VnaCBQQ0kgcGFz
c3Rocm91Z2guIFByb3htb3ggY29udHJvbGxlZCBpdCBvbiBiYXJlIG1ldGFsLgpUaGUgY29tbWFu
ZCBiZWxvdyByZXByb2R1Y2VkIHRoZSBkaWZmZXJlbmNlIGV2ZW4gd2l0aCB0aGUgcG9ydCBkb3du
LgoKT24gYW4gaWRsZSB0ZXN0IFBGLCB3aXRoIG5vIGV4aXN0aW5nIGNsc2FjdCwgc2V0IFBDSSB0
byB0aGUgUEYncwpkZXZsaW5rIFBDSSBhZGRyZXNzIChpbmNsdWRpbmcgZG9tYWluKSwgSUYgdG8g
aXRzIHBoeXNpY2FsIHVwbGluaywKYW5kIE1BQyB0byB0aGUgdXBsaW5rJ3MgcGVybWFuZW50IE1B
Qy4gVGhlIG9ic2VydmVkIHNlcXVlbmNlIHdhczoKCiAgZGV2bGluayBkZXYgZXN3aXRjaCBzZXQg
cGNpLyRQQ0kgbW9kZSBzd2l0Y2hkZXYKICBldGh0b29sIC1LICIkSUYiIGh3LXRjLW9mZmxvYWQg
b24KICB0YyBxZGlzYyBhZGQgZGV2ICIkSUYiIGNsc2FjdAogIHRjIGZpbHRlciBhZGQgZGV2ICIk
SUYiIGluZ3Jlc3MgY2hhaW4gMCBwcm90b2NvbCBhcnAgcHJlZiAxIFwKICAgICAgaGFuZGxlIDEg
Zmxvd2VyIHNraXBfc3cgc3JjX21hYyAiJE1BQyIgYWN0aW9uIGRyb3AKICB0YyAtcyAtZCBmaWx0
ZXIgc2hvdyBkZXYgIiRJRiIgaW5ncmVzcyBjaGFpbiAwIHByZWYgMQoKT24gNi4xLjE5NCB0aGUg
cnVsZSBzaG93cyAic2tpcF9zdyIgYW5kICJpbl9odyBpbl9od19jb3VudCAxIi4KT24gNy4wLjE0
LTMyLXB2ZSB0aGUgYWRkIHJldHVybnMgIlJUTkVUTElOSyBhbnN3ZXJzOiBPcGVyYXRpb24gbm90
CnN1cHBvcnRlZCIgYW5kIHRoZSBydWxlIGR1bXAgaXMgZW1wdHkuIFJlcGVhdGluZyB0aGUgbGF0
dGVyIHdpdGggdGhlCmxpbmsgdXAgYW5kIGlubGluZS1tb2RlIG5ldHdvcmsgYWxzbyBmYWlsZWQu
IEJvdGgga2VybmVscyBhY2NlcHRlZAp0aGUgc3dpdGNoZGV2IG1vZGUgY2hhbmdlIGFuZCBody10
Yy1vZmZsb2FkIHNldHRpbmcuCgpTZXBhcmF0ZWx5LCBhIGJhcmUtbWV0YWwgRGViaWFuIDYuMS4x
NzYgYm9vdCBkZW1vbnN0cmF0ZWQgdGhlIHByYWN0aWNhbAp1c2UgY2FzZSBvbiB0aGlzIGNhcmQu
IFdpdGggMTYgVkZzIHBlciBQRiwgbmV0d29yayBpbmxpbmUgbW9kZSwgYW5kIGEKdHdvLXBvcnQg
ODAyLjNhZCBib25kLCBWTEFOIDEwMCBwdXNoL3JlZGlyZWN0IGFuZCBwb3AvcmVkaXJlY3Qgc3Rh
eWVkCmluX2h3LiBFYWNoIHJ1bGUncyBoYXJkd2FyZSBwYWNrZXQgY291bnQgcm9zZSBmcm9tIDAg
dG8gNDgsIHdpdGggemVybwpzb2Z0d2FyZSBwYWNrZXRzLiBUcmFmZmljIHBhc3NlZCB3aXRoIGJv
dGggcG9ydHMgYW5kIHdpdGggZWl0aGVyIHBvcnQKYWxvbmUgYWZ0ZXIgY29udmVyZ2VuY2UuCgpJ
IHN1c3BlY3QgNjMzYWQ0YjI5YzIxICgibmV0L21seDVlOiBSZW1vdmUgcmVkdW5kYW50IGNvZGUg
Zm9yIGhhbmRsaW5nCnZsYW4gYWN0aW9ucyIpLiBJdCByZW1vdmVkIHRoZSBwZXItdnBvcnQgVkxB
TiBmYWxsYmFjayBhbmQgaW50cm9kdWNlZAphIFZMQU4gY2FwYWJpbGl0eSBjaGVjayBpbiBtbHg1
X2Vzd2l0Y2hfYWRkX29mZmxvYWRlZF9ydWxlKCkgYmVmb3JlIHRoZQpyZXF1ZXN0ZWQgYWN0aW9u
cyBhcmUgZXhhbWluZWQuIENvdWxkIHRoYXQgY2hlY2sgYWxzbyBiZSByZWplY3RpbmcgdGhlCnBs
YWluIERST1A/IElzIHJlc3RvcmluZyBwbGFpbiBydWxlIGFkbWlzc2lvbiBzZXBhcmF0ZWx5IGZy
b20gZml4ZWQKcGVyLXZwb3J0IFZMQU4gaGFuZGxpbmcgdGhlIHJpZ2h0IGRpcmVjdGlvbj8KCkFu
IEFJIGNvZGluZyBhc3Npc3RhbnQgaGVscGVkIGF1dG9tYXRlIHRoZSB0ZXN0cy4gVGhlc2Ugb2Jz
ZXJ2YXRpb25zCmFyZSBmcm9tIGRpc3RyaWJ1dGlvbiBrZXJuZWxzLiBJIGhhdmUgbm90IGJpc2Vj
dGVkIHRoZSBmYWlsdXJlIG9yIGNvbmZpcm1lZAppdCBvbiBhbiB1bm1vZGlmaWVkIGN1cnJlbnQg
dXBzdHJlYW0ga2VybmVsLgoKVGhhbmtzLApNZW5nIEd1eWk=
