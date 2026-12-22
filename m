Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932629;
	b=tpvt91/Y9z5zh1VBBFcOdJJ4HlGPKFnDowjyP4a1vz9OOMIkxW8ou7M2Zh2GzIzaxnXL
	 U9eN8aA8s+z9AUbNl3dfNnayGAlkzTXK3lDdwjGL0pfuGw84aTxcELTLAFN/9QA5YN8Wc
	 bi5fIAiqJxpWBSIH/Ybs25/T+cIcyjcnhuNACxWAaF/G/7CAzxqXSXL+NybfOIoMLSjqT
	 4lR6cG7F0vmhvnPD5ZgOtGopEMXlHjkFQtAVXcCJLuiHUnqLMo6PIlrx5uV9nHnEz5Ps1
	 3flYJKGBkuueDVLpqVZmJZvJ6TzPXh9OSTWW1jw+ST8TFP1OU7ajjkRrpFUjWAnFkNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932629;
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
	bh=h//5A3Y9ImCVh6uDMkWNV8wqJ61EqgvLS2sFvl4VZqc=;
	b=PuVWb5lVcZsHqggDrhFU56VyVX3Fy6+QE38naTsQVZ+6bDwqviLoLbXog8xqhwg6OVZ7
	 XB28VqcvQt94MOzJORaP/entVdf3IaUMizKPhDL2E+YmY2FZK7m9pUCDQmeAWQ/JS9KMy
	 mFpVgcF4oKW1bjOhcpoaS1iXLrOSVDnvLYqIh3elybbity8aAtivt+GHPHjuklOk8NzQw
	 idsbugHM+3D3kD8JAiUW7Gwzwh77QxbQbBOWAW/cMu3GvyhUK7pltvaTwvnQOTRhCWoud
	 SnKLaVYfJLHIpYqx7305NdAjzKlHbF6OxQTpsPWsTZRePnDpL+FKuVPZeDoa6xuidFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3jbVz05m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011038.outbound.protection.outlook.com [40.93.194.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF1D606A334
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 09:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3jbVz05m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xMXO1TTAgsGK4kFBh3tjN4NpFptXZ2jfjZ9yyNZmxVReLPJW3+1YV+10SlIcuHSusHqZ1R2900oLOxSLhbCRKSWomuWxgNcdKzLqbHC2WdaLdb/I50UJgxwHbGDjrgQ/2JSSE3iJfXpwvM3b8T82mLtABOXGojkpw3QD0yWa/5ppIzgn/V+tD5aF4dV/vRLOwrFJrVC5CmzFmKFP6G2kwNzkiWcWtzSiFpoS7KND/rJZEP4O3prVFXjYC0XkWAyJ4I6/DW50U40hV6g3TTKsoKTknLeDKg1xLVlGzl51xriA8HWXbMDqoEQ1ILz1IhiXE6EEUuIkGNwZp7gmVR0mBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h//5A3Y9ImCVh6uDMkWNV8wqJ61EqgvLS2sFvl4VZqc=;
 b=i0ZVHRsFhPLpleJFvk2J22xot7yyxpk0El9onu0eqjLde3yQDdKCCy/E2VEzFDjKxp0RKIsbaJTx7LBevwV4aSZYjo31gv6rdLs0qS9b8wwHGEMRMoiXHpx85BgahrAj03bcW4laWqj2STIA+eeJ1WrvdTtAV1z8LD+f0mE7zO8mSOqB2o+CFzRuMB3csyg5e3H7m7G6f7qtoGxeEhQ2R4PZgbngp+0XmeX9aNKxfA0lVc6YnlOf1T2S9ictTHI1qeG/HHj7RaLPztHywVyCrKYvXtjcG7jLAZUl0lrCDPsPtaD+QlfcjWji1hEPtOuJAghX/UdIPg0YPweM92hrUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h//5A3Y9ImCVh6uDMkWNV8wqJ61EqgvLS2sFvl4VZqc=;
 b=3jbVz05mN4dGAueDvpdQmHt+tvxggICG0pbZR/Sqn3MTFZeGfSDGYDTxiUjy/+foA/4oQE5o1bpfCUwPQNWmHbcMzZo8Hb2LUVb6ESqHs50jfihsv6SvA89+gOz4JxJdivemq6cFu+FbEKt0XmNi9QFaGuehXb0PTPwpm/4bKL8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 IA3PR12MB499095.namprd12.prod.outlook.com (2603:10b6:208:711::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:43:46 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:43:46 +0000
Message-ID: <42f626de-7ac0-4fa8-bd93-0ac1c9181e15@amd.com>
Date: Tue, 22 Dec 2026 03:43:41 -0600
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
 <09dcd97c-cce2-4dc9-a176-098bfebbb48a@amd.com>
 <78d5290b-531c-4267-aa45-61590c8b3d9b@leemhuis.info>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <78d5290b-531c-4267-aa45-61590c8b3d9b@leemhuis.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BN9PR03CA0484.namprd03.prod.outlook.com
 (2603:10b6:408:130::9) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|IA3PR12MB499095:EE_
X-MS-Office365-Filtering-Correlation-Id: 09f10c70-0778-46da-8333-08df601012ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|4143699003|5023799004|11063799006|56012099006|6133799003|22082099003|18002099003|261026121527099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261021123027099003|261022075727099003|261021135927099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XDyLxiCNjRQzgfd19+xFIhms5Uok3KBS2jVdlTYbOa3zp0vydBpHChAm/M+lvA0DOuFfXgx2UD866yOj5vfX8eXxMMO5CJluH8Q2Ubxtehx5YzmJkQR2ZpuQiIKDupIhYzg6NlBdLKJNn2KY27weLd0hTJNq1RZanns1yVFIzZKE/zSusJAi0KXfNaYd30HQSpdtgM0hvqp64/NcYkSjzweBjWDxCSMIp1/fTfNuEkUYfcM4fAyXUiEIjH7S5wE2qE7CHvgb66DQG+oNmHexPiwj5Wc006rnluZyoZ3hzT1z4I0Bogp1hwoo/4BECh7ixh8OD+EOlefM9VRFzU2u6bIS22GVNZkFbV8+kfyBzNCei2Ntc3NfeATk0SQpM1SLr7JWcxAgR6ErDdlaH5kGo9DF7iVwCRO1MEh/plyLvXYy/M7RVYo/BPOBBMoj7zkrzUgIQ7YXNjjjioKUWHzT1aXAqpwcJHyMWLFSXzx9lsjnD+X6LkuG4vE8yIhyCh76rkEFuPbu5b77meAyjeaOEZOI0Tw0ooAxP9UOm12i75JgbMA/UblHmnNy9UUWKa8fTus/LNgPbosEWigkkOd0TYUChV0HhK4YJzKf6d0gZ02hvS7cJ08SdgJ9yQaio+t0lpO4UTKm6pvjxv9///JyKs2vd5kZj3i74GLsHOa+fE0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(4143699003)(5023799004)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U0tteGZEWDYrS0pocnFLTGRlZHllS0dCVkJVbEx5WVc5Ymp2SFdqbUFIdDFS?=
 =?utf-8?B?bHh3eU13dTl4dHV1dWRvN0VaM2pQQVNIcUlTTVJDNlV5MCtSMkVEQUY5NmFt?=
 =?utf-8?B?Z3NLT3oxVEI4VnhhejBlWXlFeEhFcG9LWGhEV09KOWJXWnJNQlRHRCs4RmJp?=
 =?utf-8?B?QnprTU9XcVpPQUptWkxBRjVWRkMzakE1a0UvblFNOXFNdjRobXBkNjBmdDBm?=
 =?utf-8?B?SGZsaDdoZTBMQks0dTVjMXVRNjArSmpzTGQyY05yRGpxMmlITWdWNmc2L0dt?=
 =?utf-8?B?Ukh5b0d2SWI2aGlKZm5TYU5LZzhuc3h5ZmVMdS81S1hUNW4xZlFDU2tDMGRM?=
 =?utf-8?B?c3MwcmpuWnV4YjBEeXJKMnQ0UHZSUVhPYUJQQWt4b1Bac1J5UklkRTJhN200?=
 =?utf-8?B?V2ZaVC9ER1RPUWcrUytmTERXLzFoNGFRZ0N6azdPcm83cjJmRThHeXU1c0cz?=
 =?utf-8?B?L0VyKytJTHFvcWZCZUJzNjJ0cHg1djBaUmtEc2dFVXVCbyttUUFPMlJCS1o2?=
 =?utf-8?B?VHFUQmxzT0MwbENyT2cxbEg0WWNVOFd5K2hwUTE0VTBGVTJOb3REbEFVUm1w?=
 =?utf-8?B?ZmtZaEFIcWprcG9QRXcwQldTZ2ZKTVJlREhaTTA4REJuNDFxT2RhenhhZDdR?=
 =?utf-8?B?RHptQWFNVy9XU1hjTFlJaU5hUFprd0V1STZQM3dJSG9vMXlNZTlyYnc2WVJI?=
 =?utf-8?B?RkkrQlZEcDcrQi9xZnhtWVJEOXdlcFB0bzVVVi9QVE1BVG1ZbS9WQ0xBRjBM?=
 =?utf-8?B?YkhDSkVrRnd4TGRnQklYRjNmUkRpTy9TUnJCMmRoVXorU3Z2a3FPU0lrdW4z?=
 =?utf-8?B?TURWdUxMT25sTzhUZW9Vcm9TNXJEcm1uUnIvVTdUbTBXNGlZS3k2aDVLMG8z?=
 =?utf-8?B?a2g0b2U5T2dPU1Q5b2Z4NFFYVmo4VmNNT1ZRQ29DTmR4VUlOeW9LMHVvZkZl?=
 =?utf-8?B?a1hXY1ZtQ3NlWXdYYVE1dUQrdkVsQ3JPRmV1Q2NGc2FpdWQ1dzJvWGhCOVk5?=
 =?utf-8?B?djFKT1RtV3d1TjBkeFdyMTJpcDNCVTRYNkpnbW5qQjc0aFcweXFDNkIvb0VE?=
 =?utf-8?B?Nmd3cUFoRHdvdExla05PRXJIOFJQTlFNbno2YWxzeklSbk5ValRST2tnUll2?=
 =?utf-8?B?U09yck1lVERVaW1SL09DMFdDMnZQQ05RQlJ3MlAycnAyYktEeG1DbkYzT1po?=
 =?utf-8?B?QTlEVEh0OFphalRQYnhMZXVYQWlpK3o0cmFybVQwVDFsSG5RM2VRR0lIVk5D?=
 =?utf-8?B?NW5tRUlnWHA1MFZtamJWRW9ldjNDaUZUejZZRDliNHlUSXNDbkltR25LQ09j?=
 =?utf-8?B?RUcvTUd5L3FOSWxORy9DZzEwb212c21aOEJJdjI5QkwyMnI4RHJVUUtWVHpZ?=
 =?utf-8?B?MHdMUFltQnFVYXJJVm5IQ1RNOW95OVBDaUNQOTJGaERBNzVmckIzY3NoK2VQ?=
 =?utf-8?B?UVVlWHlWcmxkdjhVOEZmWE1PQkZQQjh6b2xyWGlBQk1Fc0JRbHRmQkpyN1Iv?=
 =?utf-8?B?NGozUE9nN1h0TGpBZjQyeFg5d1JiR1d6ZGluVzFTMytBRXF2T0dRWFFERUFn?=
 =?utf-8?B?V2I0cHJiZSs1WTBGR1NSbTJOSTRLUFhaR0JheTFqNlNLYlovUVRHMGo3K2M1?=
 =?utf-8?B?a3pxOHRqVlRDeFdXWStVdzFUdnA5LzcySU1MVEVpUFNoU1hnRE1pcXJaQ0hB?=
 =?utf-8?B?MFMzanN5amRLN0dQTmREajZqbFA5Z0JMSlJwTytQU3NISUl1UjVjaXk4bzVl?=
 =?utf-8?B?OGY0aUtNbzkzNXlyek9EcFNUb3VFVnlBZkd5c1k1VXgxQ2VYMkk5MVBtRWtl?=
 =?utf-8?B?TlpIK3NYTExKbC9sMm84ZnZHSkdvTzd6NTRrZ2pNUmVsWkdpUXFIb0NNUXlB?=
 =?utf-8?B?SDYyek9nUVpXQ3JGcW9ndEg4Z0ZtSk1yblNJWXpIUXFtOVhDdkM1aEpwaWdL?=
 =?utf-8?B?eUYwRGdQOHhoQjdkTThGRFZCZ21Gb0NiOEFnbG8zdk1oZytCS3ZnQXhJdW9Y?=
 =?utf-8?B?NnZvRlMxNlIreUp1Z2RnQnJYQXc1RDNNbDREUitndWRadnBtR0V3alZHaHI3?=
 =?utf-8?B?Q0s4MUYrbXBOUW4wQ1F2RWl1RXdqNHpOQVFUcGZhZ3RPekRxZmhIUFhWdUoz?=
 =?utf-8?B?eXhsaWNaWmVCWm5UdE5LMk5qZnJoekx0dmJQdUhGV29mZjF0K21GcWc5c1Vq?=
 =?utf-8?B?RGJQMXZtYm9QR3V6UTdtWUtGaVZvQ055eGJkS3EyQVJDYTZXQWtkTElncVZ0?=
 =?utf-8?B?U2lDRWN1K3ZPNDJVblJ0UktSL2V2WmxIK0F5OEN0ZDZUdjFyUlhBMnN6bEx2?=
 =?utf-8?Q?FwLSVxCQPr55/CZ2fv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09f10c70-0778-46da-8333-08df601012ce
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:43:46.2865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g7Y5wAcMhzt/UgmdaY7eU4myuCmedxh7seQayO84jfhEU1XWCF2eKm7aGhYnHM8Z/8An/9hzgB4okCUDzecvJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB499095



On 12/22/26 03:40, Thorsten Leemhuis wrote:
> On 14.12.26 14:41, Mario Limonciello wrote:
>> On 12/14/26 04:39, Thorsten Leemhuis wrote:
>>> On 12/4/26 15:22, Mario Limonciello wrote:
>>>> On 12/4/26 01:40, Thorsten Leemhuis wrote:
>>>>> On 12/2/26 21:46, Cristian Pacheco wrote:
>>>>>> In-Reply-To: <1478cfe8-f70f-4c65-b3e0-800e2d04d384@leemhuis.info>
>>>>>> Subject: Re: [REGRESSION] mt7925e: TX broken on 6 GHz (no DHCP) with
>>>>>> linux-firmware 20261124 on 7.3.x; fine on 6.18 LTS
>>>>>> On 12/2/26 11:34, Thorsten Leemhuis wrote:
>>>>>>> Thx for the report. In case there is no reply here soon, please
>>>>>>> report
>>>>>>> an issue in https://gitlab.com/kernel-firmware/linux-firmware and ask
>>>>>>> for a revert while describing the problem, as this from what I should
>>>>>>> not happen, as explained in
>>>>>>> Documentation/driver-api/firmware/firmware-usage-guidelines.rst.
>>>>>> Thanks, Thorsten. Issues appear to be disabled on that project: there
>>>>>> is no Issues entry, and /-/issues/new returns 404 even when logged in.
>>>>> Ohh, that must have changed recently, as I think the path I outlined
>>>>> worked a few months ago for two other reverts (or I'm confused).
>>>>     I accepted pull requests from the robot from
>>>> Mediatek requested firmware changes.
>>>>
>>>> If a revert is needed and Mediatek agrees; send a PR with a revert.
>>>
>>> Well, a week went by and Mediatek afaics didn't even react from what I
>>> see in this thread and the recent comment from Cristian in the following
>>> draft with a revert (or am I missing something?):
>>> https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1448
>>>
>>> What now? Wait longer? Or revert to enforce our rules?
>>
>> Has anyone figured out why 6.18.y is OK and 7.3 isn't?
> 
> Does that matter? If Linux' rules wrt to regressions apply for
> Linux-firmware as well, then users should be free to update one without
> changing the other without breaking anything.

It matters to explain the issue.

I say this because perhaps the right answer is actually to revert a 
linux kernel commit.

> 
> At least afaics. Or am I missing something? Or do we have different rules?
> 

Gray area.

>> I would think there is some related driver work to understand this means.
>>
>> I have no problem reverrting firmware in linux-firmware but we really
>> need the vendor's permission.
> 
> If we don't have different rules, that the linux-firmware maintainers
> should not have to wait for the vendors permissions. Of course it would
> be nice to have that (especially as a revert always bears the risk or
> introducing other regressions), but given that now another week went by
> without any reaction from the vendor (or was there one I missed?) is
> unfortunate.

It's the holidays.  I really think getting more info (such as a bisect 
with the "bad" firmware in place) will help decide which way to move the 
needle.

> 
> Ciao, Thorsten
> 
>>    They might prefer to have a firmware> binary change.
>>> A) An ack on a mailing list is totally fine.
>> B) A message on the revert MR.
>>
>> Just something we can link to.
>>
>>>

