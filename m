Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796118749;
	b=wV1sjtnBAkuwJupJAgFLviBbTnQjR17NiIaAVPG00qQQYkdK001F8ON2Q24Fb0RVhvdn
	 CdsevW9M7IywZ9pS+rTHhwUUbM/D5cyp4CQ1/j3H2xEtkhQXBDDH981ZCX5quPn3FIK0S
	 fhHMhfsU64Vpl8nnXsFw8EC4SyxPaGaJrCbG3EdfijD0NODnNVCu322l2uCtP79qpIRKm
	 35eu2nB1NVmW+Xg+Vzp5F0brnMJdhvDbfhu/MhWahVhxRSWIXMg4iP5B1CqOozKFhOjgo
	 5fD0rHonG2Bo60EpTo8bqGirJrUyaoJqZq8bbmMJlWipvDCMOoQoDSBJvNuJFolsNUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VqbQ79Wx9ECcmy5MInj8ehPnp52JaIXnMwjVr5XzgIg=;
	b=PtcVeS4Qq5s/f6gbr9/CrE9LdeaLQrwSFsqVg8OX85rb7GHkaLJgDEHRpeZoIcEeKK/1
	 YVaE/eyKT8n7EeTvrOvOxjT87fsaDpxQ+JhnmXKTLrSLy2yaMwtEOB/mGXYxRVksbiSYw
	 ofnfSzJaUyeS5TnepgTThWHorQ+x/ET0ub2xOAT+T89ko06gEotd5/UGvY1ppJWzzjJTn
	 AYaZQIAMsRF89+1NjnsQUMvDhw6MChcH0ByToLBsPdnh42wopH25hqoOQAmyd6umFbpJq
	 z4QK9jEoMKATY1FgZ3uXMsNqlNyV1Ayz+rAvc7fIEbj4qd6F8RcTjD43iPim2Pg/EBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=deZZxk+U;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="X2f/GV71";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F38606A684
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 09:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F38606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=deZZxk+U;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=X2f/GV71
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B17Clpe2876797;
	Tue, 1 Dec 2026 03:51:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VqbQ79Wx9ECcmy5MInj8ehPnp52JaIXnMwjVr5Xzg
	Ig=; b=deZZxk+U8bHV6tFLnDdl375aFexqwShG5VFrYoe9qpztpreEK/N3ROZTj
	cZdHof7hs2oCg29WcVIEnhuBQdUzunOBWKvcZZfKcEn1KagwgODivgcnyqMv+PNb
	xyAF74eEPO0rQSPwiMttymijEWPstBm0PvuKeNkYbeBJfwu44OnVA5ov5PesOXAh
	uczEfvX8HL43u1exVe8yUBZHAIV05pdlm4J7sJsV9a9o/QMm2IJMdoJmonsbLPZG
	3qDR3IXoo4S3F0LN06dVgGGLDnQsEJ2FilpXEEs0JVlobE2YYS2Kwo28L/gyw4Vg
	tz7cPh38e5DJPDYl5nRlK/7Y7ZYRA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012023.outbound.protection.outlook.com [52.101.48.23])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9dpk4peh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 03:51:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXcUiYSJZAwxQQbCQ3ocbq0lHnRaZQhX10Nb3TTrwX+oBoAs5764jD/aWUMRmjCgtOZ5nBgSlZ+QELCkn5MoygjDDTdweYypXwneL5Sn2zttV1IITFvEMPSKQYpIIT5rlsMHr2RiWtPQkMfIopCQGu0PAXmBNmimsCF32p4pzHvIKCSNhDQSlRS/Pg/sHFnZ46tGzjeCueqik/CmWlP4EOCFTn+B+iMxT3ELKVouzDEd9bTQgsJPd8EkRFZkXHZ6WpLN+lKTYh3PCR19YyHyyokxxuYAknriHzo8JkBxVj8uGUU7KK811NRwIfD8IyzJphSCeNBJvx5pPKNl1fu8/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VqbQ79Wx9ECcmy5MInj8ehPnp52JaIXnMwjVr5XzgIg=;
 b=A+7g457nFJPSsyG4M4jszoLWbQqmwSBEZJ2QZhhtng+ybybcQmK2vDYF9US7rbBEaPGUMvQ1lJzhTyCnZM/2p4ZCT52DBWCUlUsqI2oXYRyzAs1zU5LuYjZW8js6XwIIp9uNRBdA2Mvp+0kNOxBfyIhiU8BNKzi5udzwZ3fIeNIVSqs65n+n//e1VY2LnGvuzTdgiDaSYmt9P8HGWOOECEioztBjpUOjfs3pDPDzLA9JIaTcQKwnLiwjnDeHP8+oy+WM4JIykdz0Ag6Sp6A0d2ToxC07T8WLlqqhwJutlDrVB9T9uerG9Qb8rHJx8ynVHMOfsIWmSU+2ZQ1Cr+ojxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=montane.tech smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VqbQ79Wx9ECcmy5MInj8ehPnp52JaIXnMwjVr5XzgIg=;
 b=X2f/GV71UadLTWChL7UNLp84psJcWqIv+rg7syYLG6waRR5qwCfs2imOgZAbFbns3nLrSBHGQh1wwgJT2WOv7EkU2l5ELH9k/7NY6psn9CM5VJk4tuQ1wrfs6pQMRADE5TB98Hif8D/kfeUplrSfUQoB0UsGoKFkEO2H2P3767g=
