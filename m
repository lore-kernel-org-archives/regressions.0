Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.103.32.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798627134;
	b=Ao7NbJLXewj2nCF+bvKGBhPlHTM8135gRlaA/IZ5dtCiVD2/USoH08EipTwpGlhzUi5E
	 0EaY71LnuVaGqbGMSJOqVOEZZX2W4OWr1ESRP34ZO5Rhw51oPapGrOBWgOscVNALCTAS6
	 Y/jcB3VALmRpR/OPJzJQycQ8qZXmV/sZOS6sBBmTWYxfzj2ZC3qmgTfPUVy+f4pCztpne
	 7WQkqrLE81eClfBp2M/ye6XVOWAQD4WUqFQgJUmtjjJO/dhzDBv3lp8S95xWKRRvxxXZj
	 5bdtHrdhxbAKKHjrW4Fv0I5+bXfLuchr3PaXIiSzDcfoxSfLDVtw55Bf8BP11r4c6bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627134;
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
	bh=DGom99y5u7sQ1IbplGlG5wYrTFUJTstGPEmdvknFpYo=;
	b=wXDg0vkICtsOk0R/Drme5L/zruJTdj7XkqwGwIsQeM4i545jWNVrM4tpGhrfvTBONMIj
	 hFpY7bITSg05iqmv1zQzsgzfSqYxiTV4ra8yBqIqG7uWmaJySQk9k7TrhsjA4KLhRR+po
	 5J4U3rd7mCYJTwxXoAfUvLdC1t4YQlI3aRD8s1NlDFl8m/5ezsjcBmA7flQyRtHr+ApwB
	 E1tF9j1rHr5ec4aPz/MtSYgLcF/zV5U2IFIBoRmgVQyogE5tQJgD13j3tIlJ2HIThzdTy
	 yUvIYVAI+LLu8W5ZYkB9zjN1hmk7iOhWIl5LKnvnOV7WaMCJBpCgp8eMbAq8vRdgAdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mGoH6iCa;
	arc=fail smtp.remote-ip=52.103.32.9
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012009.outbound.protection.outlook.com [52.103.32.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81113606A335
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 10:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81113606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=mGoH6iCa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T0SdA60rKHGHzrzAAQDn0jzbyIA4XnMXFM/beeRJ199MePeiN/CVkMI2TG5zfLvHx5HrP5RPmLb9h2kL10uXo1rwZQNgkfogVvboxZ7r7ErK2MMd4anzg1XBpL1dUuw3GWfYynE3wsKSsFO0XHjGRH5JRGtTNCBU2qmIIdgvgwDwYWaFUekn34yyGZLfGtvQrFPFxokaZXryb9H+F/lQMueR9p9pUWNo96pv6QJNJQdXusND0fj//HAUxo26nwcBlGBK3IduiyjzcUsyVDChk5iSUTNFjsL2xYY+kqg2vppLVtqk36WjriW5ywwr2utOov4qR5lGVjQtN69EW+wyXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DGom99y5u7sQ1IbplGlG5wYrTFUJTstGPEmdvknFpYo=;
 b=tIgYWarYQnhHf39dQlxw/kq9CbK5hpbQg6rerm2cdxNhTsoOFX/QlWD9s/SvXnyofCOviurVkcPsH2gn/4Z+Nj5Se+WyFLl1aidN+TiUnAHxiuVqa4h1rEWSdSa83tWqCskM1/9u8gWOjQQewPJIY3j8ZNnYJ/GNI9Kt5VAL6nhexcvjt3Do+JPtvmr765GXFEt7mNxB2zd5PHt0D4FPnnMON8tXcFcbk4xzf03TqWyBriSRZ2UH3KSw+OsxGCqgywlW2uKPGm5kmERfo4Zmq+nf5brZTPp1kIiQIm6KS42vhPe4KPmqxhxQPsS7XDyRe+nx8HQ8tkHLm7ra3q8xnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DGom99y5u7sQ1IbplGlG5wYrTFUJTstGPEmdvknFpYo=;
 b=mGoH6iCaHcUPrxr2fjtr5GNGwxC+hBLi6KC0TxXumWajENMSn17sL9wqGUewAjN35FpE/qQSHIakG5O9xP3sLtWfR3+On7tNRWvDrDJWLE/35UCU8C+HnEeeIkpm7AZCG7YA2CV2YNHRA/PU+XUZUjYoUAdqO3Q143gXF6en8TmaoOI06kFEUaIRBoQlzBWnHM69pTosLf4OhdObwM98iY4eF7qvnE53wcOccE1RQ+I9Ih8B1P/i7nrHcC9rROWq29Ea8cLW0NcMwwFCmD56Kc7HBtZOn5xTC0n76W4uGTpTjVUjO/Rzj/f8epQ8cX2vT8yEp2gskWw/OLUnDhj/zQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PA3P194MB2859.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 30 Dec 2026
 10:38:50 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 10:38:50 +0000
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
Date: Wed, 30 Dec 2026 10:38:50 +0000
Message-ID:
 <DU4P194MB2971DEDFB6F1A81600A73242A720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
 <20261229144606.38012a6a@kernel.org>
In-Reply-To: <20261229144606.38012a6a@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PA3P194MB2859:EE_
x-ms-publictraffictype: Email
client-request-id: 75f975bc-4cc3-44c9-b1f9-aa22784d7c55
request-id: fda4d6ff-fcc2-4e61-6724-08df66611777
x-ms-office365-filtering-correlation-id: fda4d6ff-fcc2-4e61-6724-08df66611777
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/IsZQiT+EWsh7FCPSvvK3O0aSv0pfsdZ665+XafbGfqgAtdiVtRk8erwKxWrmhWa7jTM5SGUu/dC5JsUzDeQzns3ccZGThnvzN3xEQeFBCRjyHDXBEhpbSQJKqFwrxgPoOZp4s4PJXG52QoEvcTYDrsWzMCNRMZ1FYWiLvl56v4mHscWklTkmrdJmXlMvkjhqcEdRTQJFy0lTKAsmuLytUVTS3xTkPq+drxmOCfF3jPpvBbP/dn95zIf5tv4MRDbpufr5uNuDpeYqRatiCqqgZvJm6QhSdyQcqC0qTFfscV5o7yyjSGgxv85+1v+bR/xk26w5G/oB/oZc/KXiVqhdS8jZUb5GwaRSnqyGy8sMby0VGmHezoRVRF7iL8IqBopZDyBHT5JfEekEKb/8YtHVZKEUsn8aAki0o7H1QyXQGFiRPGDV0I2GYlZhIhwjK1Nl0p1MH3/yan0+NQ5Dzw2aFnOlqgQqivWwMOBxixiTeYNROVOM8OByhfICsRck2nderFVVOjtIB2NFsGNs16vaqCcLZ859JgLCdoHbI+JvCkRbU1b+nEjAOelH84eYjtMU8OimATTmzYVUhQMvvqx5VyIyBAR7dBNDXkYtAGIhAmqPh6MLOGldPPvMprrFIJfWohmeZEmAOmsLo7W6hbX68/SOGH/pwcNiHM369g/urIiBT5IXd6aN6dZeOOCreVZIl/LvcmoRjuozgP0/POhkUInsmIt5kMqS
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|261223233016899003|15080799012|8062599012|31061999003|38102599003|2604032031799003|8060799015|19110799012|37011999003|24121999003|25031999004|22091999003|24021099003|55001999006|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?/QygB/BXM+XwPLNeZON8Veq9vXr4HO6n2vyGo9oAbqOiLCyKjOGA0U55e3CN?=
 =?us-ascii?Q?tVMY+Wn+C5JD6uH6WihsPPxyL+xf85XXd3wKfKV4uUeaXTqOoXgrxcGwSFso?=
 =?us-ascii?Q?WXVwalPy1UtCgloBF/xOKCKKWL6MJvK/0UvSa8hfZ5OURWTuJHwcDjDYOnN0?=
 =?us-ascii?Q?xiv3W49vxL0+gdve4B3tsK5YcB9n+AAZ7euuQqiV2MwM46OKl74DLPGKx5xT?=
 =?us-ascii?Q?ZE0NhIi6k7ypKU0CfFZsBOXQEeR086Ic75yrUyCNp9bu678EOKqRgf2IgO8I?=
 =?us-ascii?Q?hk9r9SYJIQCSuYDZcSygleYHjp2UkBhvvvjFQd95BFtSvA3PbCEfNqgYfMkB?=
 =?us-ascii?Q?3sP9mltLrTlodc/I7NsApUhMSNnB4saGzfw6PAK/w0CowUMpEGpItmJ8mHrT?=
 =?us-ascii?Q?gLQrzbjzG0+zBmlnpxK1Zzs5oIh1CXWcHjgN4L/JJ3JwpLapNWGuHBBVJilX?=
 =?us-ascii?Q?KfAWQ1/CAVjC3m5PAhpylBgEW9okllY/ZrZKzZZWZVSODUecw337c58pWpAw?=
 =?us-ascii?Q?LnRvxoE1X6kfAbbqvRJbkTJZpAA82Y2lqP8Y1yZe3bls0/7bOrxhKStKRTnX?=
 =?us-ascii?Q?+WyboV0ZZcjdJEcMKgJ9Uoi62kgyvZ6zfbNH9QdMdDZiIDm+vrnt5Dkh9PBa?=
 =?us-ascii?Q?LDyw3ELx9QZVzTSbAULxQofYWZrlzIEz9O5tKbuH+a8snLFw79t8UrKJCOBw?=
 =?us-ascii?Q?JQ7m3PbGsw4QI1tVunNl07zKEqR08RZu9/J8K2D9psKTNU3o9rdHcKVMht9K?=
 =?us-ascii?Q?kq9EWiLHiPMjaSJjsquELXgST9XMACU6HsOmQqmBa+V2HajThNkVvDp709CV?=
 =?us-ascii?Q?j4XZjItgIJ6GTGhS0hhMzjBSm+drXM9ABMs9yH6jBR7ozDvdCNdkuw52CQ1o?=
 =?us-ascii?Q?Y+Uxwg/2g5CXZ3Td3an3TScgz4/MbDcuYwk+0e6dQytBULCihCAwpP09HLpa?=
 =?us-ascii?Q?iuFnAA3qq504HjHk6bnc83H+heXtvGkTuPPtzzUfZocnPhrQx5kUAfuTjuYs?=
 =?us-ascii?Q?OcxR4NFIPzzss4RYSIV11iyqESv5DHAFFAOwY5XyfbZBNLOZwKITFi9BX/Vc?=
 =?us-ascii?Q?NsGCOYMHpvOJ676VORQNhGDd5m4Ye1kqvP9x2qexas0CcM1tBGDG4cx1qSW4?=
 =?us-ascii?Q?SywMQJFUnsB3RV48STVY49Z2cyU6pYDHWZAqC9eHrpxThQMyZ6Jy/3s=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?kgd2JS8oUVtbYXsfQFQIAooV17Pj6KJBFtBdz/BRqQfFsnMPjjUiQ7fJq2XN?=
 =?us-ascii?Q?8metlQ6jQp9NyUQ+o5ZTBVzt0ZIIiI/KrassfGCVJ29Dd1jzygeeBMCU2EPT?=
 =?us-ascii?Q?afp80mpX0A5l6wwAGGvqpUMVpiTDBQOwjyvODNKIIZXV7IugPCW168zccs8P?=
 =?us-ascii?Q?lyVyZV5Y9ud7u1s8O2NlbNhH37j1RYDdT3zy+0P1tNQB3cSN0bcl4XI5t59Y?=
 =?us-ascii?Q?5X9bx3/MgxK7LOMdq/J3bVLHioeRiJ//P3XQVsX+DSVxL73JoP+MiauLOVbe?=
 =?us-ascii?Q?v1J8sC45bRupW0xkeEHIZ9a2f3ldDsC5bhaT6p+WkaXRG9RGTsFj/A4EgVVW?=
 =?us-ascii?Q?RpuknmJhoK9/Y+VDtoQ3yYBtVsZyOcHwlrl8W796OhMA4BbbrgS5xcSedZEh?=
 =?us-ascii?Q?uL8I7Dra8ZWzMRPC5IUssWiDYRA/0IMUzs3pIpPpcfFap2qgf6KYgNjSuAel?=
 =?us-ascii?Q?imhGG6dy3TQNIrgy7MZJET7KT3Q3G9ZSWk1wmi4C4NB345+iTvmOFZBggfk0?=
 =?us-ascii?Q?MqCehGCLcZAggiYtFTjfeHU/6xAklL9Jl0J02Uco3hOAoIsKXHtSg1kN6VeC?=
 =?us-ascii?Q?LCZz82g6vyucRFb3g6fjsC6uTG8cmDlb7bPqFiBQgtg4HExkXDKChMicIS0o?=
 =?us-ascii?Q?krCS0U7ck4EIAtv3jAodyWwbImOZ2q9kyDyeYgdvcurdL7rh2TyjUL//H1Cv?=
 =?us-ascii?Q?POCKFb17iOerWuLqgDY+O1vbUHDNxe96zuRDvO3vULHu2GsHq8LH2yja9oWF?=
 =?us-ascii?Q?QiJxzDPUvM67s23SDNF+TWSqDjDXQvT9UL7bNQcHy7mdtRXt1RqGthMQeXT3?=
 =?us-ascii?Q?pjWe0rwlGRHb6M0cU2Wen28Cu3ldpy525CCTlrJtVGx85DNhFU+02dO1fxvb?=
 =?us-ascii?Q?TiBsQPmGVN3KmvDhU2p1a+hqBKomh4nIQtl+Z2U3RU0hplIRNQmW44yanK6T?=
 =?us-ascii?Q?yUhuFrWmAhKytVMqGnL83Y06HYnX7dr5gqCMwxyexX1nhOjAyXbHqQ+TMe0h?=
 =?us-ascii?Q?/GLt+yxtlDz201dQ+c9DQDQxlftiSqZBQ6LVB1xBSmBCSMof7KwMO0036v2c?=
 =?us-ascii?Q?8Rejut5/67b2eYju/71Z9Xw9XsSvdxomLOYDWjR00HmVGwfeiFTMBdqRkckV?=
 =?us-ascii?Q?FJeatCXpA37uFJZwCC2kP2j3tWji/dnh6QMAd0lYJy3phaiD0qOr3+9veffO?=
 =?us-ascii?Q?6rUcRhZw9meOUapcuo/RSvVTSLUtP/gEKIr+2wJBzExFlBbzwCNZJVoZyfae?=
 =?us-ascii?Q?1LR5vzj5fsSY2vhIFQEOLl8s13XLWnCOvt0vMT+EyKW4n3x0snMpJFVxK0M1?=
 =?us-ascii?Q?sAfbKkpuQSsp01SAe/lXKO6UfC16qxWd9qYndEsdst+o6PH9HxHVu7HbVDvi?=
 =?us-ascii?Q?n+lyWzwx97jGaUNagg8pxlhR0W9h?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <2A753EB43673A04EB0366B557FA75F71@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fda4d6ff-fcc2-4e61-6724-08df66611777
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 10:38:50.0838
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3P194MB2859

Hi Jakub,

On Tue, 29 Dec 2026 14:46:06 -0800, Jakub Kicinski wrote:
> Does this work for all local connections or mostly for loopback because
> loopback has 64k MTU / MSS?  Similar thing happens on veth which is much
> more likely to have a normal MTU and IDK if single MSS is going to work
> there?

I tested veth, and it matches what Jiayuan wrote: the 64K MSS causes the
stall, not loopback. Mainline a79543c10b20 with and without the change,
arm64 guest, veth pair across two netns, default tcp_rmem, 12 runs each
over three boots. Median Gbit/s and median final sk_rcvbuf:

  device, read size       mainline        patched
  lo, 1K                  46.5   128K     56.2   647K
  lo, 4K                  76.0   128K    133.8  1302K
  veth mtu 1500, 1K       48.5   291K     48.1   228K
  veth mtu 1500, 4K      121.4   914K    124.6   892K
  veth mtu 65535, 1K      45.1   128K     56.7   646K
  veth mtu 65535, 4K      75.0   128K    125.4  1302K

At MTU 1500 sk_rcvbuf already grows on mainline, and the change makes no
clear difference. At 65535 veth stalls at 128K like lo, and one rcv_mss
is enough to fix it. With 64K reads I saw no clear difference on any of
the three.

I did not test MTUs between 1500 and 65535, x86 or a real NIC.

An AI assistant (Claude) helped with the testing, the analysis and this
mail.

Thanks,
James
