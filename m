Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552927;
	b=KimAulL0Ze7/TLiI0+t+2NI03yxEjWYQ80abz7+1kgQLKM/QlZSgXDQQs9aX3e/RJLsy
	 IgkevBGh7swQmXyg1ODAhmWdz4h7sv4r6l0kZ0XX9WmXPzKzB9RYJEPI/KsSQTIN6x6I3
	 Aeu4gA8jwNmnLOLEHlHqdEx/d6GcUnFsyveknwomck+ZCuDC8E7qhL1m5laGIg+HypgXO
	 vUlL5ZpvbDTET+zHXrQClQMIevMZ1mZlW14iptO9LEO+HFuEadlTcj8JmorkTRwwD7EPL
	 HMZkGxi5HLmqDclfyyhZx5g5d1ANnERpSPojBNmMZEr2yMjr58rAriqmGUi4lMMyTpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552927;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nl43+QAGzherLt9lHbnCY/sXW3h8blQUH/cJTqttc20=;
	b=FfWGVYywxkSPRudRUdQrj+aBw9x0O1tnZZKRTuZ80tNH+xDDPABRM00aNM4QKztSF76N
	 dSYX7UaulQE/uGp7oUlJ1++Af+Sh+EblL38oO/w/w0MH1up7xO/yAgyV+/S8AcP2hOa3r
	 fWtmr9j7IyGmviFElEHzpIzkkEUsUVU9GjBEyJg9iePcFfAPm262Vy71A1jPWnWfi6FGW
	 sv8JpmKm/qLPcmJ2NaRmF/ZsMV060VBRUKW0dvU6V5AXhNaN9F1KZyRD7CcsT51Rngi6C
	 rw8Vq/8V/9UBR8mpzDAOPHlg819w8yevSm97aeqg6tPjjfwIYzzWSV5BudruJpSHx6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c9InKKRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.18
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011018.outbound.protection.outlook.com [52.101.52.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32110606A324
	for <regressions@lists.linux.dev>; Sun,  6 Dec 2026 10:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32110606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=c9InKKRL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jDUzlPhpGuv7PCirgiHX33mbFvnHYl00aL//V7MbscixBeO8Jgh6/c8occc4P6q/50+qgBkLFlRcSbf5UCQKmOhK3faBn3mMO/EMLZ9vFbnfclk9FrZAQndfhY8yR03+SdAuO+CqxlxNk5S3cdVi+wQyKwSx7d/QnJScn17vacLpvy4cGm7exiebxqMGK5sC4aya0r9F8MFE3zBgzGKnjLHLtXa+yddJltdwTQvDlI5dXknFadPuauMhRNSarzEbWe7jM+6unZUdWBWlNGnIhq4RbihBcowZt4oRug9N2vZQzuz22HzovBDE+1p/kwUnbj9f/iKFJF1/VFUbwwh/iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nl43+QAGzherLt9lHbnCY/sXW3h8blQUH/cJTqttc20=;
 b=IvIQeFAWtWptvB+HQB51yOeEWQWHyccjAqJgFI8hOqndjMctsQ8/oybWsXv3zs/lTYZ4axIU3DUOpkJ0hZ1hy1EwxFw4TZcIUPr6/uxCPanfEBs/SS6IhvgB/5YYlLUua9IrYTUo9hJfKoCaZHGyR0RC+ZHTFI0WBR9+npVMdiLsvszFyNZrQGS+tWgDrBkdfH3ohDx4FQtYXWHx6HZzTu+FZwM6qyrGrRewvGmfTPGciR6cby9vr6r+uZXun+f9DfOdR+IqQt9QYR/yx68QidYi4Bzv5YswR6tjZl9r2zII4CrRnJDgnyN5cdq6gqUA2nUQkmYnGpeRg1mDiAdDzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nl43+QAGzherLt9lHbnCY/sXW3h8blQUH/cJTqttc20=;
 b=c9InKKRLnyQ+ASj+wCd1KCBVn789RaVD3XlY9qWfMfEpl5SbPyM/OFkWQu0RUX5r7XC6ivTuNjTVnmZ2ePJXQz6tTP8iHr272wUpvKZINqIWkPaqxq2IKkK1OOhSXCWK4bvIm5xxgutWtJKg3nzWZIer3TKVFdKfgH2pB4ueaQ8=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by SN7PR12MB7418.namprd12.prod.outlook.com (2603:10b6:806:2a5::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 10:28:42 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 10:28:41 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "hao.li@linux.dev" <hao.li@linux.dev>
CC: "cl@gentwo.org" <cl@gentwo.org>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "pfalcato@suse.de" <pfalcato@suse.de>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "surenb@google.com" <surenb@google.com>,
	"harry@kernel.org" <harry@kernel.org>, "ming.lei@redhat.com"
	<ming.lei@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "vbabka@kernel.org" <vbabka@kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>, "Rao, Bharata
 Bhasker" <bharata@amd.com>, "roman.gushchin@linux.dev"
	<roman.gushchin@linux.dev>, "Salunke, Hrushikesh"
	<Hrushikesh.Salunke@amd.com>, "rientjes@google.com" <rientjes@google.com>
Subject: Re: [REGRESSION] slab: Redis loopback throughput drops 40% after the
 sheaves merge, list_lock contention
Thread-Topic: [REGRESSION] slab: Redis loopback throughput drops 40% after the
 sheaves merge, list_lock contention
Thread-Index: AQHdg8gEFtiiqJHhz0Win4dHMhULkrdMnp+AgAMy7oA=
Date: Sun, 6 Dec 2026 10:28:41 +0000
Message-ID: <0f8ed7b18f5c807816a8a34e811e6c5693863179.camel@amd.com>
References: <7c4f1dab201fbefbd318058cd9c7640b76af4d5b.camel@amd.com>
	 <axKEh2zzu2ijU7RU@fedora>
In-Reply-To: <axKEh2zzu2ijU7RU@fedora>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|SN7PR12MB7418:EE_
x-ms-office365-filtering-correlation-id: 08b6b63a-ff33-4304-15d7-08df5383b2e8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 nPyL5wuZSHgHns2D6hgKW31njPaUEbHDR27Ske0k13Ckf/E2jLHJsZwX5CCCpYH0bYRPRcHoq8nKZXRQX5o4fZeui6i1Ob3l+jz0faTpuo0dcbtb7QG96CKqGdkXECNEeoOuY2oDKjoVHF5c2JnERZBHt2Drmx0z2pI2zhrNpapj6suhMXy1MYLxcL9EyoUlM2EzPdqtM9tNinGf/+71LBvcJYRPhehcK0anu94sKvCi/eXbi1bJcs4ZugQawSyuBOeyD1ZVVefuIFq5GmWVy037Q9+DtccZdx+S3a+izwpOCr/TWlCITyOEl0lHwQMPJJHL5p8BRwGkb+C/YPuyE1saNuNT1AST36o2hwUQYDw4AnkXAntaDIGkm+3hA9ZD/FuvfWGArjFvx3LEML8WWwQ5grZK+rBc6aaakqRmz+d6gFG/5rccFgjmcvVaP2Frfvv3k00xgX77ZgZC2eU6XFCLtT7KL6E3jfRc8an2jSNeAEIQXt7J933nCL7JGacqSg0y0bu+PatuZb+fqlImfLEHznbshc7qQQmKgzLjtEc3x0jgNR15QdbIee2UKt2f9P5Rt1B+vnJKsy/Z7BE95AadRgtgAVTajINEw/i0XrPooDH30gJWWMD92sysTDulr9/sDHX/qHD9V5laznyC95/oOhFklM0gyw2kS8jJflA4jLT4uL6B2lQ/qMSbCquGiUsNnwtK9FTbVgszIes5RubwLuRGnr4qI9FFk95JdmU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bHRWUWt0MTFTMFZ6c0Y2U1dCTllTYmdnWEJFWlNWMFZJMys3bnNRbHdaYmZz?=
 =?utf-8?B?RkJ0Ym5xZjRkUUZYV3VJUkRERjNTajZydEN6ZG9KdWhNT1EvcU1vS1dwSzVK?=
 =?utf-8?B?NVRZSmRGT0Q1VXRveGV2dUMybXVwaVdrR2hhdVZLanlNU0NSaEduZSszSkRt?=
 =?utf-8?B?U0pzcFBMYzVUb216QXc4YlJvcThHTkVDeG13ZXFlN0RvbllEVWJIa05WNzlx?=
 =?utf-8?B?THFFWW1zeTk1dUhQYlRQbFVEcDJEakJZME82d2RjT3NjYy9saXVLZEdZN2wr?=
 =?utf-8?B?dU9LdUtxdlBLdEtUYlB4d2RWYzczZXlvUUdWNHcyNUlhZTJaMm1UVmVNOGo1?=
 =?utf-8?B?TmhGSUdtQmtzMVE0K0hzN1p3clNVR0ZzdERJdE4xOTZwWTM5Njd0WGlVS2Zz?=
 =?utf-8?B?ZEptYlZaUXBxb29rVUxudCtHVXlwd0MrS2NJdHd0VVk2R0JTZGNTRktSdmxo?=
 =?utf-8?B?TVJCRFNRdlNKM3Naa0JjWWt2ZWF0RXlRM0ZNYW55UzZtU1paT2prMGRPYW54?=
 =?utf-8?B?Qk03VG1CNW5XSXNsdWs4dVg4TGdsWE1nd0RXdUZKbEFGRFhhR3RZRGc3dU1P?=
 =?utf-8?B?TmJjVWtNYTlkQkxaTVYzZnJJNE1MaVBObDZ1RGJQeGlNY0p1S2wwQ0o1YkhG?=
 =?utf-8?B?M2JEV0E1c0pLL0VqOHNnU3p0UG9XUUxSSHlHWkpqOHNmUGZwQzg4S0hCcitL?=
 =?utf-8?B?RXQ0Q2FmeWZnU084MEg1ajNOMlp1SjdiK09UUHRHTG1WZmVRT0JqbW5vVURr?=
 =?utf-8?B?d2IvcDBSZzFnTU40U2tid09xc0k5SzhtQ0hyc1psYlBySjc1R2ttM2l3TVVQ?=
 =?utf-8?B?WStncFVmOC9RajZMZTZ4VjBJRS9kb2xkODNmSyt6dmxUcVJSaHNZNityTExi?=
 =?utf-8?B?d3pyZkhVL3ZTYnAwenFuWjg4SDkyQkd1Tll0R0tzTG9VVnozYVhxaGE5SDJK?=
 =?utf-8?B?VzkzS1lVTHZmN2xEb1RKaUFmZVRYRytYSjRTTFZGNHIwTHdBM3locnRGWnpx?=
 =?utf-8?B?QUI3MS9IdFdWWTREQTQ2QktXTnRDTi9NYUdVdUhIekV3WU1kOEsxY3RSYnhr?=
 =?utf-8?B?ck0zTlJpVkxHOFNVTzdRMjRLbVhjNXI3UmM0OXQ1cVlnd3BGN1lHM3hXMys2?=
 =?utf-8?B?U0lMNGRqN0pxOGhZOTRBZzFBakVYTnMxQVJTSXFMalp1ZE5qVzA4NERzNklH?=
 =?utf-8?B?REJFeTA0SEw1aTFaK1Q5T0xONVV6YWo3amxKUHRzT0oySXYxSTl3Zit0QS9p?=
 =?utf-8?B?eDhveGl0Y04wa3FVcGhvMWc2QnV4YkJVR0NZMGFKTXlWM0t2RCtISXcwdVpF?=
 =?utf-8?B?bnJhakRlSEcxNXhQQnBZTXlpblRCcVYvMGNaZ05iT2hzbTV2ZkhtcVVzOUp1?=
 =?utf-8?B?UCsrTXhiUU05M0d5aXdTQytQc3lqeU9Xei9CM3JDSmVUN0RpYUwvQlFDS1lr?=
 =?utf-8?B?N3g4NHdLSm5oeVBuMXk0emk3YkpLNTA5MXpPcWdLSmc3NzZqcHpFVkZXKzdT?=
 =?utf-8?B?emMyVE1KbWQyd0I1SGtvbGhsNDkvVzdQT1BGVkNKZmNLek8zU085SEtGYXRK?=
 =?utf-8?B?Tkw1S2V4dEtMWHVQNVo3L2ptTFVVb3cyUUVUNFZYVndiY0s4aU85amsrRzFv?=
 =?utf-8?B?UzN4L21MaDFwdG1UM0dqZUlackc1YnF6aGNvMXJZMlBSazdUOEhnaDU0WGF2?=
 =?utf-8?B?YTJZb1prbndBZ1E0dldLWVhjNGZuVTg4NlZTVUtnVHVRbU94SG5BQ3lqRnVT?=
 =?utf-8?B?cDRUcXhWNEJCZzkzcDhkVUFwamM3NFNlUEMzN0hid1VQK0VEWmNLZXBVYXFy?=
 =?utf-8?B?d20rZ0drOFJxdWRycTV4cHBnSjk2RDNhTTRpaTZ5UEc1MHhHZ2pTUGJrNTFT?=
 =?utf-8?B?cCswU1BVQW9OUUpGWHFRSFhDWnpVZHFFdXRVaXlwY0lhQ3lmUEVUTlhTd3RF?=
 =?utf-8?B?WHZaWG5PMzFjK2ZSWWNGYmhLd1ZLM2M1Y256TmZIcXNBRXROVnVwRURoSFNS?=
 =?utf-8?B?SXdBbUExM1piY1JaMGNKK0UvdXQ2UVpUY25Da0RTdWE1ZjB1UnppaFNCTDNl?=
 =?utf-8?B?T2ZwSmF2WVVBZ2dlVWJrRmIzNnRLSC81dHhQZnFVS0VkMDF1d1pHT3ViR3ZY?=
 =?utf-8?B?Ny9Fc3NkcllLajV4d0ZyUzBGS2h1YkxUcWJhNDFtbXk0Z3BXcFlxbnQ1RnNB?=
 =?utf-8?B?NmJCNlh2RzBDMlhIRFE1SEVzeWU5K0RRb09BU1E1Z2l1SWVwTzUwa2M5azFl?=
 =?utf-8?B?UFp6a3hXR1cxMzdMS3BEWGNyemxubW5VZFpBd3RoUENoajJZMEFDQVBaYXhQ?=
 =?utf-8?B?b2Nha0hPbVZhcnJiL3k2OEgwK1Y4UnBWU1lhbGtEQ1BDKzFac1ZSZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0622657E12A371418692F0D11F1B5989@namprd12.prod.outlook.com>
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08b6b63a-ff33-4304-15d7-08df5383b2e8
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 10:28:41.6745
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EQ7lx1d5NIGA7tGIYPcoQm1QkhK7BiPw70OqaB9OKRfnxCF2s13iQlZ5BdIBL3uLW+TwqpqcchBwukiCxBoNyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7418

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDA5OjM3ICswMDAwLCBIYW8gTGkgd3JvdGU6DQo+IE9uIEZy
aSwgRGVjIDA0LCAyMDI2IGF0IDA4OjE4OjE4QU0gKzAwMDAsIEdhcmcsIFNoaXZhbmsgd3JvdGU6
DQo+ID4gSGksDQo+ID4gDQo+ID4gT24gYSAyLXNvY2tldCBBTUQgRVBZQyBaZW4gNiBzeXN0ZW0s
IGEgUmVkaXMvbWVtdGllciBiZW5jaG1hcmsgb3Zlcg0KPiA+IGxvb3BiYWNrIFRDUCBsb3NlcyBh
Ym91dCA0MCUgb2YgaXRzIHRocm91Z2hwdXQgd2l0aCB0aGUgc2xhYi1mb3ItNy4wDQo+ID4gbWVy
Z2UgKDE0OGY5NWY3NWM1MSkgYW5kIGhhcyBub3QgcmVjb3ZlcmVkIGFzIG9mIHY3LjQtcmM0Lg0K
PiANCj4gSGVsbG8sIFNoaXZhbmssDQo+IA0KPiBUaGFua3MgZm9yIHNoYXJpbmcgdGhpcyBwZXJm
b3JtYW5jZSByZXBvcnQuDQoNCkhpIEhhbywNCg0KVGhhbmtzIGZvciBsb29raW5nIGludG8gdGhp
cy4NCg0KPiANCj4gPiANCj4gPiBIYW8gTGkncyBzbGFiIHBhcmtpbmcgUkZDIFsxXSByZWNvdmVy
cyBtb3N0IG9mIHRoZSB0aHJvdWdocHV0LCBidXQgdGhlDQo+ID4gcmVmaWxsIHNpZGUgc3RpbGwg
Y29udGVuZHMgb24gdGhhdCBsb2NrLiBQZWRybyBhc2tlZCBpbiB0aGF0IHRocmVhZCB3aHkNCj4g
PiB0aGUgc2xvdyBwYXRocyBhcmUgaGl0IHNvIGhhcmQgWzJdOyB0aGlzIHdvcmtsb2FkIG1heSBi
ZSBhIHVzZWZ1bCBkYXRhDQo+ID4gcG9pbnQuDQo+IA0KPiBUaGlzIGlzIGludGVyZXN0aW5nIQ0K
PiANCj4gPiANCj4gPiBLZXJuZWxzOg0KPiA+ICAgSzE6IDQxZjFhMDg2NDVhYiAoanVzdCBiZWZv
cmUgdGhlIHNsYWItZm9yLTcuMCBtZXJnZSkNCj4gDQo+IEkgdG9vayBhIGxvb2sgYXQgdGhpcyBj
b21taXQgYW5kIG5vdGljZWQgaXQgYWxyZWFkeSBoYXMgYm90aCBwZXJjcHUgc2xhYnMgYW5kDQo+
IHNoZWF2ZXMgKGkuZS4sIGFuIGFkZGl0aW9uYWwgcGVyY3B1IGNhY2hlIGxheWVyIG9uIHRvcCBv
ZiB0aGUgc2hlYXZlcyBsYXllcikuDQo+IFNvIGluIHRoZW9yeSwgdGhpcyBjb21taXQgc2hvdWxk
IGhhdmUgdGhlIGJlc3QgcGVyZm9ybWFuY2UuDQo+IA0KPiA+ICAgSzI6IDE0OGY5NWY3NWM1MSAo
TWVyZ2UgdGFnICdzbGFiLWZvci03LjAnKQ0KPiANCj4gQWZ0ZXIgdGhpcyBjb21taXQsIHRoZSBw
ZXJjcHUgbGF5ZXIgaXMgY29tcGxldGVseSByZW1vdmVkLCBzbyBpbiB0aGVvcnksIHNvbWUNCj4g
cGVyZm9ybWFuY2UgZHJvcCBpcyBleHBlY3RlZCBoZXJlLiBCZWNhdXNlIG9mIHRoYXQsIHRoZSBk
YXRhIGZyb20gSzEgbWF5DQo+IG5vdCBiZSB0aGUgYmVzdCByZWZlcmVuY2UgZm9yIGNvbXBhcmlz
b24uIEp1c3QgdG8gYmUgb24gdGhlIHNhZmUgc2lkZSwgd291bGQNCj4geW91IG1pbmQgdGVzdGlu
ZyBjb21taXQgOWQ0ZTZhYjg2NWM0IChlLmcuIG5hbWluZyBpdCBLMCkgYXMgd2VsbCwgd2hpY2gN
Cj4gcmVwcmVzZW50cyB0aGUgc3RhdGUgYmVmb3JlIHRoZSBzaGVhdmVzIG1lY2hhbmlzbSB3YXMg
aW50cm9kdWNlZD8gVGhhbmtzIQ0KDQpQcmUtc2hlYXZlcyBzY29yZXMgYXJlIHNpbWlsYXIgdG8g
SzEuDQoNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzY29yZSAgICAgICAgIGltYmFs
YW5jZQ0KICBLMCA5ZDRlNmFiODY1YzQgK3RjcGZpeCAgICAgIDM1LjFNICAgICAgICAgNC44JQ0K
DQphbmQgdHJpZWQgc29tZSBvdGhlciBrZXJuZWwgYXMgd2VsbDoNCiAgdjYuMTcgICAgICAgICAg
IDM0Ljk0TQ0KICB2Ni4xOCAgICAgICAgICAgMzUuMDJNDQogIHY2LjE5ICAgICAgICAgICAzNS41
OE0NCiAgNDFmMWEwODY0NWFiICAgIDM1LjM2TQ0KICAxNDhmOTVmNzVjNTEgICAgMjAuNzRNDQog
IHY3LjAgICAgICAgICAgICAyMC4xN00NCg0KdGNwZml4ID0gMDI2ZGZlZjI4N2MwICgidGNwOiBn
aXZlIHVwIG9uIHN0cm9uZ2VyIHNrX3JjdmJ1ZiBjaGVja3MiKSB0bw0KYXZvaWQgY2xpZW50IGhh
bmcgaW4gd2FybS11cA0KDQo+ID4gICBLMzogdjcuNC1yYzQNCj4gPiAgIEs0OiB2Ny40LXJjNCAr
IHNsYWIgcGFya2luZyBSRkMgMi8yIFsxXQ0KPiA+IA0KPiA+IFRoZSBjYWNoZS1hd2FyZSBzY2hl
ZHVsZXIgKENPTkZJR19TQ0hFRF9DQUNIRSwgbGxjX2JhbGFuY2luZykgd2FzIGFkZGVkDQo+ID4g
aW4gdjcuMiBhbmQgY2hhbmdlcyB0aGUgc2NvcmVzIG9mIEszIGFuZCBLNCwgc28gYm90aCBzZXR0
aW5ncyBvZg0KPiA+IC9zeXMva2VybmVsL2RlYnVnL3NjaGVkL2xsY19iYWxhbmNpbmcvZW5hYmxl
ZCBhcmUgc2hvd24uIEsxIGFuZCBLMiBkbw0KPiA+IG5vdCBoYXZlIGl0Lg0KPiANCj4gVGhhdCdz
IGEgdmVyeSBoZWxwZnVsIHBvaW50IGFzIHdlbGwuIEluIGFkZGl0aW9uLCBJIHdpbGwgdGFrZSBh
IGNsb3NlciBsb29rIGF0DQo+IHRoZSBkZXRhaWxlZCBwZXJmb3JtYW5jZSBtZXRyaWNzIGluIHRo
ZSByZXBvcnQsIGFuZCBpZiBwb3NzaWJsZSwgSSdsbCBhbHNvIHRyeQ0KPiB0byByZXByb2R1Y2Ug
dGhlIHJlc3VsdHMgbG9jYWxseS4gVGhhbmtzIQ0KDQpUaGFua3MgZm9yIHRoaXMuIFBsZWFzZSBs
ZXQgbWUga25vdyBpZiB5b3UgbmVlZCBhbnkgb3RoZXIgZGF0YSBwb2ludCBvcg0Kd2FudCBtZSB0
cnkgc29tZSBwYXRjaC4NCg0KQmVzdCByZWdhcmRzLA0KU2hpdmFuaw0K
