Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394133;
	b=OaAzsOxNNNdIU2D3B+cq+hwUFthQr5TVfIeosrfQDRT1cjuLlFTl4GHPhw8QggjP7GxS
	 z9V8UDdVPPVUZ7skgdK0xWEOdJWBwyTniaN2KOMrKqrBNgsXbAgz9XFPA/ATVxcTTiPh3
	 QYg8DtB38o2nslqeJUmzZ68jF2OTx5ISs9Ko9Ivz5+SLV/lubISyJrpkdsguLXNGSO/CS
	 wjL52/11/oYQ9vaEO6ItftcanxXy2e+oV3ROVLliiXiX5jSy5kiRsJ8Mi4KOjJpzk80OD
	 L28DLTYTKcyP9jhHwdSvM6duQIvzSq0i490mSmZIeEgwxC2MNkX1PS/qrtLOGULdxPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394133;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/SWJNsXpqgSuZ7w6ZTMXbaJqeGQDEQ4gO6WssjMG9Gk=;
	b=zxL93QH2rGnfR+zGqxWaFyK4yBUOzhHAKW9wjaO3uqt/h+uB9Axkpxe+FMq7Ka1FYQiS
	 ekg/R/uy8myTHHu+mN3YdJ5BlKZIHZQC5chJivdaETsKswqdiKp8ePv+XEejysulV/93r
	 xKu1lVmKHaRmpfQMq6XwWxHmG6padmXUrLVu1fO/nqsouJyH+3WQY1tURqnyWeiLJjJNQ
	 3RGSwBw9+/CptYm5SWTAQ5Dcs5JTmqL8m1watRLovd7i8l9N+BdgQukeayGfH45XttLAR
	 48yzw3YfNavS+rI2G4gzO1UIN5UXJ2/6pdHvx/vUE0mN9OuDQpIx8I5LJdN34HneokQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KAQTg0uo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.48
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012048.outbound.protection.outlook.com [52.101.53.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F10C606A32C
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 14:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F10C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KAQTg0uo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NOmJtti52O9JIp8n0hiuMcBpRD574w2RtcY4cO2x8j2Dp4NKKq+t+DPQNv5cpF/8wmYmMrpJ9evs9hOpFkrbRFPooKvoV6kNVZHn2dqLcynlaWykEAnlcb4x/1soeCNV18kjCo9N98GoHX3YizATku+KcH3V5ZQGCG+wqANTuiPUvCd1noZxUcsRbxataYrJi7lmjwkNVyC192n2VvPVLk91+5mLM3erFg9v7519k1JJEQm/D0Ecxa0v6rZPN2yTyKSTH5/OFpk5omJoyPMZVm78AwuTbOpRKOjJ8nZYwT8XatSUl9A6AdoIMJw8DFjguOqJtcx2I++hc9/qWuUFSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/SWJNsXpqgSuZ7w6ZTMXbaJqeGQDEQ4gO6WssjMG9Gk=;
 b=uGsQSbDuWDoeHvdUApJAIrVXB+ZJUTKi6iQJhIwUNTdr9VydlpqoRBnjpFV3HxOh6xAVShXXr3szmJ9wTO9HBTubmzd24qfkpeGlxN/KO471CWX0R9Wx1bn25kXM7w1upI6jXp8bu73ddMN4WLCHQH0f9xV9PJPjZ5K9smohvsUtneovUoJFpWTh2agffKlQI1Nt0DE89Eh75rPlsy2/8uE+7V/RUVfIfzrG8mPcUrlHxAKwwnrqCT6+TF56Wqfd8xdoJiBKnefuE/sgOA4jlNPMRoKo/8jUcBpApskM0GDZPkOO54mH9Qdf+VaRF5AhB216Beyvy+nCpoGnrDUMnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/SWJNsXpqgSuZ7w6ZTMXbaJqeGQDEQ4gO6WssjMG9Gk=;
 b=KAQTg0uomRYRCPWqJlCavrbDEhHmnaQraN6q4fX/chWIIPZyD7T9jrDCEcnctNcCPrq6UtnOAnOEzfr4vseO/RR9R424myoMIH1eyHWtZErKLdiUjK46VKdYMpRFDHwen+54tfM3hiNjakXZkE95ZmrDicYy5JEY7WiI0IrKDhU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by LY0PR12MB408549.namprd12.prod.outlook.com (2603:10b6:404:215::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 14:22:08 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:22:08 +0000
Message-ID: <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
Date: Fri, 4 Dec 2026 08:22:03 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
 linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
Content-Language: en-US
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: "linux-mediatek@lists.infradead.org"
 <linux-mediatek@lists.infradead.org>,
 "linux-firmware@kernel.org" <linux-firmware@kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 "nbd@nbd.name" <nbd@nbd.name>,
 Cristian Pacheco <cristianpacheco@fastmail.com>,
 "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
 Cristian <cristianpacheco@protonmail.com>,
 "lorenzo@kernel.org" <lorenzo@kernel.org>,
 "ryder.lee@mediatek.com" <ryder.lee@mediatek.com>,
 "shayne.chen@mediatek.com" <shayne.chen@mediatek.com>,
 "sean.wang@mediatek.com" <sean.wang@mediatek.com>
References: <hH7Nnr6W9EhCwq2SF8HddxIKbaTLK4eC9IaTwiKyOGg6QZ9PPPNgQNJw2HVjwHgePGwsG8WLU86CW0XdP-j1aO6-T7jbtNk9Ge5mktmNxsI=@protonmail.com>
 <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
 <92810cdd-200d-4a93-874d-a3fb227617d5@app.fastmail.com>
 <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <2359851e-c153-4ac0-bc1c-94cddf2cb1a2@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7P220CA0092.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:8:25a::16) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|LY0PR12MB408549:EE_
X-MS-Office365-Filtering-Correlation-Id: 26b58d4f-cc1a-4bb3-8f1f-08df5211f9ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|56012099006|260925022911599003|261028144727099003|260925021911599003|260925021311599003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|10067099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	m0QMT27CE8TKiscvxtEvKrFBCkdKmwvY2mxwnmTt5wjaP4DEMXQowTOf8E/RNgqragIyjwV/DWo1TbtxVHAq/Qak3C/J9kuMJVDW7e8xdy5wgnisbLklWJ44EepbtOIReA6Vx0IfRKQxrM14SfEr+/gzkQ/EuvcrB0YEgpHPYRu+cWh7Z81Jf41m/NheVg2EV9SuWqqzXB/67c2sE4fp11lBGevf/Ljmov0jIhM1R+CccUOeef1xbdo8mgMpB3zSwUH3MS26kJADCHU6DKyTlEDgaVONyBMOt/8ssE5148xS7OEitYJwG04xVNHEcV/dLYTiF60cvAAIorsJZoVe6sKRkGMN7efXsZKO/U7Jy31btQely7/Hbb9DZ5lbuuMBsL4Nf7qVgtA3Xg51OgkuKe0CCINW6HY4qcAZcHt4nXBuDR8X/ESY43EpSKGPnimU18R0aq4SbU+cw9/L82ZOpiF9QELoe05vorCQ14K6iU6Sei6wiCVFW3NphZ0nI+UX29EVzrSObXGp3ojAZHwm+59++cbfowZNNFNqzm1y4cHg5IJtyqsueOBb3NeXg349uVw/iubQpBrKRK1MCVsb4Zi6wTvwzxCkBHb8B1E3wNwgpav1JwAM5HYIDdj8fyBWSxxI3tabCbk3Dz1xm2SPttCHJ1kKNpQvXXL+5CxCl7A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(56012099006)(260925022911599003)(261028144727099003)(260925021911599003)(260925021311599003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WVpOM3AreThhWDhveXF3eGNjbzVXakdhaXg0bVRDQzZzbG9xU2dKMFdySzJt?=
 =?utf-8?B?V2d5QkFSUEJnNVRMUitYR3BURkFtQnEwM1orbHlyQnUwSmU0bUx2QzZabXZy?=
 =?utf-8?B?YXdFQTU5SUlBdDE2YlhnWHdJQUh3YzVBN1BFZlhtaWpxaVk3VytyMm45RklY?=
 =?utf-8?B?UW40TFRqU2RWTmdJRmxEbXZFS05PZzFkeDk3TERNbjVWT3hQMW1BSTJuczdH?=
 =?utf-8?B?c2lJeU1wdGRMZ25yUVYwYkFYSTZMcm9pSzBkdzlOclR1bzUxOGJaSXh6cWJF?=
 =?utf-8?B?cnpvUDNsV1I4NXdtTGg1b2JoQUFSOHcrY0kzMUliN2tDY2VodXpteHJoNmVT?=
 =?utf-8?B?UUdZc05TajB4YXFKaVRWeFFVT0x4Yi9WR0dTK21Zc0wzYk42VG1Xc1I4d1Mv?=
 =?utf-8?B?bTBhNzFNWFM5eHozSmgyTUxkWm9lVmF5MFkvVmgzWmU2QnlNWTVNam9manVI?=
 =?utf-8?B?TkxyeG1idkhad1FkNjVIbXgvRVI2UXh3dURVeGVISlAvV2FQNlAyMEZtME13?=
 =?utf-8?B?QlZIc1NXcG5NMmY1Z2c2Q2xiYWhsNlpNVWR1NW4yOHBMS1J3ZHBxVDRSSG9w?=
 =?utf-8?B?TnBaZFBScjRYQkZmNFF3RVllY3pBMFV2ZjVybHlVSUtpYkNKTzZpT2NhUWJk?=
 =?utf-8?B?ODd1TXdBTjNPUHNGdlkvajZPSjFZYjdmU0NJekZaaE9YVmMvRmZES2VSV0V4?=
 =?utf-8?B?TG9Ta0p1YVY5L0duN2VOcTh5WTlZaUdFMERKUFFieGlyOWR5cGl1VHUzOEFS?=
 =?utf-8?B?S3RvMnFCNkdMZkVSaDZreTdZWTZ1MTI0b1MvTUxzeFZ5MGZXV0RqQVJjaFVQ?=
 =?utf-8?B?dDUwNFNzcC9YdnFWMlUydE84dTh5VU0yWWsweU15RXB5SzhlenZ2NmRXeDR3?=
 =?utf-8?B?UkZJVUJyTmd4QlJSZnFFdkNwV2ZnSDVTYlE0YlNab3dUMkhZdll0V0hpcWdl?=
 =?utf-8?B?S0k0eCtjSHFUazdBSGZCcEx5VXduMmpaREVYbjdxWWkvSnl6MXo2djNLS0N3?=
 =?utf-8?B?c0psbFJMU0VaTnl0QUZieGRVa1VnSDRKL3ptZERtd0tvQy9haUR0TXJYS1V4?=
 =?utf-8?B?ZHAzQjN4R1M1aDNWM1hQM1BvdlRUWFFpWWlTeFJpdnZZamRwWGs5ck45Qzkr?=
 =?utf-8?B?TkorU2xndUVadzA0QXg2cUtoVmtuSFY1QXhQUWwra3hvWUpJcFdHK3NKQkFr?=
 =?utf-8?B?a1lkdk5kSjlDL3QzVG53QmNuTlBibWZJZWVHSEFQOUJVWFV6Z0h5U1dETzNo?=
 =?utf-8?B?d3gwWGpzaVJQdzR1VlZERjNoZUN4Wk5LWmVhbHY3cmRoTVZzSU9wUjNOTUNT?=
 =?utf-8?B?V3F6VmpCRnRJNVFKQkZxQjdWeHRQdlUzYTE0Umh0ZFV3bnZBS3BxUnAxSGJT?=
 =?utf-8?B?Q0toSnc5bmlWYmE4RVN0ZWcySWorSHJ6TS9jZzg0TThveGJTWUJ6bzRQWDI4?=
 =?utf-8?B?ejA3Q2JsSDliRm10YkZQTGdjRHV4YjFzUkZhdTFvTUdMalZCOVN1UExIblVo?=
 =?utf-8?B?TnhabUw1emtBYjNUWFgrRHFUcmRLNjdYUTBvTWVnL00xWmZVUEJNTFlSaTli?=
 =?utf-8?B?cUdtY3U5TCtWclk3UlRNRjJ5UlZDVGJVWDM1M2c0U1VYN21RS2FHU2daTEp3?=
 =?utf-8?B?dWxJMGdHaFplM2tHWGRvN2FTZnp0RXV1RXJmaEdrN004UFpyckdBODVKeUtq?=
 =?utf-8?B?bFk5ZHVsZkEyT0RnVDlsZVVZQloycm1KMkR0d1owLzlGTlJ1WWxlaThNTVU3?=
 =?utf-8?B?M2ZBUTB6NDNuTG5RTlc4OHNqR2ZFaDloMHpxZXdOTSsyRmxkR3lsaGN5bDE4?=
 =?utf-8?B?djhYaHE3cDZlSUo2ek8vdnhHb3RZQ1lGV0phYTdPaWVSeVRDSnlXN1BzbU9F?=
 =?utf-8?B?TllkbTk0MXFlWG1kQVNRWGpTcTFKS091V0trNWFaRkc0a0VkNG00OUpZbVZK?=
 =?utf-8?B?RXVwRGdhVElHcGFKSUgzemNGNEtoVVBISHNQOEVLZStQTjFaQVYxd1Z4a0Ix?=
 =?utf-8?B?VlRmMWp0bTJGTVR1NXlxSlR2bG9zbVdpdmIyeURVTmozYWU4MWdjNExjQXJI?=
 =?utf-8?B?TW5Kd25DY1hBVG8vczFUSWJlWExzM2N3S0lKTmMxbEIxV0s5eEthRkRJOGVn?=
 =?utf-8?B?REZmaG1yZk9VOG4vTURUQUdCeFR3OUc5TEVnaUdhU2Znb2hLNlZDNUVsLzFI?=
 =?utf-8?B?Q3U4QytLK1prNk52UjhocHhIMHFuSHhoc0NEWjR6TWRLMlNpNTl3QkR1enE5?=
 =?utf-8?B?c3NLTFJmY2JXUDJ1WjJZVXM0dnpyYTJ1c0p2ZGJyT2xXSjloUXFDTmNMVkd3?=
 =?utf-8?B?WFBNNXFsRnNHd0Y5aElLYXZHOFAzbHRwTVRwazVBUzNHR2h5SUFWQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26b58d4f-cc1a-4bb3-8f1f-08df5211f9ba
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:22:08.2813
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JStrICl8sBf5DQ0FjwLVpQtDWHnUk0D4/WZRHyV56beRPKDptKfixgubswNnDy+JG9aRhl7kR6Wug0DW3frxBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB408549



On 12/4/26 01:40, Thorsten Leemhuis wrote:
> On 12/2/26 21:46, Cristian Pacheco wrote:
>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>
>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>> Thx for the report. In case there is no reply here soon, please report
>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>> for a revert while describing the problem, as this from what I should
>>> not happen, as explained in
>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>
>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
> Ohh, that must have changed recently, as I think the path I outlined
> worked a few months ago for two other reverts (or I'm confused). Anyway,
> no problem, in that case lets get Mario into the loop:
> 
> Mario did some of the most recent commits, can tell us what the right
> approach is, or maybe even directly take care of the revert.

Hi,

I didn't do any commits.  I accepted pull requests from the robot from 
Mediatek requested firmware changes.

If a revert is needed and Mediatek agrees; send a PR with a revert.

Thanks,>
> Ciao, Thorsten
> 
>> Two updates:
>>
>> 1. Culprit commit in linux-firmware
>>
>>     Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>>     WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>     20261019.
>>
>>     First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>>     WiFi device"), versions 20261016232915a / 20261016233029, first
>>     shipped in tag 20261124.
>>
>>     The versions match exactly what the driver logs in the good and bad
>>     cases.
>>
>> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>>     20261126113102, merged 2026-12-01, not tagged yet) is still broken.
>>
>>     Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/updates
>>     (the driver logged Build Time 20261126112940a / 20261126113102):
>>
>>     6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>       tx packets 33 / tx retries 196 / tx failed 14
>>       tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2 NSS 1)
>>       no DHCP lease
>>     5 GHz, 5785 MHz, signal -31 dBm:
>>       tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>       tx packets 27 / tx retries 85 / tx failed 0
>>
>>     The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>>     still unusable.
>>
>>     For comparison, same kernel and AP with 3c11e660:
>>       6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12 retries / 0 failed
>>
>> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
>> linux-firmware until a firmware that works with current mainline is
>> available? Alternatively, let me know if there is a driver change for
>> 7.3.x that the new firmware needs. I am happy to test patches or new
>> firmware builds.
>>
>> Thanks,
>> Cristian Pacheco
>>
>>
>> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>>> On 12/1/26 04:09, Cristian wrote:>
>>>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>>> completes the 4-way handshake but never gets an IP (almost every TX frame
>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>
>>> Thx for the report. In case there is no reply here soon, please report
>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>> for a revert while  describing the problem, as this from what I should
>>> not happen, as explained in
>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>
>>> Ciao, Thorsten
>>>> Hardware / software
>>>> -------------------
>>>>    Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W (1.15)
>>>>    Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>>               [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>>    Driver:    mt7925e
>>>>    Distro:    Arch Linux
>>>>    Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>    Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>    AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and ch 85),
>>>>               WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>               (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>
>>>> Firmware versions (as reported by the driver)
>>>> ---------------------------------------------
>>>>    linux-firmware 20261019 (good):
>>>>      HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>      WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>    linux-firmware 20261124 (bad):
>>>>      HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>      WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>
>>>>    Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>           mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>
>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>> -----------------------------------------------------------
>>>>    kernel           firmware   result
>>>>    7.3.5-arch1-1    20261019   OK
>>>>    7.3.5-arch1-1    20261124   BROKEN
>>>>    7.3.6-arch1-2    20261019   OK
>>>>    7.3.6-arch1-2    20261124   BROKEN
>>>>    6.18.65 (LTS)    20261124   OK
>>>>
>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>    signal: -44 dBm
>>>>    tx packets: 21   tx retries: 210   tx failed: 15
>>>>    tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>    NetworkManager stuck in "getting IP configuration".
>>>>    Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>    zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>>
>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>    Association and DHCP succeed, but TX is degraded:
>>>>    7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>           rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>           tx packets 53 / tx retries 305 / tx failed 7
>>>>    7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>           tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>>
>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>    tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>    tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>    tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>    tx packets 45 / tx retries 29 / tx failed 0
>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>    tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>
>>>> Since the receive side works and only TX is affected, and since the
>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does not,
>>>> this looks like an incompatibility between the 20261124 firmware and the
>>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>>>>
>>>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>>>> packet captures are available on request.
>>>>
>>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>>
>>>> Thanks,
>>>> Cristian Pacheco
> 

