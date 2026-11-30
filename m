Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052913;
	b=tbPqV+PqDL9Upi3B8Pgsoy9RWvg2+SlO414t3/JkaALHz/YfkD1w0XP5x34CvVSQ0znX
	 EszHr60xvxnctMyjIPj53hO1AHVRWIfDt/6ypo9xT9EXr19WRWcV6YyeE4XCvR05E6oRC
	 XWzPqshPqnV9jJY3UxPwamztnDAdjIaQBpd/uTetNi+wE5D9S9shnsgVy5qqTff+rUxiz
	 obQBNcWE4dzlHZPOFv8+73oN4fjyWZeeaTrZIqWPIvJfnmPg62EKKyRmA2YZvwW25Izyu
	 tcSHul/8KBREZp5aZdK74uDbQEQ4I+z5FJBAcZ++0iMfv50eqnlkrdEodkdZEID6o8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052913;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GKujd6yQKtE2yyTZWwzZ6O7GL6UGriFw4fSavaysLC0=;
	b=2jqYOLlGMCof2tRtFurZv4uma8hVqE0CIRehviuOyuMByoISuwDIldSmFqryQ6Atdv3t
	 BlvS9VetMMERWFslMv2KAfcMLhZgVM/3UzsypsR84qOS3IH72/mBl7W3OcNdksba6dUW2
	 rz5Qewkw28/oyE087JFccDnQmarGJ1cTXqZNDDCQjOM4AurGAiZT/m12FQuXyDj4rs/36
	 n2FYrN3lcUQef2iSvYuoO/fAQrXd3pwktfwu9/bZrmM4FFY5sy15/PL1lpnX6Ej5b8ZnP
	 7GSm/jv9P8Q/uGJPtHZJp9DPCg9+h/Y5rgI1zwe4VwtMvR/e5PQYDPzlZGwPa9BqAiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=so6Ng2N9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.86
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013086.outbound.protection.outlook.com [52.103.43.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82440606A31C
	for <regressions@lists.linux.dev>; Mon, 30 Nov 2026 15:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82440606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=so6Ng2N9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uvVyzpSPpi/rwyyd4PFMzls1yg3YH/TrPQQif9Hj0EgfhXFmREuWv25eND3kTNtyDpXTLLqz4BMHo4ekJsbhqYzgD41gQpqAyy0JW8Zo376gEwcIU52AATxcXKxdlHWF7Jm6sOIWndUQG00ywlHLN3s3hFNB9fT0luy1x1RzJFp4ItkCkceAfi9ctgQbe/X+W1b6KMljhf/TMiWE+NMN3uUrNHMa6OBnXooQjYWDRb/WonRzDcobFPCKl2BxPoupupWxFq9t7tmuvYOe0DUIDg7xIpmULo4vrKTgK1DgANO8Y2vuITl6XNTCJytyCZqPLd9pZ74x5Ov69HpRuRYrXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GKujd6yQKtE2yyTZWwzZ6O7GL6UGriFw4fSavaysLC0=;
 b=ZX4XPX18YzvyTvo8D8LnEOBoxNjreGHvPKq+4dyjZamPwJ8y9Owczkv/jZwkxNQOueGsopzXAf+8qSTS0La0APHNoKETF28tUNsmXtzu0t3V8wt7SH+fKEyd9/zF+i1jzkwwKcBzHrikrb7RCEkP55jiqRvOLQTLap3790at2kHtFvphWfq+8yROgZnEmXBIDNX33L0zrpI1vixclWkCREC+KGioxf19ocx/WQObiWsj97Kyybj16TXHVrjLTTg6H52LntuhBaREMZAs99TWR5nxNLNoi+msWxk1Lr0k7SD0pcB5zIvkaA8ZaASdvmKhRGdhPLbgj42uKc2zxwtywQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GKujd6yQKtE2yyTZWwzZ6O7GL6UGriFw4fSavaysLC0=;
 b=so6Ng2N9Z+Ir0+m33/dpN4YXy7+DPfnoo3npZmsGUJODF32qW4+2fAk241my6nqL1I0vtyZIZHXm11J8ZaJaXLawzVB+6Cx1iyKS9sz4SClWZMtITuC//TqqZrGP9OQOsWKOvIbYaLigRBP/NyYeDUgBMrykSfymkyiJUGkjbdvrGLxk/2wQWAlfIx/fsj2AO0ZBDuem5GcwFTXhGdRqievMCM0EBZfzkDdSc0Jywe43UiIhq9MKYpKdqkX6Je2EctkpQWptxVbq/2LDWEE7Bm0wU3AFUbgxVjM0KD74dE9aYLrhQoBKYKcEDfe9AHL5zlB5fdqUMeSeG1eZpQ0RHw==
Received: from TY0PR01MB5763.apcprd01.prod.exchangelabs.com
 (2603:1096:405:18::9) by TY1PPF71E4DB9B5.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 30 Nov 2026 15:35:08 +0000
Received: from TY0PR01MB5763.apcprd01.prod.exchangelabs.com
 ([fe80::9957:123d:494c:d28d]) by TY0PR01MB5763.apcprd01.prod.exchangelabs.com
 ([fe80::9957:123d:494c:d28d%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:35:08 +0000
Message-ID:
 <TY0PR01MB57633CCFDFBB06DAB5B9DFB4DC4E2@TY0PR01MB5763.apcprd01.prod.exchangelabs.com>
Date: Mon, 30 Nov 2026 23:35:03 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Commit 16f52863b2ec broke the IOAPIC check in ESXi
 guests
To: Artem Anisimov <artem.anisimov.255@gmail.com>,
 linux-iommu@lists.linux.dev, regressions@lists.linux.dev
Cc: vasant.hegde@amd.com, joerg.roedel@amd.com
References: <d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com>
Content-Language: en-US
From: Wei Wang <wei.w.wang@hotmail.com>
In-Reply-To: <d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TYCP286CA0219.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c5::15) To TY0PR01MB5763.apcprd01.prod.exchangelabs.com
 (2603:1096:405:18::9)
X-Microsoft-Original-Message-ID:
 <db75e983-7b3a-4cbc-9a48-9e99ccd22278@hotmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TY0PR01MB5763:EE_|TY1PPF71E4DB9B5:EE_
X-MS-PublicTrafficType: Email
client-request-id: f170d211-4673-4939-a271-ed8adc2025b7
request-id: 9d13e3d7-1b62-4241-e856-08df4ef78270
X-MS-Office365-Filtering-Correlation-Id: 9d13e3d7-1b62-4241-e856-08df4ef78270
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|37011999003|6090799003|23021999003|15080799012|41001999006|5072599009|12121999013|19101099003|8060799015|19110799012|25010399006|4140399003|16041099003|3412199025|440099028|53005399003|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?RmhlSUlSUTlJYWQrdmoyaFVKSFpmR0RVVnBDS1hoREZjZHdhNkJIV2E0TzZO?=
 =?utf-8?B?Ukcvb0JMMTAxaERGRGxoYktJeHdzRFZtQXN1WXYrN1IzVWV6bXJqT0pHbjZi?=
 =?utf-8?B?VEVJUk9Qc2pVSVBHWVdZSkxiOGVENVNuY2VjaTV6K2JieW9ZeGlJOVRnUTI5?=
 =?utf-8?B?QnRad01FVGRlYjRsSmlYNGtTZ3JrVEpHR3k3OElwRjVQRkV5VzIrTzdOMTVH?=
 =?utf-8?B?Z0pWU1ZGUng0aDUrdWplNzhXUFQzMGc3WUx3WUxVc3dGK0pYTXhKR2JGdzdR?=
 =?utf-8?B?QjUzenI1b3YyV1M2K0dtQ2h1N2tiVys3bnlveGFaYWR6TkhlVUFHaDlpS3p4?=
 =?utf-8?B?dnk5TlNJVHJ6cUUyUkR5OExJa2hxaUpvR3d3WmZVdEpiVEQ4c254UXc0SzZr?=
 =?utf-8?B?U2E4UEsvZ3I0OHY4Q3VWY1M5NXlwWmxuUjI3ZjUxam5aQ3Z4L0FuZUZrNmtT?=
 =?utf-8?B?M3FpK2p1YzFmN1hpc1lQTEtrN2g1Z2tHczZQVU1qTmk3UjMrbHFiWktrRWp3?=
 =?utf-8?B?NTNwUkNzSThsOXVYeFJHSFhBT0VHZDE3VlZJOE83bG5WWUNDOEVWYUZCQjFF?=
 =?utf-8?B?cTBYVDdTU1M2N2RXY2wrdVFYTFVNK0hXeHJObmIyN2hBalZmcW9RelVvV0NF?=
 =?utf-8?B?MFJWSnJKMmNrK2JXWGxUWjJGK0xJM3lOZWF0eTYyL0JKR0dQM20yVFA0bksz?=
 =?utf-8?B?VjlWNVZRRjhqN1VvMmx3UmlnNk5ocDNJcjVGc2NlU051bXBObEtkN3REYlBD?=
 =?utf-8?B?Z0lRZW82WXJWSlNyc0ZDQUxOai91QzVlUVE3ZjU3TWlsdmg4L1lVOEprQ003?=
 =?utf-8?B?Vm04TlhBNTlqazlkRVNJTk9mc3ZRQUF6dWdkcWlMZFRXdzhibDUzbmU2dncy?=
 =?utf-8?B?TFRDTVh1WG1sZkpVemlEZFpiaWRDeHBuSUdud2dvL2RidUd6MGVkdnJWajZ4?=
 =?utf-8?B?NmdleCtnMW96akNybG9vYTJYRlJtVUs3N3ZJeE84anBtdnlHdkFaWlNPTU95?=
 =?utf-8?B?cXYrQ0ZRNkswbUIzZDB2VWlzYjB6SkRZMW9VeUFGY0JpMTJtQ09ZVC9taVcx?=
 =?utf-8?B?MXRCRjA4RkNVWmFWUzdGaDNNR1RHYVk4eVllMk9uM2J5NmFOai9uT2FlMzBS?=
 =?utf-8?B?S0RMbTdVVStIbUliejVlMkE4aENSWitaa2pvMjg2TFdYOGVMV3Q4czNyRFJI?=
 =?utf-8?B?ZDlBem1SeUhkOWdLbmRJT1BDaUx2NUZ1QTJoKzFQalBGVmpYWUpBZFlXb2Ux?=
 =?utf-8?B?dTNxdXNNbmlzSUtzTmtYVzZ0V001Ylg4M3N0blpzUnlnaHJxK1djL09oWUkw?=
 =?utf-8?B?UzFPUWdUbklJMytGUGY0OXJndUl6WVFBakIya0Z0cGJPYithdUp2cU8yV0k2?=
 =?utf-8?B?YkY4Nyt1Q3dzVUFoZks2NHYzenVzcUNPWVVGaDIvQWlFNFFNSUtFODZRcGpT?=
 =?utf-8?B?a1VBU2dEOTdoclh1aE50YjZXNCsrcGIxbGZzbkJGK2RQTHZtencxVHVBUFhi?=
 =?utf-8?Q?2uZ3XI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R1ROWThmTDAyZlY0ZGFkdTlMWUpFd2tZZFFidG1uK0oya3VLZXdoMGhIdlJG?=
 =?utf-8?B?MGs2VDdqZTZjT0phY3IrYmFRcXpoT0ZNN3RsVHk1QUoyVC9vcVZtd2pOaTNv?=
 =?utf-8?B?Y2dZYURCTHdUVHI0SE50S1VTdTAvN0RpTjBWL0ZEYjVsUHV0bVdRLzJYeGJU?=
 =?utf-8?B?cFJMNjNYRnpjOFNNL3ZrMGI0b09YcGkwdGJucWt6S0lYMFZZalF3eXdyT2dJ?=
 =?utf-8?B?RE5VajlvY0VIKzFSSlpTaVAxMVVMeEdWY0ZnRi9oMS9ISmh0OGYyM01UVE9m?=
 =?utf-8?B?alJURUdUUEVDWlJjNzlXYVdxMjl1M2FNcEVZRDVuMWVCeUxzQzR5VFJKT3Za?=
 =?utf-8?B?UkVqekg1cW9iMlNwckM1SURFTGtPN2xPbTh0RXpFWmd6SmtGSGlYOWtZMnlo?=
 =?utf-8?B?WG5VcWpsSU1VVVRFZTJZdDdpVmltZFFvUlhQcmh1RmEzekE2bWdWRFA1UDBM?=
 =?utf-8?B?RkhxVXhXZ1YwUVZ1cmZ3ZCtTbjNaL3FqWmpjWlBORURkblhOREUxWmNpNndl?=
 =?utf-8?B?RmtBdS8xK1hZMEZyME0wNTY0clo0S1BObld5czU4NlF5TFdCZmhnUGZpWFk1?=
 =?utf-8?B?eDFJWWg3NUhSbWJrd01LMktvSS9KNW8xNk41SndMWHMrcHNGa01HaHFHYVVH?=
 =?utf-8?B?UUdOZmM1cEsvUWZqdlViSHoxdHRYMVF6YVQ0V0tnOU9FeGJYWEFpbnlLeWMw?=
 =?utf-8?B?ZDNVc1FsT29WUDU0RFJaMGZVY003a1JZbFhJdjk4WURVRjJ1ZXlpMVVuY1Q3?=
 =?utf-8?B?cDRHTkRxRTU2Y2hrTXBPYzQ4VFVOc2EwREgzZmh4UVlndFN1S0JWeERwR2tU?=
 =?utf-8?B?Y3RpL0t3NVBZRDlDVVU0c1crL0FqMGh4d2FOdGV6OWd5T3hoUHFpZHVKUk1R?=
 =?utf-8?B?OHdBNHc5NkZuNlA5NjBvVDMrSU0weHovMlNKZjlQZVpEamZHNWM1WHoyUlhw?=
 =?utf-8?B?VTl5cE5yNjZIR0sxWWxrSWxpNXNxMWRQOUtZSEl3SXMrYjU0TUlZbFQxWk4z?=
 =?utf-8?B?c3RncTVZZFgzSHRZNHMvMExkM0R3UDNxWENzTHR5S3Q4SGQ4UHlKQjJwbWhU?=
 =?utf-8?B?aVR0Qnd4L29qeWt6N09YU1o0Nzk0a0szZTUyQmNWV1RkRjUxTTFtTnpxVlJr?=
 =?utf-8?B?eUJkYTExZytxMEFmVXZvc09hOUR0R3lWRUs2Yy9XblpneWsvZzhySjJ1UXFD?=
 =?utf-8?B?aU5UVDVFUU8rYlBWOU95V3dYeU9EeStJaXp4QTV5RHRDd1lFMFVjZ3Q2YmFm?=
 =?utf-8?B?TTlEenF4VzQvb25kaWJFSXFZNjFsUjN6cmJoUUdtbmZrVzVMTDdHRmlXVldk?=
 =?utf-8?B?K2pEM3BsekNCTWo0Q1JiUkVGbGloSjN2cjViYVU1VmtVZzk1QVRGQTdVcVRy?=
 =?utf-8?B?QTFrdmNZUk04Zmt2SmMwZjVUOWU0U1BhYmt2c013TTF6bWRhZnZuVnNpajZX?=
 =?utf-8?B?SnFORWtCcmI5ckE4dUdMaTdMcll1WmZZRGMxVnE4RVcvT2pIakhMbTlFQ1Ba?=
 =?utf-8?B?bHhybGp6WVVNVW56T1pFcXVVNWJCWnZKQ3FjblNLa05WeXJOczVrckQ2QWdT?=
 =?utf-8?B?RnhWN0FZa3lvc3dXeGwzSFFiYW5mL1NvQU9TSnhEMEhYMTZuWloxcnZWOFB1?=
 =?utf-8?B?UllKUVV4d3gyQURYamw2M1hSNjQwRW5yMUxsNFA3d3hrZEcrUFc1ajVhdXB6?=
 =?utf-8?B?ZDRZRmUza2lseWdYeGt6NHZ0alJsUFRmb2JCMnVHVWtPQUMzdXJIcEg4R1RX?=
 =?utf-8?B?WU1SYzA5ZXFXa2NiVmd2NlpvQi91UXV2L0s0Z25la0JBTTZtanhjOXVUc1pP?=
 =?utf-8?B?NmVaek1kWEMzTUNGclJTTmM2NlppeVp5TjlybVNoZXE5ZVpPWmtNY0o4TWJ2?=
 =?utf-8?Q?/qnR3vOCE9OkE?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d13e3d7-1b62-4241-e856-08df4ef78270
X-MS-Exchange-CrossTenant-AuthSource: TY0PR01MB5763.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:35:07.8439
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PPF71E4DB9B5

On 2026/11/29 5:15, Artem Anisimov wrote:
> Hi all,
> 
> Since 7.3.0, my Debian VM on ESXi 7.0U3 gets stuck when booting. It can be fixed by disabling IOMMU in the VM's settings.
> 
> I've tracked this down to commit 16f52863b2ec. I've built 7.3.0 with this commit reverted, and it boots fine both with IOMMU disabled and IOMMU enabled.
> 
> My ESXi host has a Ryzen 3950x CPU. The dmesg is attached to the email. If you need any further data, please provide an instruction how to collect it.
> 
> #regzbot introduced: 16f52863b2ec
> 


Hi Artem,

Thanks for tracking this down. I suspect the IVRS on ESXi lists the
IOAPIC under a source ID with no PCI function behind it.

Could you apply the test patch below on top of plain 7.3.0, boot with
the IOMMU enabled in the VM settings, and send:

   - whether it boots
   - the output of: dmesg | grep AMD-Vi

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 69f38ca8ff87..1f3a16bf48cd 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3211,6 +3211,16 @@ static bool __init check_sb_ioapic(int devid)
         val = read_pci_config_16(bus, PCI_SLOT(devfn), PCI_FUNC(devfn),
                                  PCI_CLASS_DEVICE);
  
+       pr_info("SB IOAPIC source %04x:%02x:%02x.%u, PCI class %#06x\n",
+               devid >> 16, bus, PCI_SLOT(devfn), PCI_FUNC(devfn), val);
+       /*
+        * A virtual IOAPIC may use a source ID with no corresponding PCI
+        * function. Skip the PCI class check in guests and accept the source
+        * ID from IVRS.
+        */
+       if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
+               return true;
+
         /*
          * The SB IOAPIC is integrated into the FCH (Southbridge), which is
          * exposed as an SMBus or ISA bridge in PCI config space.
