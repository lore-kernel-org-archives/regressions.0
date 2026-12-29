Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549784;
	b=allNQqR1hjTPdBN7zj85V8XOo2SujfmV98itBtA2Y2+Z9zvWPNdOI60N3SmbXlvTVtc5
	 ho8q6yZYegakdhRQEFAN/kLhFMWIQl7PvIydschb9N44F2llUbgV1cvQ7HQU5GfKmufzy
	 AgaQbfz7nR93TBpXDxuRTyYm2uc4lO/ztcJWg2m6oICu2LBICURabS/zMnQR0ZsREx6JP
	 UTUWo0pL7wwJS28Ho6HLeR7pv/iBG/b57MfXeLDEJm6uUB4MuvxvUxeIoURzVFZRssYVS
	 Ts1I/pHz0lWoszXPjMFth9+2FO86Fzpletsmkc3MR6SNNPdmdfDwbbo+xRANhPyVuiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=Ah6SKnphpwlZrVXpUjbweq69WzyxxgqopTNtA2aR3BM=;
	b=kH/gCx1qXcTRe2/5BAFkxrYxt5FE4SGVtbBhbHy/jq2rK2PkLJOSV5vHXvDw2NrPVHNX
	 kYq7ISh0EzQfTwVfFLEzD5IcxAqeLr1HlM2W7ENz3NVI4rgb+o0vEa7PZ4gpUmXAPQCNy
	 9ukGp58pKjlzXz7QN25qcR8qtMOLxi9/PB7ih72eT7Box+e5ugM6bU/4NYPD+h0c1Opvy
	 QVGSUEDsKop2aZzWtXzablr5iLJ2dB1keckwVcnpZmOsdt8+TbQCuo7/Xh1/KwewXNYGY
	 YEhuodESIDvk0r/IwUbS2cFG/6+ID2BfbCWKW1qDMrONr3tX4n9BXKXe3feW38vjkFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VbjLMBOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.85
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013085.outbound.protection.outlook.com [52.103.33.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C0C606A330
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 13:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C0C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=VbjLMBOU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LrSaLDhkAScwct45M+xorYygKSIuTRrEATDAZ0ACzLD6czm+fkQpX++U6rvIeNwLiZ4594ptxjT592kkz7p5zC6/NDuK65OnOQ79SPsmaK2b3Oy1GIuwDXlOZytDc6yJAumta7I7BH4apEFdDZv9jhqCIGEMMTORLLY3uYnf1CbCppq9XuyBCKS7xRV25j3AnALoHpgMMAykYn7ZTToMLW5rUzmqM5czmWovWQvUmQ2DIHiGf4TLt+gIqWbFMUcqLYuKqNde2VdNjSxPMfLaF4KaYvhOSWaYTlfdtWbZZPy86cjJpxerb9RGmir0Nz9CDISp8qGVhT8DIz1RCw9kDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ah6SKnphpwlZrVXpUjbweq69WzyxxgqopTNtA2aR3BM=;
 b=r53Ec1DCg+i90OcBcYemKcUu+ipq1erpJJttZIJuiQdSfpbRGXnp9e1aobcRf3LqaLrmmwoLCwR5FbitIfV6jCjeegqcmkETc36BxDai7CnMNrpKFsiQDvqYs4GOybFtuMwEbFbiTvGtKMC1MBtXijLAlGRrZIwnr6/E/pHXJii9ZCJaR1IM1/GTiD6yFe5pDd0Rg1svXcVbLG3fPu0ctFcJ83Rl6LtJXyw8aePKm+qXORdYl5dRLRDhtHI6ViQKhdFqt6QMcBe0AGE3OaXIYfwHJy8QBoKwLnli+Z0qmqyYxGJdgsi93nylRBDnC+UmPAx2CMjXm/fXzCJ3aD3iqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ah6SKnphpwlZrVXpUjbweq69WzyxxgqopTNtA2aR3BM=;
 b=VbjLMBOUetpq+I2ookH29T5V2qfm0LxNVfEJ7E+PltZRDhqOI8TVwltzuBdQHk1ZuB7VTKEKmdy3mr3fmYOzqsf99bK/EruENl6BkecEgsvmRnATZDeqoGSlRN/75oDcek+/RjCy71JV6jfzaF1nkVT0tfKi1HMVbDRQJCgUP1ja9g2qtcSTcb0UmxavDyNVrzTPNjkwfxWcbfUQL30wPSw6agyGVb32hyOWqoQIWHZ4Zwnf+qgRO7738MejAKE5/z1ZU0VOL9Va40pq4DFhlGCTJnrXkWQ3OeFluA8s1gqX7XInOpdnG4Iytelc8hSz5F0VuGjW/h+oEJN8kHjz7g==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM0P194MB2886.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 13:09:40 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:09:40 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
CC: Eric Dumazet <edumazet@kernel.org>, David Laight
	<david.laight.linux@gmail.com>, Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Thread-Topic: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Thread-Index: AQHdlSaSa3mOkk6MYE2c2/hiRZXqmLdyajoAgAGXMlI=
Date: Tue, 29 Dec 2026 13:09:39 +0000
Message-ID:
 <DU4P194MB297149FB0FE208B0C336FF15A721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
In-Reply-To: <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM0P194MB2886:EE_
x-ms-publictraffictype: Email
client-request-id: 7a25ccfa-5a70-452a-8365-c1df7c047ff5
request-id: 996a4234-295e-4bed-87e6-08df65acff31
x-ms-office365-filtering-correlation-id: 996a4234-295e-4bed-87e6-08df65acff31
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRJatrt84kiLyqhabK2jjniC5AMxf+Qe3tyRNam/+W7IITqAtxBKuXNH5xzb7O7X81Tb+V/t7BZq0EuDhkvWD7/ErNAncSROUVyuE9ODsjz0pfQb1140MG9I3OZRVy1PkEDapKniIZVnu9OQ0jcndMkJm/bPl1JqE89oLdv76oMTeQpZ0nINJdWKh8wUVm7TZK1N2PMpujQKe4n0FuDV/L9JoFKc47XRYSjhTJhvKwa4OFcda20uGR/7qCpZsjb44J8FlYzFeTk1jdDwB/BzoQES53HRYUWA3WVdxCo7tfASSDU0v6EtMFuvaqvcG3MNWPReFNK6p3z21bcUkSkGHTczQOpwA+O2xpNeylav1XHGOaeIx+mjlkyxKCcOkT8GVhMO/v5+dzXnm7NWBhd51uTH9nU/HA9+DZJXPbzaLpC82HpvRuNmTE3K4fT+1hWHndZFNKrlOe7/GkQWbmV0cnBJZS7/QGSXbkNCubaGq+8oKJT0akhx2xLJzt/W09IyQ3liBCnvbb5Eah1Jwc11hrkY0sEcTMn5qKK6py1a8b43F16PIvOxlLacf+OhPyEX3tWl3G1KHE3/06fUr1/OQZfoeexg588XbZBNfNGtFz6xkDi0SWnEiuwnoiNQVfrYEl2IZO33paegx5B0zIHGABvxwyazyos1siq59rMIPaUqqipB5IrdVrhfc31R4ueozdhWqZCHRtyBBfaxLux3dhUeHqRr9Ahj1NRp9C5rKZpnQ=
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|37011999003|12121999013|55001999006|261223233016899003|24021099003|22091999003|24121999003|25031999004|51005399006|38102599003|15080799012|19110799012|8060799015|31061999003|8062599012|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?Tb+jNsDNapotvAfnXxF6U+XjHwDeklEdLxAVg5q+Q/gk/e+AsH9vG2CIZp1e?=
 =?us-ascii?Q?+kAYWkZGi2LV1MlEM7pKYIl+Mo2ci4d0oZ+RCjOK3aed/ylwcg7MdpNMjLyj?=
 =?us-ascii?Q?UtuAKB4F7uBfBvzcGO3yzIysdkAHV0LLv8W0d/o6f2ui4FUS0BOeIds33qRV?=
 =?us-ascii?Q?XrfohQ6fkU2GbnTJIQwJThe5AHqivO7TtpJNK3bKiOH/VsswLLKUWEHSqBPz?=
 =?us-ascii?Q?6t9dhjtHRhq1EyZKW/WSUada3vAXbVyEIa87KRXZhXcKm1mtT5YoWHoNUI4/?=
 =?us-ascii?Q?ns95Gd4uIllvhZBSMZ4NOujd1OpyVR+hLxXPvrDfggHrokQwSgz/Ya9b8wlg?=
 =?us-ascii?Q?4Jgp4kdmWc46uq9xqMBNW0pklf3qnrgBYO/Ob+knoO0NXEQm9nvXsSVR4DP/?=
 =?us-ascii?Q?FWu6DYNHCv3QsqTe+cFtduczZogmOiMiRXenL0H8S0E+Faa7jVu37XtP0Tfz?=
 =?us-ascii?Q?MEHpgthk8Th8QzEyaOLFrvSilrj6FfiAsWtIBYxl25zJ2/umPDKHiCOL9z2Z?=
 =?us-ascii?Q?5/qOWfGShta2s8gpHXKyzd5dtnWkqKpUGEI//PUFGMEyg9eVpCOojnd2qj4x?=
 =?us-ascii?Q?x1nqZbv8PNdHWy/qwJZ++Z9Fqw82iiyC7Vn5os0eUdYdc07lqpZxOn+/xOU3?=
 =?us-ascii?Q?/mcYJaAZ3tXFUh2mKNmGlxqiHG1JVoNyV3JcSBwRtoXE0PJnLt+NXY8L8NSx?=
 =?us-ascii?Q?MfsXEqViWAWu9YrW+v39RNhVoLTOI4u1aaIo9V2TPYuzLm1lbkYd1PYU0Y8L?=
 =?us-ascii?Q?pWBq9UsggAGwvGU5SIcR1/PeqIv+onfao8xBXGliJZLxMXf8HKxyld+D5p24?=
 =?us-ascii?Q?ZWE/s1frvkX62TC2sfr+2Gf8VK/lTL8XVpG9nka2rPyL43KhJjvoh3pak4ff?=
 =?us-ascii?Q?mZ78+9l5xU2Y6tMoOsUxhwvpLbOXIUvwCN8wAf3+rJnV7ekIgVK0+hRNHXs4?=
 =?us-ascii?Q?m5tccGTh+RTMTLnch9sBovDuy787+5Yxh/TpJCmo6gZPZcH99QTyfR/MoCIr?=
 =?us-ascii?Q?Wds5VZvJVxlV1/DckZn7eO/L4mLEry0eZhCUbl/k1+x0hrLlRMym2hMOKYUd?=
 =?us-ascii?Q?IKUgr2me+jODWHyCdmSIVHmCrwslway1NpOECPTBuzAeMSI0BXIvYUt/0CKN?=
 =?us-ascii?Q?lpi53H9ZvQRXLlHEw0iLLoX4UT7cu3uLQw=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mXIvCg2ov2wWA0OeBIFxB+0J3E+QN+pOogsBYjQTFnBFG5vFMpKZEMpg0ZlR?=
 =?us-ascii?Q?RzRaSv0k7H8bvKiIBvKe+p58XtqlUbFQdCNaPmn8BCH+574SHa7tnnH3GHgq?=
 =?us-ascii?Q?UZxKqKlWUxMnHwAJ20U3cdxtcc3uPrZucFFaSJRx9hVOTai9c+yleYnSXQaW?=
 =?us-ascii?Q?BpbVVcks+ifGiAeOuGujj7u+zSDzCxjZAhEE10BYtnVtJwDozb9fu/F14FO0?=
 =?us-ascii?Q?5IZRGreVVIY6rw6BymM8CDqTzfEm3OuCncS2pSde8bH68Gz+qSBPddOy4kiu?=
 =?us-ascii?Q?X8U3/bD2V8VlhEdguVbb8TMEjEfSqIV9FJzECFSnnyZC3ZLEc9wuyZGXP5MY?=
 =?us-ascii?Q?1EaRdxoKMaRru0f9OXSyrQsFfkeXjSnszKhIpoYPMEH9bjwsJ5H34y+vJc0M?=
 =?us-ascii?Q?jB1h5quduYNySPXUlDwHYjMcMSvBhgYy1wCQQlsz3dLVm8kM/sRXIiXAoaXH?=
 =?us-ascii?Q?0YuvrS5VujrHlQRnaD/gs0W2JUM3wdYk0lZIBAadnHxtlDT30LfeD5KD0XRS?=
 =?us-ascii?Q?L2DzP+wvKikev65CpVEsbh408Fdp8UDLiH6BT6u90WbZEwHhsQCnkeMo25Hs?=
 =?us-ascii?Q?2JfIbeFARvQr+7bieZJsc+0+tW3NHN0+K/OHLbDj2HfjxDt5MsbHT47VbwVd?=
 =?us-ascii?Q?097+jbt7pxhyk2yWw1MQLP+Eh8RlckCnXkbP9k2YG/pW35QrKUH30Qh8xIyN?=
 =?us-ascii?Q?lz9BCfKCiLx2xK+wOk/dgYR8cauK0KHhvM1JeyPlQBww7GfM9N7nWe/OMXde?=
 =?us-ascii?Q?m4IWi6y+vyUjU/9nuRXLlY0fwR/3y33+/J49rdl5mPHKqojZN6/HUgEunGnF?=
 =?us-ascii?Q?s/SlHqbF+ydbSo6hp9uBbHbmlMCdDAvMbs42piMp6v0f7NVDE7TyksnzwyNY?=
 =?us-ascii?Q?Xx62t6qZPGVgXMSTGD9XMh9oMxinCfDhdG4jGUsR/WdRwXS6tkp6TJKlWWg0?=
 =?us-ascii?Q?K4YvdzcH34qBFvzL2qqI26xXqukMj6vSLtioOCLGUOMRxcvw9n/9k6nEjvFQ?=
 =?us-ascii?Q?9/1RmIt99MFFVu+GB2ReVSa3DNwAVVHkAJaUEoHVxuCKJcSZlN1Wu1vOgiGD?=
 =?us-ascii?Q?FbAuhZqLEaJNFkJVSo0USTqmHgr2FQ5D2ou2o9zZj1sJiM4etkkmEL65LpXO?=
 =?us-ascii?Q?b5u/i1RnsENka5Kcg6pHn7z6G2hWK6EhaMqQbBhHVaQ8o0X+2hN4I4l5e5MZ?=
 =?us-ascii?Q?kWFs1bYlI/6QpY2Sxf9veODWOjfh478RDR9rBMFQy3XKjsQIA2GZVc/peZ2C?=
 =?us-ascii?Q?LZormBiSkJo1quhaojnSIf/xUTklwo/rCKcRDnH/rpa0nOhBBIYOVPlm89Yq?=
 =?us-ascii?Q?GljNGbwC/oFrd9h+R2qI4UX21FQY+neAzF6wi5R8fmGOo7w+vYJhtzgwO8ss?=
 =?us-ascii?Q?uPUfRwoaHFq2UYp9Vxtrii3Jpeyv?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <C8D4393D80CFAD4F82DCADA86E07CA6F@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 996a4234-295e-4bed-87e6-08df65acff31
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:09:39.9470
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P194MB2886

Hi Jiayuan,

On Mon, 28 Dec 2026 20:52:16 +0800, Jiayuan Chen wrote:
> possible solution is that we ignore one mss in inq.
[...]
> +       inq -=3D min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);

