Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796378293;
	b=LR4uHWl3Q/buEyMDvISCTpDUAibqcPRRoU3qTuAGOWtCvqsrKREfPVV46VK6IWmfSj61
	 DB8bvCB9pTUOOfKOnT54JfzUJDYdL9Q2l/duvXIv1OukUB90rd+Ke7Ji5eh9u0JobWPy0
	 gSemhZv47B83qL/rrt+O1jAuU+xaJwNlbXFZ6AVWnS6V+ODuYih7d2mW+jR7D+4aHcDO5
	 uzmiN91LCELkBfvpAEv27gFVowusr9Aptf0NDTJ6wCglP0SXoJThyjZ+NhPgW9QrQnqfp
	 1MDZLD3LwMu0DJKkTi3lKl2d6O1Qxw2vw6ox8Wb55VGofeyOV49gICfkj+CMrWWU2VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 MIME-Version:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 Content-Transfer-Encoding;
	bh=n2EVMnfbkCDYiAbf6yCSn8zBFBTenE4Y+wZl36OLHBw=;
	b=XA78jAbZCOzjoe/ltpcM2K17KdPq85HfQnb2k5ODdXq78qbVKwtYD8yYnXNDY1EgLNs4
	 xNjOg1O3cLOvAamF03BPVgrs9J0n6RTSSOkVGPFfSDcYEybWjTTODSQW8UGgFsk1RX2Nb
	 KZmlXx+Z8SPB+5223898NItG+rlpmuMYJCEP+LQoTUYB1tbQUvY9rYRvs7uiTjlTBjFv7
	 Uod/nGX1I7aw5FAQc/vZZjoEbWUf4NYOOJMIgP2I1xUtCDXO58Lso8cg7/cF7rlcO69gw
	 H5m+ZHXTbeyRTGlbIXPubrua4IdZK9zKKLutSuwRt+b3IcQiaUSo0Qjjofg7zBN8mCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a1S4+Yxf;
	arc=fail smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF2F606A32F
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 09:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a1S4+Yxf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796378293; x=1827914293;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:mime-version:
   content-transfer-encoding;
  bh=n2EVMnfbkCDYiAbf6yCSn8zBFBTenE4Y+wZl36OLHBw=;
  b=a1S4+YxfFMp2YBqWRJ7PTVEiI/0FSsdKsJk6cQFaa30O7HCg9zdVll4D
   KLP9KbGks9ArYomrD6KlQ7eI6q/B9gne2r6phMlyPx7rBPgbgbTFnKI+7
   mkxnaIRgjcBaXRWv+nCAAHcfA1nu4F78CpQ5ov/OQFooPlIIxzCjBHFTc
   44+aBzNr8R0ceY/Q108ZCQbYi8yoQ317mTtjz7pu6VMM5QVbJz98BaUaz
   A40hBwXAHFgL8V3mKJwv3zKts0NgGLGUdl2LheSImDmgIpjE9cOfqIo8k
   1RX3Kt1XFlpcXDUdUcAhoi5xBO9ZLS//faodyR88aBGBLy4d4MfferVHU
   g==;
