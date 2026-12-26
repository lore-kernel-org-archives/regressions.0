Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798282082;
	b=SZK2N/uCRns07POg/JCF63+a11946+KeXEdyFpknz67rFYPZtEpgbWYGFLuGoDlhfdVz
	 /eFbbmS/o/no7tcfLTiOCc884JPTkkhNPsugPs+5SgBYjYeHe2B7TtWGALkyBmWvSKt4M
	 zgFEIHSE/WHgL9bpirBIIZGscFCY2x6/8LSXh8c3FgehiUfi6z1c92eO+4W1pVyGPXf6b
	 4BO6LyAl/R5C6W9ZbNf6rw/JEdnDU9XRcbIu/bTom7I24ADx+lmEGVP+ssjQxoiRbz2M9
	 ZG30VL61V9wQbNwVIWNlEUdfNlnHts02CelNoUVvySfIqyJ1SSRdjTbqdL4PvpbN03g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282082;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=HPuRQJuKHdTk42SaCo5f8XAwvl02JHEiXADtE7NnK0I=;
	b=ZwTZcwQwB5ZNyRN45VzSpNo0i5ERNxd7jF72QZXdM7vR/ChygZhnHG1Cf2rrryu/rptS
	 IMXyRgEYDXqJxdYH6eW4OJkfx6Sa9ybG/pvu9jxymfZ4mF3OHkBtQekZBGG2/4Vg8syTf
	 so1u6swy/3Tam13LPDV0jQ4XFq48k1AsgXsDxQQitErza2ZI9GblFRpnlV0X0wYLjALdc
	 oLfx+W0hUUkgrWjhI0qi6x1OLwBr1KvEjthkteapqt/HBzlIEnte++4dEYycJx065sIOm
	 LuNRcththM+1Av9rBdovuQ2SVBdSRB7mmEPt6gxVcpNw919/iJSjmNjoW4tbHIQsPsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GsL5nW2F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.37
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011037.outbound.protection.outlook.com [52.103.32.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FE4606A31A
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 10:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GsL5nW2F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDVtYpI8/YgbxgMnEr1rVdCK1caxsE73PB5hcs3F2kp7Ig0VnNsmtsnWV6J7ei6xwdiyWRbqvIAAh/JScubMz1fCZmGusPU8k/XAjjxIWa/ShdB0RxrDfpXtNrZM6IKgD4mlNK81ZuMa6mHSgUDd8vcQ40r2Qkax2vnaSYK4bG8uPan1PNTPSP3itrbZXYELxtSik8oxHvLi2ake7WrzeZW90C8ub4xz+gcfEBmiEp8ardr/ofN2bTKteRC+4dBP4EBJ9Ltx4W47AywSc4iuIxg0QwuykpBGTSW9Opi0r78PG+wP2EJJ8O+hwOkgzxjJ4q5qFJJdbi1zjwZZd9h91w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HPuRQJuKHdTk42SaCo5f8XAwvl02JHEiXADtE7NnK0I=;
 b=gsYh6Y15mo4LO3S51PNA5+Mgi9+mtCOpk86WxxQ8VSsFezMpZakXwtENPQigNSO8DUz62x3D+nrdXPqPR3/7X+cvJqqpQhqNI8Cf4GIs91Brz3rQqw2Lji6V3nUAzxbt4DPvAHOU9EDdVYo+2QCgYRTifpWRj8eVyGxefKraJz5Y2hcVvccfylWWT7cG+ZsQ7FZjneDZgBcM3Z4CDIvuSlgjqv4QmDsS58lCZAleWnVP2ZvHC3oZeEOoR/iAZ5D1mu8IrJpLl1r6AeZYjSPEDRSZB/cYWtdDnRMTuIFSqIBnsej6mxeMAihYiX1qQDSURC2+A216uMuiFtOkySKcEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HPuRQJuKHdTk42SaCo5f8XAwvl02JHEiXADtE7NnK0I=;
 b=GsL5nW2FZZK9Nwnr720o1UrcuVjvfS+pxOjWBpjhJbaks5zroXjc/CnOlgNv3bKxBHiP96OET5kNhQLbyOJoBSpo/x9tA+37YxdEuDKCwjl8MLwqdZHGo9rRk/OzILpHbhjwvrwat3k1Yrz9GtsOb7xwde2TurGCcNf+QolflLLo0tJic0gzf5wvUJk5LpFbTJGKRLeMtAs/8YLFHZ8emyJ8as5zzqyMEFcXvNKpOefFP3NR/P32Nl3q8AxzJzLMhNn+qrOqXTCM9ZfT5jc4QeX/I0gF8ApDo9alnw1OwjYvhbnirxZxw9jC2KtINEdF9YO0VVNuFd1x4ZurUU1lQQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GV1P194MB1761.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 26 Dec 2026
 10:47:58 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 10:47:58 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Eric Dumazet <edumazet@kernel.org>
CC: Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima
	<kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [REGRESSION] tcp: loopback throughput down 38% with 4K reads since
 d59fc95be9d0
Thread-Topic: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Thread-Index: AQHdlSaSa3mOkk6MYE2c2/hiRZXqmA==
Date: Sat, 26 Dec 2026 10:47:58 +0000
Message-ID:
 <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GV1P194MB1761:EE_
x-ms-publictraffictype: Email
client-request-id: 139bc7b4-72c5-451d-85e8-3c2b802ebdd7
request-id: 054b1b7e-16d5-47c1-1959-08df633db4dd
x-ms-office365-filtering-correlation-id: 054b1b7e-16d5-47c1-1959-08df633db4dd
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRUC8H2OlY8F2YL49wesb4Q6HzxERLfiI4YuHLgZ6MpZRAwZH8RjPoBaUGQu3udWJVaMiVBliOIdmJYNKdOhSkWo6Xt0MbsPvpoDKkpFz3t1JE1wbT+Ez0hvT/H0f2mH+ARoUIh+hXj4bjwSQNZUeDKBbgzn/Jk2e86Tdw7Yjq9ctryLs10A2wkqANIg9XjZIrD9tIueAw+Ye2ZQX+XAqdxPB2cYRFLWvHrDyQGoU/K+5/JdNVACZhfDxWNstZS7765hP0d3RpMKCvNUEW+YtHSccfyYQdax/5RW6d21tunHhcgzY5KAfwt83/QJ74S7ggUHV4pN6dgWVpwHP4E7Y4UVaouQh0DiTBtZPWYC2ML7oBTdOorcgFkXB8C6sJuus5Dj0NDrNDXbwTsWxqLzoTRMDllsGc31kiKvCZkufgLqArgL7bwa+gN+0xkjrX4WJjcoSxQxesct/gQHyWmI9V54EzIy0gwWTs4OJgyjspMEmrHpbSiZqKy8Mk0Iaib9o722JZ6vuKf+RZZB9tkMX6M7moqdZaR5FV6Exq2bVVX0/WylBChyfFUUMGf8KjNyYD9/R1oPTVuDEVgyi986pyEeI2MPxdJH9hLlFZd8qRnfdDXVi1D4Tr+5m4b5Qh3N9mIriVkbwnOhXlwt9DG56GvjjilAihpiE3mcUwXLeYPpADO2yg8J2I6RsbyfPetTKb4W3uN5mpJ6ZO/8nil/TSDBocuJ554wN2I8JrAA3gHrM=
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|55001999006|24021099003|261223233016899003|15080799012|37011999003|25031999004|24121999003|22091999003|51005399006|38102599003|31061999003|8060799015|8062599012|19110799012|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?QM0tWtn15pwvv1ozQLclcCdUMiTWJYIlPKfkDlIUYc9v2zeh5HoCmZioRT7d?=
 =?us-ascii?Q?rV1cC8AofTLUL3udEFRuXvYRj+8BpK885JTNR3uUmelrm4HddwowU4oJ1Kew?=
 =?us-ascii?Q?Jcz3MirE65TOmrLXiTcs+2BtlZlZS1kqrwE9G9Q5qUs31VdwKWC/LrlsTUZw?=
 =?us-ascii?Q?swls0YQGTzNl3V6DnjI2NZPPTzDwgNZYU2wkRFVc6o7+cqy0Be6A+qlN/+wU?=
 =?us-ascii?Q?1HCQk9CQDdrfmEL1R0ZUOmYxqpZYIip4tAQiORXkpFbwwa7msiwoGkYe3d89?=
 =?us-ascii?Q?EYyyRNbJ1/HBUtMoBmVRcn2ZtbpbUljHBxxDkl0xronuU9xthpMPQSB6flOs?=
 =?us-ascii?Q?Dh38NTvSlawg8bBHeGjaG/Ti1smwdU6sp+SrAeezw56P5h2GiKsO+yVrlgvP?=
 =?us-ascii?Q?Ia2qsAbM/cVMGkL7mWH7Cy7s5r5nm1C0hAIWsWufr3CT/viN3rBpla2bRYAn?=
 =?us-ascii?Q?6LeQ+9A6cXNY2rqtIExT9KLxjcvz0VVQO8JxAFhTMivIJtpunr5foXbvJ7Ak?=
 =?us-ascii?Q?G+SUFttjQO3LDqG+2aSUuQmZd9n0n2gUyIwG66BZ3YSTgVof5h27pm+ESHzY?=
 =?us-ascii?Q?gCBf0/Gqg+yxH7bOO3RlksqUJjyFCqUwHpvEBDy+9nQq50ofN8vcx3pLM4nl?=
 =?us-ascii?Q?4VBF9gn3MXDi0LGmxlfQkr0FFN8ok//l1jb9Oq5XZKtPzmIrg8ft/V5A+Esr?=
 =?us-ascii?Q?kkkOFNN3okZFoBIl32dIK0fbShRd5/z+oxvqZFJllm02rDuNUZuSrChVz2X9?=
 =?us-ascii?Q?1B0Izx+YAaTpMR7iocYXEAQPOAa8wBrk+tlZJLq9mg0oTsWXMiUEoGgtF7aM?=
 =?us-ascii?Q?wvx0MkWwXePSan4/GkimPJrWuYkUSBXLW8QEPlA+IaVl19GB494JALaYmxLL?=
 =?us-ascii?Q?KtVAGvxWIvUvDlgn7EUne15Y/59dNWVSfCT9fHUO7RjId4aCk6DVF2NH81G+?=
 =?us-ascii?Q?ByuKXjhx7FMApm/wvzk2Jtbrp+aCfJyo5phyqszM4f7axOGjOKKMEhjBkwwx?=
 =?us-ascii?Q?34m4lh1jKpQm8fXrOMeXnn8zWdpJNxfjuiZHwYmJ9NNQWEfgdA163T2vmAw1?=
 =?us-ascii?Q?lj/cwsS+oYKDmEgNonBHG2eP3amp66XRrsFIfsIdUWrM3fcDO4joO3bz4kY+?=
 =?us-ascii?Q?+h1MoJUwRu9P?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?SVKSNnlj73+aHZILyLGjo52K3tMmjUxV9vc7ClbEwOOBCzEoJVNcz8MksKz1?=
 =?us-ascii?Q?O+wPmPl6r3fTIZ9IeaPGHtJdJRXIFl/PfFV+nDafb8iiAG3XZTc64jZ6+ZHm?=
 =?us-ascii?Q?NyorTJhJlW/DsBX1t80N13zBrLOL1Phn0jwVuL2zBx+5Ao9oiZhJygfuyBW7?=
 =?us-ascii?Q?a1HxPgEjXxzRLVO88N5nuc7iSqW/+L4rH9LtxHArjBuhpxwP/kkkVPqokrNQ?=
 =?us-ascii?Q?8V9wGrqTPQbtxv7jUI5dAWNdLH9i8WxpXIaYzYAG7Vl4GEYENGx5xP/zwrdl?=
 =?us-ascii?Q?/1K9ug8zcO5p+Lor1iaRXdlDLxVPB+6qW3jdRoUGQZBx0eoZIb288BR+zylA?=
 =?us-ascii?Q?QTn1hH7RXMFushOVFGr73jOS4cf9OR/NEw0Nv78w6lzTK3MOPryVIZLE91Bx?=
 =?us-ascii?Q?jEj9pSK0IsGSuRiBJQ81PNklepcUQnmjIybDoTKORGGN1F1iGI9UXI3FZh2Q?=
 =?us-ascii?Q?tcDp+MRI9dA/BeNboCPDXbTJeYChu+LTbDR54iuxJKyOqmrBCLPPvrnONleR?=
 =?us-ascii?Q?zBS/+Xoin6b/uS0qDymY9WVi9uVX8OSN0Uwn3WvFEbrhMwkkUpcSlLiCi1vS?=
 =?us-ascii?Q?C/sQh7KXqNH6fAwYtNP9LE31FNP5mAro+ct1qih4f+0Bn5gC4VOMgsppdKR5?=
 =?us-ascii?Q?2xTk5jmqzHg5B9hosG5vJg5eZbSd39lzAJ7FMW0SmSLMs7ZMO2lsDwOQFkEB?=
 =?us-ascii?Q?9f6j9W34rQ0aVfLu7FY0OPN8G7fUdD/DBudsXbJg2q5ILWKDMhiMz2pZkKMM?=
 =?us-ascii?Q?ABHJq+1eGZypClt3SEIR6dnWtK7k7u2Rdb0/dEcvFiiwM4PDJmYaTj8qOFgg?=
 =?us-ascii?Q?VMe/bLp01D62VHvxeEJIrcq73WT3XrKaw6+6tpB433lPIPNmF2jFvF71YeRI?=
 =?us-ascii?Q?9YvDS6kU28MCK+VcdpnRH2raC1hA+H2PR127ytDceaNE4ZtO4UX6eU/rzfxV?=
 =?us-ascii?Q?4HX+Ey6sQce9ltaWUAcM379Rz3Pa+PlDSCso0xUSSbkuTTjC7NergX/CX4qM?=
 =?us-ascii?Q?JAxgz3Zu7H5tsplIMWEn9wW6K7wnGUpJksCmYfz1o1/cKHFCC+non/bXSMJ4?=
 =?us-ascii?Q?6yOrhBBl0sIraZIhs1pczyI74P0sMKh+8kLJFeHt7KVImegO/7OCDceQ3X5Q?=
 =?us-ascii?Q?/z06dcKBg+P2I1CHuZX2N8+oIcRNktNE8iYMh1ZEN4s/527GNaLF9qsAbfPx?=
 =?us-ascii?Q?RI+auUymQUO8UjLN9OUeh8Fez8jfdxaHsqzdg5D0Y5zoGVTUW097/ZkGEO+F?=
 =?us-ascii?Q?GUYtPIbG7chcGUNAqSumKyFDUBFJP20bE4yfcASfRkvUv2y7apptbH0EpRqS?=
 =?us-ascii?Q?/uGBryX5ISSS+PGHHi3VaIvbgOiMoV+lEeKwegY9pbeMgU/xsasigJRL4hKJ?=
 =?us-ascii?Q?u9SlLKdQT/FDGwpVOru9k3tagbMO?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <D31E6FBB93F01D46A0BF0B34828499BA@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 054b1b7e-16d5-47c1-1959-08df633db4dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 26 Dec 2026 10:47:58.7670
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P194MB1761

Hi Eric,

Since v6.16, a loopback TCP receiver that uses small reads is much
slower with the default tcp_rmem. I bisected it to

  d59fc95be9d0 ("tcp: remove zero TCP TS samples for autotuning")

This is that commit against its parent ea33537d8292, with the same
config, in a KVM guest on a Xeon E5-2698 v3. One sender does 1 MB
writes, one receiver does fixed-size reads, each pinned to its own CPU.
Median Gbit/s of 20 runs over two boots, and median final sk_rcvbuf:

  read size                    parent         d59fc95be9d0
  4K                           30.9  1365K    19.3   331K
  16K                          39.0  4015K    25.8   419K
  64K                          38.9  7411K    34.1   582K
  4K, tcp_rmem[1] =3D 1 MB       30.9  1260K    30.7  1061K
  4K, tcp_timestamps =3D 0       17.4   329K    21.8   395K

On the slow kernel the 4K reader is only 74% busy and sleeps about 1.2
times per MB. On the parent it is 100% busy and almost never sleeps.

Mainline is still affected. In an arm64 guest, 4K reads, 10 runs each:

  ea33537d8292                                   116.8 Gbit/s
  d59fc95be9d0                                    70.5
  a79543c10b20 (mainline, 24 Dec)                 75.2
  a79543c10b20, zero TS delta counted as 1 ms    121.5

What I think happens: before the commit, a zero timestamp delta gave a
1 ms RTT sample, so tcp_rcv_space_adjust() looked at about 1 ms worth of
copied data. Now it uses the window based estimate, about 3 us here.
In a trace of 12000 decisions on mainline, copied - inq never exceeded
rcvq_space.space, so sk_rcvbuf stayed at 128K. The parent is just as
slow with timestamps off, which fits: it has no 1 ms sample then.

So loopback was fast because of a wrong RTT sample, and I am not asking
for a revert. The smaller buffers are clearly intended, and with a
receiver that does heavy work per read, a larger buffer gained nothing
in my tests. But here the receiver drains the queue and then sleeps, and
the buffer still does not grow.

netperf shows it as well:

  netperf -H 127.0.0.1 -t TCP_STREAM -l 2 -T 1,2 -- -m 1M -M 4K

On a 7.0.14 arm64 guest, six runs each, this gives 57 to 84 Gbit/s with
the default tcp_rmem and 84 to 96 with tcp_rmem[1] =3D 1 MB.

It is not only a VM effect. On the same Xeon without a VM, running a
patched 7.3.10 (xanmod), 4K reads get 6.9 Gbit/s with tcp_rmem[1] at
128K and 19.6 with 1 MB. I have no before/after numbers without a VM.

A veth pair between two namespaces does not show it: on the 7.0.14
guest, 4K reads give 80.5 Gbit/s with the default tcp_rmem and 82.2 with
1 MB, against 71.5 and 85.3 on loopback in the same run (medians of six
1 second runs).

I only tested single flows, and no real NIC. The commit was also
backported to v6.12.35 and v6.15.4, which I have not tested.

Is this an acceptable cost for loopback, or should the receive buffer
still grow when the reader keeps emptying the queue? I can test patches
and send my test program.

#regzbot introduced: d59fc95be9d0

I used an AI assistant (Claude) for the bisection, the testing, the
analysis and this mail.

Thanks,
James