Received: from SJ2P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5da::11)
 by BY5PR10MB4209.namprd10.prod.outlook.com (2603:10b6:a03:207::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:51:31 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:a03:5da:cafe::9) by SJ2P220CA0004.outlook.office365.com
 (2603:10b6:a03:5da::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 09:51:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:51:31 +0000
Received: from DLEE215.ent.ti.com (157.170.170.118) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 03:51:14 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 03:51:13 -0600
Received: from DLEE209.ent.ti.com ([fe80::286b:c111:5b4f:ff9a]) by
 DLEE209.ent.ti.com ([fe80::286b:c111:5b4f:ff9a%7]) with mapi id
 15.02.2562.045; Tue, 1 Dec 2026 03:51:13 -0600
From: "Xu, Baojun" <baojun.xu@ti.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
        Mark Brown
	<broonie@kernel.org>
CC: "Ding, Shenghao" <shenghao-ding@ti.com>,
        "Holalu Yogendra, Niranjan"
	<niranjan.hy@ti.com>,
        "antoine@montane.tech" <antoine@montane.tech>,
        "andrey.golovko@gmail.com" <andrey.golovko@gmail.com>,
        Lee Mann
	<leepaulmann@gmail.com>,
        "pierre-louis.bossart@linux.dev"
	<pierre-louis.bossart@linux.dev>,
        "matthew.schwartz@linux.dev"
	<matthew.schwartz@linux.dev>,
        "linux-sound@vger.kernel.org"
	<linux-sound@vger.kernel.org>,
        "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: Re: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware
 download status check
Thread-Topic: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware
 download status check
Thread-Index: AQHdSbsX2Hmo6YLx80i87bh4CYcqkbcjzkAAgALbVoCABfaKgIAACkwAgA+hKACAAC6pAP//tJDKgAt0W4CAALjUVQ==
Date: Tue, 1 Dec 2026 09:51:13 +0000
Message-ID: <3a7685b52ad14928828ff36f717b9440@ti.com>
References: <4d940e83-a3cc-4b2c-8f1f-9a4ce67c1f89@leemhuis.info>
 <20261113124358.11823-1-leepaulmann@gmail.com>
 <52ec243f-5d13-4260-86cf-57800e1b887a@leemhuis.info>
 <075d49a5-8595-4fc2-9180-b7e98a4dfefb@sirena.org.uk>
 <8e3ca22e2bbf4cfcb6b807d5f1c3b058@ti.com>,<6b3731f3-688f-4572-8dff-be69d4e66b54@leemhuis.info>
In-Reply-To: <6b3731f3-688f-4572-8dff-be69d4e66b54@leemhuis.info>
Accept-Language: en-GB, zh-CN, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="Windows-1252"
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|BY5PR10MB4209:EE_
X-MS-Office365-Filtering-Correlation-Id: 377b7ae4-cfbf-4c7c-440e-08df4f90ad53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|6133799003|22082099003|18002099003|4133799003|261021135927099003|56012099006|261022113327099003|4143699003|261022105027099003|261026135527099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|261026140227099003|261028144727099003|261021133027099003|261102123227099003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Wo9vSs2/Lh9asKGNuE1HWJLYNjD62zz7Ja+97dFaSWALESnDmAsxslTT+tyqmjFmKeazmrDRNkZAwnfzTGJ1PJuINxyeNbU2qsbpSqbnhTnvBWZY7pWAnEXYEgLDVIlOewHSdUm/3c0HmSNmjcVf6DrIHP/ttPx06Md/6Q1qH7090rmtC/vxWgJnMth5RpTsHgx1w60H9zHG3PrHILUV93deQgAt0WdTpJRMg6V1uoMwecYdD+8DqqIBSbdkB0EKhKlqDPHEC5IK59qPJb0DK4IEPMSVp7931suh4gEUw6vwuxDt+V6MKTmG1Jq8ojAV6igcgwTbi+fFIkrplSDFcgp8DFy8pEDyrS3BmpP/zKy3LwTRZ+y5wSp6zb1O22zcrQclQZ0Wc33ZFxUHU5+RCMAP33Xd6ga7g+Vx2ifFLzd5axAjP51vjtrHzk2CB0bBN3HIWRXmCK8f3o7HhcDjKzhbGTWfk4ipDpCcGWNWtrM12Cf2qfKYud+tSlQqqY5ULZTw11g8hOQtWsCe8N1dm5qrNdnAhpiVhZcR5fgqo96ntMnuk7rJb1FyokmeNBjV4Xo81fmmMYVF9Cl+R4qnCrB/0LVOUCL52a7wGLnKUWoySn3UFkLE1GEf0V4SUXccZJ4MLUSrp3D52pXIqn9ouw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(6133799003)(22082099003)(18002099003)(4133799003)(261021135927099003)(56012099006)(261022113327099003)(4143699003)(261022105027099003)(261026135527099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021133027099003)(261102123227099003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xHEzLQp3gGnTxImOPi9LMdwwpebN//SjeqcCa75+jgxhn1p8Y8t/R39WS1SX8qQBdy46NLEUOEWhvVOubsCxt8cpJ3D/r6Pf5GguGDZ7BzCn9no3NWS8TnfqrB07F3ori+AX1N36xrUAggnnZ1xR953+tMUnSE8K+d+KcgUixiqBM41FgeDpOuwWOy2hgpDBpBbWhJdYED8/09eEcDw8Z1YzZy29T8vdlu8ezhamS+Jhc9IXZzy6KoF0nSYjHx/NckaV2CZi8A2vXzoJnVIriqoXambGRIyqtgKL4+6n64ciKcyf7I+GSPIvoG/XOSX7tSLIuQhjNL+kEc4/o1+EEJmU0aplTqoqR/XRwhQujn4xq/NRCxWsgzXSXP/T8cm+rc0YSGHew1sO4avAiaK5ntUd5k5r9xiQc0mwwlq19FrGsJvSsnoCl3w9xaccqZLp
X-Exchange-RoutingPolicyChecked:
	nTrQWZ8gW31gKKovOL8e5q+0j+mzthACCV7tooh2PcS1smXbTthUrrTIY7SNUsHWf6kG+eAVyXLjXoR30p5WmHToAD5KFYSY02OuPNVuXAiv837r4bYZq8g2Gk8gLihUSufUyElaWlQCRY5G+eByhRCsffi6umFlcs5tsVW8DeNeVXIm7XTqLn1QF52iuIz1J1nS5VorRJ0nVUtt6wj9NXhkgAlNJMaRF2ONMQQjPA3fLyhaj08kMNDpn+n7lV2Ie24snzs7ye4Ch2kZ0aq8T1L/uGISGWwhbHNjVoRnFge1FWG5k6wrTtRq69Oy2aufwnDOGqk1h2Ea/Q+ZnNKzSQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:51:31.0420
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 377b7ae4-cfbf-4c7c-440e-08df4f90ad53
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4209
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX50XlHIcSF39m
 h5QL7K1YeRkzbgP09edudvIARlgOwCMhNgKV8nd6y7sFa3pZbgzHM6NjuqrpZFVqnaOBpver17M
 ZFVIPWQqjvCWXHiRD6EH59cwz2Dfelo=
X-Proofpoint-GUID: FGwEnLTKSk737GevZnWCLXDt0LwwzuwH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX9jJII4DmFIDo
 ZRqehKJlipElsjntQwZXSAtVW91zv4YHUWVAVkrYJUEWLz4dFbUSDaJmvmgZfyRDjBvYhQisGPF
 xRJa4IdXELTCJSML81SsEL4myq7Fub0rGX5Xfvl7D6AFlm7sefAXU/EZ4id1+3Qb2KUbSxF6bk4
 Cl4K94AoEky4Ds3TyVYKWze2FtytB9xO4LrzxQOqZKOHbneAeO6NrmcFojjlKx9VA6tIy8YHMeS
 /HqKS150LEp6nstH0gZU46hrsPvfXZeCkKvfERcCO5qy9Ka9b8DCc+kgJx/pZDqk5RxFX0ofjrK
 dEG1oNX0y9WyDEUOXOcnxPMY1ZAyjJOzzOEN0yC5lMMeeixN7tQp3YHtVpRHr2RMX19tV9rfQ9e
 NeYhnDBv6T2LlnNCK49NZzLbs97VNw/dByLwleVbJRYHIuBIWJuc/wnDtoyeIr7km+CgwK97Lj6
 K+e/mMfrtxbB0rWSWqQ==
X-Authority-Analysis: v=2.4 cv=BbpNQbt2 c=1 sm=1 tr=0 ts=6b0e98a5 cx=c_pps
 a=WV97qI32orZZISq0e28SMA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=xqWC_Br6kY4A:10 a=HSjQpOrDgPAA:10
 a=N659UExz7-8A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=lAgNKBcoAAAA:8 a=pGLkceISAAAA:8
 a=-pc8qcRfPq3McCCtLigA:9 a=pILNOxqGKmIA:10 a=drE6d5tx1tjNRBs8zHOc:22
X-Proofpoint-ORIG-GUID: FGwEnLTKSk737GevZnWCLXDt0LwwzuwH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

>
>________________________________________
>From: Thorsten Leemhuis <regressions@leemhuis.info>
>Sent: 01 December 2026 00:36
>To: Xu, Baojun; Mark Brown
>Cc: Ding, Shenghao; Holalu Yogendra, Niranjan; antoine@montane.tech; andre=
y.golovko@gmail.com; Lee Mann; pierre-louis.bossart@linux.dev; matthew.schw=
artz@linux.dev; linux-sound@vger.kernel.org; regressions@lists.linux.dev
>Subject: Re: [EXTERNAL] Re: [PATCH v7] ASoC: tas2783-sdw: add firmware dow=
nload status check
>
>
>On 11/23/26 16:42, Xu, Baojun wrote:>> From: Mark Brown <broonie@kernel.or=
g>
>>> On Mon, Nov 23, 2026 at 12:24:40PM +0100, Thorsten Leemhuis wrote:
>>>> On 11/13/26 13:43, Lee Mann wrote:
>>>>> On 11/13/26 13:07, Thorsten Leemhuis wrote:
>>>
>>>>>> But if not: Lee, does a revert of the culprit fix this?
>>>>> Yes.
>>>
>>>> Hmmm. After more than two weeks still no reaction from Baojun Xu so fa=
r
>>>> afaics, neither here not in the ticket mentioned below. Lore also
>>>> doesn't find any other messages from Baojun Xu since early Nov.
>>>
>>>> Mark, do you know how to bring this to the attention of the right
>>>> developers? Or should we just revert the culprit for now?
>>>
>>> I've got no better way of contacting them than anyone else here; if
>>> someone wants to submit a revert explaining the issue...?
>>>
>> Please accept my apologies for the late response. Unfortunately, the pat=
ch
>> failed to function correctly on my 4-AMP platform, so I have reverted th=
e
>> changes. I am currently looking into the matter and will provide an upda=
te
>> shortly..
>Xu, Baojun: did you submit some update or a revert? A revert really
>seems to be needed here, unless there is a simple fix that can be
>quickly reviewed.
>
>Or is this change your submitted earlier today supposed to fix this?
>
>ASoC: tas2783-sdw: ensure PM runtime active to fix no sound issue
>https://urldefense.com/v3/__https://lore.kernel.org/all/20261130000912.492=
-1-baojun.xu@ti.com/__;!!G3vK!Wc1gyNWwooNzB1Jl3l0mNxqRRfWY4lK-M5gTEwaf9LpUh=
V5Ww10wSpi8_vqNRRaLwJl_9Npw2M2ayJVAeEQPFGCj$
>
>But it lacks a Fixes tag, so I doesn't look like it.
>
>Ciao, Thorsten
>
Hi Thorsten,

This is another patch addressing the no-sound issue after several reboots.

Regarding the revert patch, I don't have an HN7306 on hand, but I tested
it on my side across 2 4-AMP platforms (Cashmere-A (0x103C8EF5), Sundae
(0x103C8F6D)) and 2 2-AMP platforms (Koki-A (0x103C8EA2), B5605CAA (0x10433=
5E1)).
All results show no sound from the right speaker after applying your workar=
ound.

I suspect something may be off in the BIOS settings =97 could you help shar=
e
your ACPI BIOS dump?

Best Regards
Jim
>
>
>
>
>
>
>