Thanks, this fixes it in my test. Mainline a79543c10b20 with and
without your change, arm64 guest, loopback, default tcp_rmem, 12 runs
each over three boots. Median Gbit/s and median final sk_rcvbuf:

  read size                    mainline       patched
  1K                           41.2   128K    49.6   846K
  4K                           72.3   128K   112.6  1504K
  16K                         183.3  1562K   179.8  2363K
  64K                         192.3  2082K   210.9  2213K
  4K, heavy work per read       9.4   128K     9.6   505K

With 4K reads the reader goes from 74% to 100% busy and almost stops
sleeping. The result is close to what mainline gives with tcp_rmem[1] =3D
1 MB (114.2). The runs were noisy, so I would not read anything into
the 16K and 64K differences. There were no warnings.

The last row is the cost: when the application really is the
bottleneck, sk_rcvbuf still grows to about four times the size, for no
real gain. I can't say whether that matters.

It seems to need rcv_mss to be the full loopback MSS. I replayed the
new check on 12500 decisions I had traced on unpatched mainline: with
rcv_mss =3D 65483 it allows growth in 2887 of them, with 47488 in 3.

I have not tested the change on x86, over veth or on a real NIC.

I used an AI assistant (Claude) for the testing, the analysis and this
mail.

Thanks,
James