X-CSE-ConnectionGUID: LgdbTUGiQO+oKmOS9H7tyg==
X-CSE-MsgGUID: 7RqKzVE9TG+MUNsi0lX9ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5271694"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5271694"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:58:13 -0800
X-CSE-ConnectionGUID: rH6nTCJfT7WeddRAq9ImzQ==
X-CSE-MsgGUID: jBF3v6VnSwCiGMg39ECJAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14167484"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:58:12 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:58:11 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 01:58:11 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.30) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:58:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NLhpQcegvFK0lQqWHsw6kEA05BCOI5AJjAoFg65o9vULFiXgv1FottweL8FtzhI+/FCKRqAS/Oi5FugQHOvALe4fbpR9WCHVJ5K0iYNbYb+N2Abs/dxbAQpRTUQ1tht7eDH7llqqab4itL1zgEcVqItG1meoFTcwRZV2CyQA81k7nJHClU5n6eBP1OxhlnkBmzOJmmrS7JHiD9bzJeKOydIYPwFCFxUrpad1wQ4tL5vI+Cg1Q3m+dzaqGBaWWczoywi5B6UKHF8M7/xPHor9RkjdEVCyx3HNOAQhxMY9q/BMlGe3A/WEspRRKEwI6uQ5/qPp0LMImwCaggETo6Nm4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OYyMOoGNw4igVFWf0/jknA2rfP1oQdJPjSOHNppDpA8=;
 b=P4OW8+CeDER7sFyMOGHEzmQyF+3+O95sU0hF5faYqOTOpFFc4o33NCyx55KwAedSw3hRO5stJD7YDxYjdHoqI3AUBkAlQsVdR02yyDGUGFbe8mbnH6hl/J7vhSsoGzjkxoiFzo4kAD5HzpTFg/6OepPmOtwYoK4ujGSDtvqxVBi1TgHjoE/hY7nr5EDG5phv8cjlhc5KMAUG1WMIATVYUUqTyUEkVwdpoFURBzyfXQMXlhE8h3fkLdb/kpJNU5ucXyVdCDQbLT6LdcVjbG6vRxHb+M+3v50jFo1EnWLMb0a+jqtTdQYxErOg5HUQBM9DzrvO/EWDyaUaNiDEhtssYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6622.namprd11.prod.outlook.com (2603:10b6:a03:478::6)
 by SABPR11MB9937.namprd11.prod.outlook.com (2603:10b6:806:4f0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 09:58:04 +0000
Received: from SJ0PR11MB6622.namprd11.prod.outlook.com
 ([fe80::9217:d104:cdd2:ab18]) by SJ0PR11MB6622.namprd11.prod.outlook.com
 ([fe80::9217:d104:cdd2:ab18%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:58:03 +0000
From: "Berg, Benjamin" <benjamin.berg@intel.com>
To: "pkshih@realtek.com" <pkshih@realtek.com>, "iacobcatalin@gmail.com"
	<iacobcatalin@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported
 on channel center frequency
Thread-Topic: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Thread-Index: AQHdg0Yo52UF0zbvNkW7kQIQyszP87dLiksAgABCQoCAAGEGgIAAd8WA
Date: Fri, 4 Dec 2026 09:58:03 +0000
Message-ID: <e618dce9c12c58ed3540cf22ec6b921f24d93557.camel@intel.com>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
	 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
	 <axHSkgKqLqbhSANJ@toolbx> <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
In-Reply-To: <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6622:EE_|SABPR11MB9937:EE_
x-ms-office365-filtering-correlation-id: 46ccacb1-19c5-48fb-7886-08df51ed166a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|4143699003|22082099003|18002099003|56012099006|11063799006|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261009223027099003|261022105027099003|38070700021|261022115727099003|10067099003|261021123027099003;
x-microsoft-antispam-message-info: fM6t0RIRK0GZIyMG0hw2zhgo/YC1M/1XBT0oJGM+9G2g008gJFf0mHJUsK1+EOGLXgbCfPmxMLYiCPAxrpTijG8TDPyRxraKKhVlINIkRrzOMOsTyeyKh5Syn+O0EXG84dGMiynQKcgVUskYjJx5qjBPFl8I8LZZTI/cemj/ePoLdz+VQxU7hjLkJXMLRbOKDaVOXa6MwnrLyUda64pNo0Gi0gm73gGJexYkO3y8StlL9+ejIXFaWES6RMRI8zeXmM2ckXkyoJMTrRmQfRUzsNITm2QT1p4mNwmouUkVmTJFRgZSB7CuBGeWiVUnj/dT2m2vMDc9yY4Lk4W7NNnubctAGZLTe3QPlzCyppgbvNHcWfObXjNpBvR6746HmvXp3ntCUPIftgqjR84E+hoOVhnN+5vvXs8QfqB1AQdb2oB3q9y+A2Nf3uowF5t1G7cxvcILhV8uCZvrB5cR8+VVJ4D+m99GOEOtatVwdPHIS4CNsKRWb5xQD70rHMLEg/5Gh7xNmDx0SueGjpVdMLqE9MGFlsM/vltIeUj/0iWlPnF6z2FoQP+QuQgyN3C5fl2Wklb8rwEejhysnZUX6pZGplEiqqGeavpdRqWo3WtF0rHUg2/8pfF+Wq9T9RYQrtGVbRip6e9yFvWF7HunaH0xl0Pjvw+DKOg93izJ35aWh4npjt0xrqkTqEJAF2YknJzu9zCJ7GzBSxqK7ol5jiPyhhJGhiwt+dnWBhKnibhLF3U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB6622.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(4143699003)(22082099003)(18002099003)(56012099006)(11063799006)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261009223027099003)(261022105027099003)(38070700021)(261022115727099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cGxMd0c2TjlKayt2c1dpdGhMTkEzOTEzUnpOL2NMaDNsK3FlUFoxR0NiM2N1?=
 =?utf-8?B?UVpDQkpoQ1daM09PSFJzZFQ3WUZqczdwNUtVdzJIbTlSZlhCWDhkOEhZYm5s?=
 =?utf-8?B?Zk9QMUtsWWo2MDVLYnRwSC9JbkNoNGVoaFRZVUFvY0cvZllMRkI2WXBIMm1I?=
 =?utf-8?B?S0pvQXpoeU41VVBWTCs5elB1OVp0b1pOZzFCTjlVaWZFYWMrejUyakxWV3dq?=
 =?utf-8?B?ODVsYWpnaFhtU1Q4OVAyRHhwdFBpN045M3owUlJGbXJTS3Y2cWhZTS9HMk9a?=
 =?utf-8?B?L3dwR2hWTzN2ekVRLy84L0lORHRoMzBrTU5YeGZoT0I0UUFSWGNXZHdBMW45?=
 =?utf-8?B?UmoxVEt4aVROUEV0YTlORG1pTFBYT1grNWs4bkRiMFNUajlUV0s2VCsvS2hm?=
 =?utf-8?B?MnRDS0dCYjVDM0hJeGlhbGtWbjBPL2cySmlZakliTTRoNllJNjJHVVY1OTRN?=
 =?utf-8?B?WFc2RVhEblZLU096TnhHcnR1aktGU1RtQ1BaME1NeGJXMXkrbGl5WmtMN1FE?=
 =?utf-8?B?WVAzTFF4b3hZZWRlY0ZsL3J6YWZibW9TTHg0Umd5K2tzZnZscFZ2Nm5XVnVR?=
 =?utf-8?B?N1YvS2VYRVBrNXlQNUFGVzJtNU85ZklMYjV6M3VvaFFrcTJsT1ZnWkMwZ0wx?=
 =?utf-8?B?bEM1ZWt0WEtTOEw1OXMzNnd3RFF6NE9EL1lNNXk2QXVENHFGazY1Y3NkZFg3?=
 =?utf-8?B?bFM0eDNFcEw4WTRFTUFaK283TGMwbU5FanZqOXhkSS9FSUk0Wk9Ca0RhcWVv?=
 =?utf-8?B?bktYeWMrKzI3WTVIUjZYditYNzg3aEMrSi9SdjVXa1dtRE1IQ005R0FtRWFZ?=
 =?utf-8?B?ZE1BV0kybzF1ZHFNMTJDZjlCYnJWSW91VGtmb0Roa01qbmdNcTN2OExmQ3JC?=
 =?utf-8?B?Mnhsdk9ZVTN5R0ZjaS8xRWJJZkQ5ajM1TUNKQXN3VTdiQUdaZWZSR2UrY0NU?=
 =?utf-8?B?YkE1aExka3NRTURXV1p6czlDNlFrNlFhWkxobHFYMHhTdTRBbzBMaUtOcjhB?=
 =?utf-8?B?WVhwVUdzT3VUbG1uK0luNEY3bE1QaVRVTFRkQWIyZHA5aXMwaGtwMFJEMm9R?=
 =?utf-8?B?VDhCY3RFWVZ4cWVjVWJvRmdDK2JlNkp1SnQwWnNQak5KYkN5cXo4cVpYMlZE?=
 =?utf-8?B?Snl5a01wdHhFL2FVa1k2SjB2dnJmVGtKZENBZGZFd2d2ZVFNTFJVTVJKV2Nz?=
 =?utf-8?B?K3VIM1BwaEhpQ0Zuem1yQlJxNXB0WHdLY3V0WTBjd0lhZlgzQmZKL0g1eDFv?=
 =?utf-8?B?czhsaHBsNFhVdFNma2s0VktnNFRFQ1lyR1c1RVBrdkUvcXZFcTJyUEs3S3hP?=
 =?utf-8?B?UzVkVmxnQWQzelJUUTNrMmJUZkk5MkJIcXp6Ylp0N1I3TGZaR2dOVzN6SStL?=
 =?utf-8?B?NFhvcjhTbG9KTFIvakgxdmNlakZsU09ReU5qck55Z2NQRTNrTjl6NXdURGpp?=
 =?utf-8?B?eVJ6aFZnSm1qN1dCSkRhVVpnK3hDN3dMbTJVMG1kWHNTT1o5M1ArdFh5TzNq?=
 =?utf-8?B?bE8xclluMCs0d0pjRHhnMmF4QjFZYUpZV29vMU9ENE8vc2kwcTYwNUZsenda?=
 =?utf-8?B?cEE3elBlR3JwZ0RuclZOQXdnYWhXY3pOVWRqTVU0VUk4VGdyTSs5KzZHd1Zx?=
 =?utf-8?B?SnFRa3F1YXJnK1VpOHBRYU92MjVXU00zZVBoVkNPaHZtemM0dUNseVd1cXAz?=
 =?utf-8?B?UnVuTmY5SGJVd0NXczZmUEh6S2FGczhtWG0xU2NvZlZnTTl6Z1BNSGxDKzhs?=
 =?utf-8?B?NFgxSXkrZjJkZ1VqMDdlb1E3QXNsTjNpRFMyZDc3UlJkSDNrSmdpVC9JeEJw?=
 =?utf-8?B?eUNUcTM1ZUJuQ1NQcG1UMHd2Y2RDYU8rY21xWlZSWDNjbXVuRWRsV0dUKzQ3?=
 =?utf-8?B?OU02RDM5N2JjNWdzbzVTdXVIRTZDTkVyZld3VmpVcVdTOUVQQ3I2NFM4K0g3?=
 =?utf-8?B?Yyt0cTdDK3luSmE0amZJYktBOWJraHF5TGZjZDdjdTJ1M0RkV3FKQ09CeVJI?=
 =?utf-8?B?ZkpUbWxpRmVRUVJCQWhLRXMrajFLUWFnMklibnNhTzUrR1lqSXk5c2NLcVVF?=
 =?utf-8?B?QmxQNUJqVjhGeE9yUzdnZHN2OWtOZ1BWUUNhYkNUeDVsbGhNemxYZXFXVkxk?=
 =?utf-8?B?NFN2UUNDNXR3Mk1VUU9UUUpvaTFFS2t5YWd3a2d6QWVFcE5BMVZyV0tycFNW?=
 =?utf-8?B?U3RJZmc0RHMzK0JOMGE4U0J5Y1VFUjcwbnFvM1Jrdi9JQTl0S2lxbTlGWDN4?=
 =?utf-8?B?aFZ5bEw5NHZkR0RjYThkT3FaczRUKzFoK0pVQXRaTkdiMUw2SVpYeEJpRlVK?=
 =?utf-8?B?NmRGbDhyZEozL3RhbVBzNTVIS2plNWNmQ1FkNExEaGxzSTZIZnBocGMzZnpn?=
 =?utf-8?Q?dlEpUrXOsbHFYOl6L+bUy/R2bP6QTOgK6ukuSKN+9Mcps?=
x-ms-exchange-antispam-messagedata-1: WctUxD9768Cx+ge3z27zczFsHAvjkTeJck8=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3878FEE9CDB1024880B49F357D95F6F7@namprd11.prod.outlook.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: d+MoykIsxBhSRDAatgZ8unATc1Rilt0J2Fpy+5KlhXChz4jnIEP0+dAzrql7m3mbL0SN2GR7dPA4bREB0SdpbASl/FB/8ZjgQNsr6qRSRBI6uuW6HKONbehUTUJH7QF7tNRaE2lhYsj1iqpKS23v/LeMMJa//qLc1nzIek+gIYSkwnhSaAmb1SFfwaaiRLJ/EwHh4MnfsQUY1kAyeLaxBgJbRkPgFtLiBh3TA+2ryzMcY47rqOAl+m6s6dVyVTltpdqNot1VlKmvZlrzVVmdxOZc5C7k6DBE6UrdGCEm5WRIXRZLhgPwTHiJ2ogBIvwt2uLgTXTsCwfBSvO3QjlaKw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6622.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46ccacb1-19c5-48fb-7886-08df51ed166a
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 09:58:03.5030
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rtR7whv0T2pxUJ1z1wju47AMSWIX06Gt8yiL7nrqsOy3UaEsFxN/sn0WTi3OdoSQjDzQXA9IviBQBiMJxQMITA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR11MB9937
X-OriginatorOrg: intel.com
Content-Transfer-Encoding: base64

SGksDQoNCk9uIEZyaSwgMjAyNi0xMi0wNCBhdCAwMjo0OSArMDAwMCwgUGluZy1LZSBTaGloIHdy
b3RlOg0KPiBDYXRhbGluIElhY29iIDxpYWNvYmNhdGFsaW5AZ21haWwuY29tPiB3cm90ZToNCj4g
PiBPbiBUaHUsIERlYyAwMywgMjAyNiBhdCAwNTowNDo1OFBNICswMDAwLCBCZXJnLCBCZW5qYW1p
biB3cm90ZToNCj4gPiA+IFNvLCB0aGUgZmllbGQgaXMgZG9jdW1lbnRlZCBhcw0KPiA+ID4gDQo+
ID4gPiDCoCogQGZyZXE6IGZyZXF1ZW5jeSB0aGUgcmFkaW8gd2FzIHR1bmVkIHRvIHdoZW4gcmVj
ZWl2aW5nIHRoaXMgZnJhbWUsIGluIE1Ieg0KPiA+ID4gwqAqwqDCoMKgIFRoaXMgZmllbGQgbXVz
dCBiZSBzZXQgZm9yIG1hbmFnZW1lbnQgZnJhbWVzLCBidXQgaXNuJ3Qgc3RyaWN0bHkgbmVlZGVk
DQo+ID4gPiDCoCrCoMKgwqAgZm9yIGRhdGEgKG90aGVyKSBmcmFtZXMgLSBmb3IgdGhvc2UgaXQg
b25seSBhZmZlY3RzIHJhZGlvdGFwIHJlcG9ydGluZy4NCj4gPiA+IA0KPiA+ID4gYW5kIEkgYWx3
YXlzIHRob3VnaHQgdGhhdCB0aGlzIHdhcyBzdXBwb3NlZCB0byBiZSB0aGUgY29udHJvbCBmcmVx
dWVuY3kNCj4gPiA+IHJhdGhlciB0aGFuIHRoZSBjaGFubmVsIGNlbnRlciBmcmVxdWVuY3kuDQo+
ID4gPiANCj4gPiA+IFdvdWxkIGl0IGJlIHBvc3NpYmxlIHRvIGNoYW5nZSB0aGUgcmVwb3J0aW5n
IG9uIHRoZSBkcml2ZXIgc2lkZSB0byBzbw0KPiA+ID4gdGhhdCBldmVyeW9uZSBhZ3JlZXMgb24g
dGhlIHNhbWUgZGVmaW5pdGlvbj8NCj4gPiANCj4gPiBJIGxvb2tlZCB0aHJvdWdoIHRoZSBydHcg
Y29kZSwgaXQgZG9lc24ndCBzZWVtIHRyaXZpYWwgdG8gbWUgYmVjYXVzZQ0KPiA+IHBhcnQgb2Yg
aXQgY29tZXMgZnJvbSBoYXJkd2FyZSwgZS5nLiBwaHlfcHBkdS0+Y2hhbl9pbmRleCBpbg0KPiA+
IHJ0dzg5MjJhX2ZpbGxfZnJlcV93aXRoX3BwZHUgYW5kIHNpbWlsYXIgY29kZSBmb3Igb3RoZXIg
UmVhbHRlayBtb2RlbHMNCj4gPiBhbmQgSSBkb24ndCBrbm93IGhvdyAibm9ybWFsaXplZCIgd2hh
dCB0aGUgaGFyZHdhcmUgcmVwb3J0cyBpcy4gSSBleHBlY3QNCj4gPiBQaW5nLUtlIFNoaWggd2ls
bCBhbnN3ZXIgYXJvdW5kIGZlYXNpYmlsaXR5IG9mIGRvaW5nIHRoaXMgZm9yIFJlYWx0ZWsuDQo+
IA0KPiBVbmZvcnR1bmF0ZWx5IHRoZSBoYXJkd2FyZSByZXBvcnQgaXMgY29udHJvbGxlZCBieSBm
aXJtd2FyZS4gSSdkIGFzaw0KPiBmaXJtd2FyZSB0byBjaGFuZ2UgZnJvbSBjZW50ZXIgY2hhbm5l
bCB0byBwcmltYXJ5IGNoYW5uZWwuIEhvd2V2ZXIsDQo+IGl0IHRha2VzIHNvbWUgdGltZSB0byBk
ZXZlbG9wIGFuZCBkZWxpdmVyIHRvIHVzZXJzLiBDYW4gd2UgYXBwbHkNCj4gdGhpcyBwYXRjaCBp
biBhZHZhbmNlPw0KDQpTbywgSSBjb3VsZCBhbHNvIGltYWdpbmUgdHdvIGFwcHJvYWNoZXMgaW4g
dGhlIGRyaXZlciByaWdodCBub3cuDQoNCk9uZSB3b3VsZCBiZSB0byBqdXN0IG5vdCByZXBvcnQg
dGhlIGluZm9ybWF0aW9uIGZvciBkYXRhIGZyYW1lcy4gVGhlDQpsaW5rX3N0YSB3aWxsIGJlIHNl
dCBhbmQgbWFjODAyMTEganVzdCBkb3VibGUgY2hlY2tzIHRoYXQgdGhlDQppbmZvcm1hdGlvbiBp
cyBjb25zaXN0ZW50Lg0KDQpUaGUgb3RoZXIgY291bGQgYmUgdG8gc2ltcGx5IHJld3JpdGUgaXQg
aW4gdGhlIGRyaXZlci4gVGhhdCBzaG91bGQgYmUNCnByZXR0eSBlYXN5IHRvIGRvLCBhdCBsZWFz
dCBpZiB3ZSBrbm93IHRoYXQgdGhlIGZyYW1lIHdhcyBub3QgcmVjZWl2ZWQNCmR1cmluZyBzb21l
IG9mZi1jaGFubmVsIG9wZXJhdGlvbi4NCg0KVGhhdCBzYWlkLCBvbmUgY291bGQgcmVsYXggdGhl
IGNoZWNrLg0KDQpCZW5qYW1pbg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXw0KSW50ZWwgRGV1dHNjaGxhbmQgR21iSCANCg0KUmVnaXN0ZXJlZCBBZGRyZXNzOiBEb3Ju
YWNoZXIgU3RyYXNzZSAxLCA4NTYyMiBGZWxka2lyY2hlbiwgR2VybWFueSANCg0KVGVsOiArNDkg
KDg5KSA5OTE0My0wIA0KDQp3d3cuaW50ZWwuZGUgDQoNCk1hbmFnaW5nIERpcmVjdG9yczogQ2Fu
ZGljZSBNb29yZSwgSmVmZnJleSBTY2huZWlkZXJtYW4sIFJhbWFjaGFuZHJhbiBTaXRhcmFtYW4N
Cg0KQ2hhaXJwZXJzb24gb2YgdGhlIFN1cGVydmlzb3J5IEJvYXJkOiBTb25qYSBQaWVyZXINCg0K
UmVnaXN0ZXJlZCBTZWF0OiBNdW5pY2ggQ29tbWVyY2lhbCBSZWdpc3RlciBCOiBBbXRzZ2VyaWNo
dCBNdW5pY2ggSFJCIDE4NjkyOA0KDQpUaGlzIGUtbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIG1h
eSBjb250YWluIGNvbmZpZGVudGlhbCBtYXRlcmlhbCBmb3INCnRoZSBzb2xlIHVzZSBvZiB0aGUg
aW50ZW5kZWQgcmVjaXBpZW50KHMpLiBBbnkgcmV2aWV3IG9yIGRpc3RyaWJ1dGlvbg0KYnkgb3Ro
ZXJzIGlzIHN0cmljdGx5IHByb2hpYml0ZWQuIElmIHlvdSBhcmUgbm90IHRoZSBpbnRlbmRlZA0K
cmVjaXBpZW50LCBwbGVhc2UgY29udGFjdCB0aGUgc2VuZGVyIGFuZCBkZWxldGUgYWxsIGNvcGll
cy4K

