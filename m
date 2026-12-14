Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255821;
	b=Pfsz95WUKXqzi4VWy0t1BqXkSxhdKEZIRMpg5jZJKz9fEb2ohRoqLm8mRN5d1mjs7H3f
	 49Pvr0tKo60/HzSDZ92zIztXBHgRQHa+S4sUuIw2czKbqjfn1PBVN33ExqQd6hhVlFwZA
	 mzgvn/GsoPYxQi9mu8TggDGMfQ5d/HymLSOaX4mxV30yCYhA5h381L2ejaeb6bXn3hJue
	 dQjcGZy7P0/lMn0d+3swJMM96vXX5MWRvfnPk+g8HRt8PWkR33HREuOOH9lmq+kGvVeLx
	 kQzert+OFj69JaORxP0UimyTnBWtAX9TejpCxwbCYBX5PQ8sIwM+g3nabrq+upX2sng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255821;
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
	bh=9Qz7zq1XGncMej6r8tojs9CJeN/nD/si51SefZc/jmM=;
	b=EZEZHJfUV6PrqYBbdE6Tg5dgbncAfUEyXHbq9gqVZVsZkWEg2vme3Efyr0XSu2Y5kv3A
	 yEONWGRMouD0RQfNXl2IAxcUL/4CMHiP0DAQqCc6wAkMhvysl2IWyUoKK43bf9mZYNE2H
	 a/stCxum77yxoDkjb7ovloBiyTYn8bj7Ctx3Ok3IosZYiOu0WcwGL00Nrcf+HvIB3kFkG
	 Rw8k6hRRGzYNN5UMNUrk2B+iLmptpDy3qY8KHxUmBuh+/WHOvA454L8IRR50LA4OtJj9U
	 Ch8yXVMx/2XqO3SZ2S+WGHiAW+9+/Ti5SWUiPIEmBRrkzbbK7F70lorxXfedABzStvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uu+PXKX+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013008.outbound.protection.outlook.com [40.107.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9347A606A327
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 13:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9347A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Uu+PXKX+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RlU/nq6XRALNdoHe7sWbXxaKEnUl+b0QDScaJjeUBZklGwzELVp+qUXV6bgnV8LqEq50SP+2thlswAbitmI8rZNIi0AE82MGe+d5pnf05HIC+Lz9QNiZ7jFXgCRtK8SgRmhBtRNq1Ana3fAo8IKRiBtgMOtGx/0GnU/sROxNreBqcSo/16d5wYIJMwJgEtsPfOBRkGOTif50C9ZvvFXyRMX2rkDqTAMzY9IlmxjG6yENKEMY5hZVN6EAyEU1KIun7RHe8RVFBlKOM46vimPwh2rPO31RHvdTbrABBgl+7Lrikx0sPBXEioPxC/n8KiAQSNBCiiAruQTFSYJYRLp3cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Qz7zq1XGncMej6r8tojs9CJeN/nD/si51SefZc/jmM=;
 b=Hr3B7EaHrhM3KCiwX9TbpMNdj1cQ4nP6BSyzLto0cKt8I05CC/0MPSuFRGSlPwfwqWl0wryjuXpg62q6uNwkosw3Gue+kd0LfeG3SZ8fBSeDg8vIlVaaVCFUU58rh/qYl3EyKWxnXKJAyPI/Pd9DfcgnEAjG7QzHpmVrYEVYOqycQnXuaeajRLX6BjlXQAntgGPVIciFSzNUO37SyHvW+i/G3u6OCbsRtzbKGvDesKdJ3sOPlFactBYjSYiOaXnbD1qMMDcp6FlF3RFj9OEGeVbE5VL8OiTyJWEQzrAgaFpvTtPAzR2aBPsKFDbOnr3KeWLQGMlS4JqUUqpPzeOxaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Qz7zq1XGncMej6r8tojs9CJeN/nD/si51SefZc/jmM=;
 b=Uu+PXKX+7y4Ue6Pmidg3qLrWu4QwRyDFZCHplpfipDucOx40ZqRq9v8GiBUOTR2k6wNzV8bmBUOaod6iIheRPX6YQyBn4IE5dkVwKcaqGigQoe6lYD8G3xTuOhUt1pUG2DSlfJDg1jl9KAcUwtBkCJ5hLxhO5jwMjpfZAmstv+U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CH8PR12MB9792.namprd12.prod.outlook.com (2603:10b6:610:2b5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 13:41:57 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 13:41:57 +0000
Message-ID: <09dcd97c-cce2-4dc9-a176-098bfebbb48a@amd.com>
Date: Mon, 14 Dec 2026 07:41:54 -0600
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
 <0ef5750f-d5e2-4428-9401-df4867096ca7@amd.com>
 <3a2bf455-835d-4537-9c4c-85b628a27c6d@leemhuis.info>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <3a2bf455-835d-4537-9c4c-85b628a27c6d@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0683.namprd03.prod.outlook.com
 (2603:10b6:408:10e::28) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CH8PR12MB9792:EE_
X-MS-Office365-Filtering-Correlation-Id: 38300f78-2dfc-4a3b-9d44-08df59e805ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	ATZBazg5WjQxF2sTeGbkzB2+pwVY/7v0KDjxXcBAvJJnV10Fv44J7/w5TuuXMychTtta+QbpmnESuGD2xq6kGcWC8JO5WExDV/7Sak6GLQCspBiuPWBppawIPuEsK851vxN2+9VTpK/lZYLrEAHE7yiQouScdO8TDer37XArQ2aCRUgmWfhk2HURSelnSHWt8ANy2hLRjpyeBF3q+x2FzlS/DPhqPLjRYdYAajAFx9Ko808ncOsRICD9pvf3FxUxiRMybBiI6+osk9lGzsqReFcoNLS+O38jzabV8C/DRZEkHbgN+cBUMxgJiWCyC/HeaBhr6c5nYXcdaJ9vDrlezTeii6QJzn0I6y72wX5JZSr0vDqwDoKfuhZl2nzcThRkXJe2Ja9VasOCqZCNwxufqbxOO/9ECMwwTV9JxhCKffsNrVtxT5hlsOHYOKMqVST8BPHZP5A1yBlnohNvY8qk0wZSo9R6ufREnx1jLMExb6AuN91/C9A5s+zSVLgoXCiCH189QnpuQW++wZeL6na+r8aVJbq2SIerzW1kuJbY/uYVVL0Kd4IoCWnwWnrkbogmSPCLococl8IQgjWG0c+srJ1voISV27a7v2W974BBMmzgLjW97ONF+vnFBG6ze3yD0/vMiXPUH8aPYtBYUfDQM+GdzWbiZyOUXZvYgzJNLi0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dUplWUxzelhYallLdTJyZWpEVDRyNjdZMXJMbm8xMVdTL2s1VEVIbzR5N1hH?=
 =?utf-8?B?bU5vbGRBcDVOd2QzZGUvWld3RFRTdzQxamhPWDloYUFjQVFaaFV6MzhjWmc5?=
 =?utf-8?B?b2ZkS2I3TlJ3SHJmMGN0cXBMNzhhcVBYemJmODdVckN3eFJpSHQzK21GTFVj?=
 =?utf-8?B?bjdQeEc2SE94Tkt5a3hweDdQbE1WODZsR2pXR2ErbUVoeFZYTHkvUjBkdHJr?=
 =?utf-8?B?ZFh1NllpQzg0OFBEVVFDNGxvK296bGFMdFhFVzhnQ1FVT3daOFRLMGR6NmFD?=
 =?utf-8?B?ZkdrRldCVGZ1VFMyN2dQUVdUeHdtSGpMRUVNVUwvNGFORjRjNUJLb2V6aDlj?=
 =?utf-8?B?RVZ2b1lGYXZzaXlBOTZLZTE3VHN1LzdNb1NSQmpRRGVHRlBMdlczUWpkdGVs?=
 =?utf-8?B?czZFNE5GWVo5N1BIWEdDUE5MZEI3cXNSMUJ1Rk0wb3JQeTFUSjlTVDYwaGtJ?=
 =?utf-8?B?Z2xSR2FHa1dlM1huY2M0M01NcTB0V3VSZWo5SDNZUUIrb2hLTDZ2akEzTjNh?=
 =?utf-8?B?L0EwR2pVRUFiT3JHOFM4ekJtaVYxVjBjenNLdEhJdENFejV4QmJZZzJ3bHU5?=
 =?utf-8?B?Wkx0UGJxVk16U0NjckJOVjE4aVBDZ3B5b1V3LzE5U1UxcGFqN0hRakYwVXFH?=
 =?utf-8?B?RWFVRkZYeVVidUQ4U1h0dEh4QXF5UXhzRDZlVlhsRkhoa3Zmd1BtZno3YVQw?=
 =?utf-8?B?Rzh5NTBDUEVSSEprMTZtWTRaelZGdUl2ZitJdkpaWFhFYzJJSjdkSkcrQStv?=
 =?utf-8?B?N2RpZGM2U3FPcjBCM3VZbVp2VnV4QXlTRG1FS2RsaTZweitTSHp1UitnVDI0?=
 =?utf-8?B?VHdEVDJkSnBYNFRXeGpvVkRrTytqRy95b1UreUVqZ2lNeVdVbVRkUTZ2SXg4?=
 =?utf-8?B?SWZrMmEvVktBbXYyb1hXTjhtWGgvV3JMazY5RDJyQ2M1RG5RaFJneGN4aTJr?=
 =?utf-8?B?WGJ4dW85QjRZTjFJVWt6RTdobG1NRU84NUdWeldmczVOMjRzNDZBOHpHcHJU?=
 =?utf-8?B?eHFMVzh0NnE0Z1B0UFc1azdxOGxLWjVKVVJCUU1JTVNwRnd0b2tDQ0E1SGNS?=
 =?utf-8?B?ajRGN1pjck5RMVFaTWUzd2FMQ01jTng3LzAxU0xQVllpenRzdTZVSlRqSUs1?=
 =?utf-8?B?Z0lpRmlnOENWOTZ4YWhkeW9MaDdhNEFGK3VKYjFOM00vWktMWGs4dWdVTUZ3?=
 =?utf-8?B?cnVXU0phNjRjbmI5ZjlJQ05GVy9lZFdkQ2ZhTmZ1L2pGaTJYYllrMFlpemJG?=
 =?utf-8?B?RjJIWkQ5S1Z6RW5UU2JwbGd5Ukh6ZW8wRkozRjhKMmV4bGl2dmppYTlsSWZz?=
 =?utf-8?B?S3dNL2ljNWJtQkFTTVRqYzVDeStKZ0owMUFudkxzWjIrcDJvVUhPWmtXMnFY?=
 =?utf-8?B?dFBQaUtmcWZsUUliM25CSmNBaVROMEtnOEZWMjJRT05hSW9GSFRPRVJ4bHRX?=
 =?utf-8?B?VTAwcGdJNkg1dnhqZG5NbFNVbFpjWUlRWFFjZnNpOHNqWCs4cGErTWVyK2ND?=
 =?utf-8?B?WDUzWVdoUDJjMFpKUDJzZ0JZVnpncWlkTlFMNDI2bHdYaUVRZVNFU3pIT20y?=
 =?utf-8?B?U3pXeGZXQUN2aGZZMlB4bFl5RUptSS9rd3VoQmovZVV0YjhDeGFiZHZ0UFpr?=
 =?utf-8?B?TWdUZ3Jsb2dVdHdtWEszbXROOFpXRGh2NVZJcHZ1N2RjWVpJVmZTRi9oSzZN?=
 =?utf-8?B?VGwrc2ZBYWtIb0tLV085aEUwdllHRm9Vd2VNeG9zaHpSTEd0dG5QTmtMNCtR?=
 =?utf-8?B?N0l6V1hOVzdZa2ZWTmQwNm45bkIrY1lCNTdsWVVYb1RxOG5BQkJIaS95QXY3?=
 =?utf-8?B?M0dqY1JXdFB4TnJFMnFxZ01nWTdEK3p4YXoydlRPUDV1TTdqNEVPZzNNMWkv?=
 =?utf-8?B?RUJ5MGViRHY3b2VJNVdnV0NyMzhNOUpOUGdzMmdUZk9yRTNqbFhCNUl0RjRr?=
 =?utf-8?B?NkNyRFlURDdYS1JBa0EweUtjcUxJOVhCOVgrRlN5cE5SeXFQSXJKZGdncnRy?=
 =?utf-8?B?MnB6cXpybmJYeUpYQlhuTmp4bUxZKzZ3QzkybmZTRjBnTC9sNk11NWdNN0xY?=
 =?utf-8?B?TCtTMGhKdmdUSFQ1QW1nUTNCcmFpREhSMDVYYzBES00xcTVoa0N0OHlnWkpR?=
 =?utf-8?B?WWFWSVpZdHB0ZEhKM0ZQdllINngwVk83Si9LYXBsT1oxc3pIdXR2RzNtcWYz?=
 =?utf-8?B?K1k4cVhoMGhBbDBLV0dhMEpVL2xNK2JPR0N5cVI3MkhKQ2ZuTmZGVVJQQ1lh?=
 =?utf-8?B?bE4vYkgzempqTk5mRHlBUG1WdGE5V2J6S2pNME5TR1pIVGlCdlJPdW45ajdC?=
 =?utf-8?B?QStZRzBhcU1Gb1ZMdHJzMzVla1FVSmF4OE9hT01pQlFHM3c1YnF2QT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38300f78-2dfc-4a3b-9d44-08df59e805ca
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:41:57.6326
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 84VQkfantGP0FJw9n/+gnuw5d0UiFzyMGyQVU/cg8FzydJgrP+iQ1B+iSNTCFf9hMAjpKHU2ZyD12J7aDNt9dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9792



On 12/14/26 04:39, Thorsten Leemhuis wrote:
> On 12/4/26 15:22, Mario Limonciello wrote:
>> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
>>>> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>>
>>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>>> Thx for the report. In case there is no reply here soon, please report
>>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>> for a revert while describing the problem, as this from what I should
>>>>> not happen, as explained in
>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>>> Ohh, that must have changed recently, as I think the path I outlined
>>> worked a few months ago for two other reverts (or I'm confused). Anyway,
>>> no problem, in that case lets get Mario into the loop:
>>>
>>> Mario did some of the most recent commits, can tell us what the right
>>> approach is, or maybe even directly take care of the revert.
>>
>> I didn't do any commits.
> 
> Well, merges are listed in GitLab as commits, too.

I guess I figured those don't "count". They're just clicking a button in 
the UI :P

> 
>>    I accepted pull requests from the robot from
>> Mediatek requested firmware changes.
>>
>> If a revert is needed and Mediatek agrees; send a PR with a revert.
> 
> Well, a week went by and Mediatek afaics didn't even react from what I
> see in this thread and the recent comment from Cristian in the following
> draft with a revert (or am I missing something?):
> https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1448
> 
> What now? Wait longer? Or revert to enforce our rules?
> 
> Ciao, Thorsten

Has anyone figured out why 6.18.y is OK and 7.3 isn't?

I would think there is some related driver work to understand this means.

I have no problem reverrting firmware in linux-firmware but we really 
need the vendor's permission.  They might prefer to have a firmware 
binary change.

A) An ack on a mailing list is totally fine.
B) A message on the revert MR.

Just something we can link to.

> 
> 
>>>> Two updates:
>>>>
>>>> 1. Culprit commit in linux-firmware
>>>>
>>>>      Last good: 3c11e660d3a8 ("linux-firmware: update firmware for MT7925
>>>>      WiFi device"), versions 20260813113015a / 20260813113118, in tag
>>>>      20261019.
>>>>
>>>>      First bad: 5a3f625f2e9d ("linux-firmware: update firmware for MT7925
>>>>      WiFi device"), versions 20261016232915a / 20261016233029, first
>>>>      shipped in tag 20261124.
>>>>
>>>>      The versions match exactly what the driver logs in the good and bad
>>>>      cases.
>>>>
>>>> 2. The newer firmware in main (15110556531b, versions 20261126112940a /
>>>>      20261126113102, merged 2026-12-01, not tagged yet) is still broken.
>>>>
>>>>      Tested on 7.3.6-arch1-2 by placing both files in /lib/firmware/
>>>> updates
>>>>      (the driver logged Build Time 20261126112940a / 20261126113102):
>>>>
>>>>      6 GHz, 6375 MHz, 160 MHz, signal -34 dBm:
>>>>        tx packets 33 / tx retries 196 / tx failed 14
>>>>        tx bitrate alternates between 6.0 and 216.1 MBit/s (EHT-MCS 2
>>>> NSS 1)
>>>>        no DHCP lease
>>>>      5 GHz, 5785 MHz, signal -31 dBm:
>>>>        tx bitrate 103.2 MBit/s 40MHz EHT-MCS 4 EHT-NSS 1
>>>>        tx packets 27 / tx retries 85 / tx failed 0
>>>>
>>>>      The 5 GHz rate is slightly better than with 5a3f625f, but 6 GHz is
>>>>      still unusable.
>>>>
>>>>      For comparison, same kernel and AP with 3c11e660:
>>>>        6 GHz: 2882.3 MBit/s 160MHz EHT-MCS 13 NSS 2, 222 tx / 12
>>>> retries / 0 failed
>>>>
>>>> JB, Sean, Ryder, Shayne: could you please revert 5a3f625f in
>>>> linux-firmware until a firmware that works with current mainline is
>>>> available? Alternatively, let me know if there is a driver change for
>>>> 7.3.x that the new firmware needs. I am happy to test patches or new
>>>> firmware builds.
>>>>
>>>> Thanks,
>>>> Cristian Pacheco
>>>>
>>>>
>>>> On Wed, Dec 2, 2026, at 4:34 AM, Thorsten Leemhuis wrote:
>>>>> On 12/1/26 04:09, Cristian wrote:>
>>>>>> After updating linux-firmware (MediaTek) from 20261019 to 20261124, my
>>>>>> MT7925 can no longer transmit reliably: on 6 GHz it associates and
>>>>>> completes the 4-way handshake but never gets an IP (almost every TX
>>>>>> frame
>>>>>> is retried/fails), and on 5 GHz TX rate collapses to MCS0/1 NSS1 with
>>>>>> heavy retries. Downgrading only the firmware fixes it on the same
>>>>>> kernels. The same new firmware works fine with the 6.18 LTS driver.
>>>>>
>>>>> Thx for the report. In case there is no reply here soon, please report
>>>>> and issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>> for a revert while  describing the problem, as this from what I should
>>>>> not happen, as explained in
>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>>
>>>>> Ciao, Thorsten
>>>>>> Hardware / software
>>>>>> -------------------
>>>>>>     Laptop:    Lenovo ThinkPad T16 Gen 4 (21QQCTO1WW), BIOS R2XET35W
>>>>>> (1.15)
>>>>>>     Device:    c2:00.0 MEDIATEK Corp. MT7925 802.11be 160MHz 2x2 PCIe
>>>>>>                [Filogic 360] [14c3:7925], subsystem Lenovo [17aa:e025]
>>>>>>     Driver:    mt7925e
>>>>>>     Distro:    Arch Linux
>>>>>>     Userspace: NetworkManager 1.58.1, wpa_supplicant 2.12
>>>>>>     Regdomain: MX (6 GHz LPI, 12 dBm)
>>>>>>     AP:        Ubiquiti U7 Pro, fw 8.8.14, 6 GHz 160 MHz (ch 37 and
>>>>>> ch 85),
>>>>>>                WPA3-SAE, MLO off, 802.11r off. Other 6 GHz clients
>>>>>>                (WiFi 6E and WiFi 7) work fine on the same APs.
>>>>>>
>>>>>> Firmware versions (as reported by the driver)
>>>>>> ---------------------------------------------
>>>>>>     linux-firmware 20261019 (good):
>>>>>>       HW/SW Version: 0x8a108a10, Build Time: 20260813113015a
>>>>>>       WM Firmware Version: ____000000, Build Time: 20260813113118
>>>>>>     linux-firmware 20261124 (bad):
>>>>>>       HW/SW Version: 0x8a108a10, Build Time: 20261016232915a
>>>>>>       WM Firmware Version: ____000000, Build Time: 20261016233029
>>>>>>
>>>>>>     Files: mediatek/mt7925/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin,
>>>>>>            mediatek/mt7925/WIFI_RAM_CODE_MT7925_1_1.bin
>>>>>>
>>>>>> Test matrix (6 GHz, same AP, same location, signal -44 dBm)
>>>>>> -----------------------------------------------------------
>>>>>>     kernel           firmware   result
>>>>>>     7.3.5-arch1-1    20261019   OK
>>>>>>     7.3.5-arch1-1    20261124   BROKEN
>>>>>>     7.3.6-arch1-2    20261019   OK
>>>>>>     7.3.6-arch1-2    20261124   BROKEN
>>>>>>     6.18.65 (LTS)    20261124   OK
>>>>>>
>>>>>> Broken case (7.3.6 + fw 20261124), 6 GHz, 6375 MHz, 160 MHz:
>>>>>>     signal: -44 dBm
>>>>>>     tx packets: 21   tx retries: 210   tx failed: 15
>>>>>>     tx bitrate: 6.0 MBit/s   rx bitrate: 6.0 MBit/s
>>>>>>     NetworkManager stuck in "getting IP configuration".
>>>>>>     Packet capture on wlan0: DHCP Discover/Request frames are sent,
>>>>>>     zero DHCP replies and zero incoming ARP. (Same numbers on 7.3.5.)
>>>>>>
>>>>>> Broken case, 5 GHz (control, 5785 MHz):
>>>>>>     Association and DHCP succeed, but TX is degraded:
>>>>>>     7.3.6: tx bitrate 17.2 MBit/s 40MHz EHT-MCS 0 EHT-NSS 1,
>>>>>>            rx bitrate 1080.6 MBit/s 80MHz EHT-MCS 10 EHT-NSS 2,
>>>>>>            tx packets 53 / tx retries 305 / tx failed 7
>>>>>>     7.3.5: tx bitrate 34.4 MBit/s 40MHz EHT-MCS 1 EHT-NSS 1,
>>>>>>            tx packets 45 / tx retries 247 / tx failed 4, RTT up to ~1 s
>>>>>>
>>>>>> Good case (7.3.6 + fw 20261019), 6 GHz, 6135 MHz, 160 MHz:
>>>>>>     tx/rx bitrate: 2401.9 MBit/s 160MHz EHT-MCS 11 EHT-NSS 2
>>>>>>     tx failed: 0, ping to gateway 0% loss, ~3 ms
>>>>>> Good case (7.3.5 + fw 20261019), 6 GHz, 6375 MHz:
>>>>>>     tx bitrate: 2882.3 MBit/s 160MHz EHT-MCS 13 EHT-NSS 2
>>>>>>     tx packets 45 / tx retries 29 / tx failed 0
>>>>>> Good case (6.18.65 LTS + fw 20261124), 6 GHz, 6375 MHz:
>>>>>>     tx bitrate: 2882 MBit/s EHT-MCS 13, tx packets 25 / tx retries 2
>>>>>>
>>>>>> Since the receive side works and only TX is affected, and since the
>>>>>> 6.18 driver copes with the new firmware while the 7.3.x driver does
>>>>>> not,
>>>>>> this looks like an incompatibility between the 20261124 firmware
>>>>>> and the
>>>>>> mt7925 driver in recent mainline (possibly TX power / rate control,
>>>>>> given that 6 GHz LPI at 12 dBm fails completely while 5 GHz degrades).
>>>>>>
>>>>>> Full logs (iw link, station dump, kernel firmware lines) and the DHCP
>>>>>> packet captures are available on request.
>>>>>>
>>>>>> #regzbot introduced: linux-firmware 20261019..20261124
>>>>>>
>>>>>> Thanks,
>>>>>> Cristian Pacheco
>>>
>>
> 

