Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796317516;
	b=0ZFx0v8O2J/JsxNAeBbxcvZsnyukWDs5eS0+NGbs1DWokqCyJOWeyzDEv096oece9ZRp
	 5XvDHx4BDPwsHHgjEbrg+qYnXk+o/3SRjfUR/eh337Cp59K4rvb1dFjHHzMnOIamM7n7S
	 SWOEMU/9QHV2ipv4/8iUT215btiQr0Qr0YdJOLtwWPAFuiyUFCdFa0xHj3mjFcFcZ4doV
	 K0VZNoTHI8/sJ1OO0MrogSZZC9bnz/XSyXMxrbxbYdbGyR8CKuctp0DoXKlDeCZGK+0OQ
	 YSeU/J3PQqn4bw12NZMkNuQ0Yv/1S2woju0EgKh88LGP1f1U5/EIOnf1JGarVSFDGlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317516;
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
	bh=/jXpZDSWIk584VQ0EDrvwagEML7VBa0QrVFuTzBk3vg=;
	b=HvCsM+vbpksqkUDhk01QwKbVYS6d4Yob/VuunkjIQD/bU62qt8hE4HfdF825tVKmjViW
	 dPU4F7TrftGTWTJ62IjtjfUmJUBOkBz4zW5XqIyvSsT/r8waxvZf0iabyVg82ocr4MzNh
	 LkqI5R44fZIrmM4PbOlMTHtimQKGnhTpPXTyB/Q+C2NS3m445e8mc38k31Y55JyGvxpGd
	 zFKFZ3awOwrqAy15ZwAYjjnoIQ2dWkNGuWPlJGAuD6UXf/UopN8xoAYwoS35oJ+GkdldS
	 ObKw+PXZke6OHL/O8dFoIEqG4mpNnz0caTeXZgwoxd3c8kTOsOf7ga3XaAdKxA0auzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4C5jO0C;
	arc=fail smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA21606A322
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 17:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA21606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h4C5jO0C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317516; x=1827853516;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:mime-version:
   content-transfer-encoding;
  bh=/jXpZDSWIk584VQ0EDrvwagEML7VBa0QrVFuTzBk3vg=;
  b=h4C5jO0C2+2/BKLsF5k2FQz4WZ+ZlQQb0JO2u/2XSf6bah8HY2qA8RNg
   dEMjW1yHk3w6KVVZnWbhdglFCSc2mM3ieQyfgMPjVudxpl6hkXxg8r496
   efgMHKhpquEXECXaRIBSyAg291AugUuzGG7zcB0e4lez073NXA65bN7wn
   7D9PkPfs67eoBv2/k/XUPpXk8/IZ/OZv3ejCBzyBdA1PAtjo016bn2ibG
   FaOoQ7HL3C1qdMBr8aM+fE8H+Ir4ZfL5/DaRKs1oBi3b7eAa44wS/9fj5
   aeivVTCkgB8oYqS8ki7SxhTEuhQc5giAaLBGmU/VljwbvV4Z5DwQqfwT+
   A==;
X-CSE-ConnectionGUID: qf26fUmiRVGd0gCAWr3aiw==
X-CSE-MsgGUID: J5Gtm/d4SEWGvCt7FXps8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5147981"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5147981"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:05:03 -0800
X-CSE-ConnectionGUID: Zp4RmbutR6yiQHcyCuAAVA==
X-CSE-MsgGUID: PVZymwaQRqGIpPb37vBJTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13652233"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:05:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:05:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:05:02 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:05:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HI1oc+taiaZYx2zIRLT5SrNS7+jAkLg9IcLgBO6Ne7KJKN6xibgwrLJdV5m84UTkDUJwoOOj292bu0Cvtt8oAjqt8lSLzRpHOEAFmkLFiuGLqdQEXwOSoGYUW3YADZLETijmTZfvdnVoRjpPOCE20b8NEzzRlLpHOblHpRWuHAulz0VQ92ALpt5cwf7un+eneeAvNlUaaMahl3Wttr5LMAKznZYA3BRGjlYcN5rEo+SgvQQaWSXVF+2xyA6gXNHjlA71/lMRcB/tySleTJG4/sv4hMqvdf7MBZI+XNzO9y6hGY9WlOfC+IqvrePS3E2LaZFTaA0k1KQf14vAXYjkIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nX2rx5+HNh5vpgKEM9hpXr+d1UADgv9FlwGtNX1oD38=;
 b=WqtSpw28O7hNcL1X2d5X3PIBAJ3blEUwV8gJgHlXaaJ9y4WxzSr25tH8xTnnyaJsz9JaRRam0poy1qFx9PyN5kckxbrrlzUdlpWmKuNRxhAab09nFkhXTQGxhbfM81fDfEYF5HrhRbcdH5c3D0+YG734X09ZlQKpF9jVV8XLxF3cLnNuoVBZdY9o3Sjy1laVXtnzXB4SCQ5A6q/a99QxE6KUzwfkhbaBh5ZE0CwYQtoES65TIGDEAIAK3FwFi+qzeaNSYAG9jghMBvZ2PB8osdgsTZWRtzkWrn7CS9v6jbPDXO2C+bpv9gJSndjRsmdZNgsYHT4rDtT5s5TikesQPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6622.namprd11.prod.outlook.com (2603:10b6:a03:478::6)
 by DM4PR11MB6310.namprd11.prod.outlook.com (2603:10b6:8:a7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:04:58 +0000
Received: from SJ0PR11MB6622.namprd11.prod.outlook.com
 ([fe80::9217:d104:cdd2:ab18]) by SJ0PR11MB6622.namprd11.prod.outlook.com
 ([fe80::9217:d104:cdd2:ab18%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 17:04:58 +0000
From: "Berg, Benjamin" <benjamin.berg@intel.com>
To: "johannes@sipsolutions.net" <johannes@sipsolutions.net>,
	"iacobcatalin@gmail.com" <iacobcatalin@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"pkshih@realtek.com" <pkshih@realtek.com>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames reported
 on channel center frequency
Thread-Topic: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Thread-Index: AQHdg0Yo52UF0zbvNkW7kQIQyszP87dLiksA
Date: Thu, 3 Dec 2026 17:04:58 +0000
Message-ID: <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
In-Reply-To: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6622:EE_|DM4PR11MB6310:EE_
x-ms-office365-filtering-correlation-id: 2d7271b0-f67f-416e-96b2-08df515f8faf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: jmqElKwnK3XiAAOPdkjMvzhTdXdp2czXXX0zJ3EYTQK9zVz3777GUhj6w8FDQ9dV9R2lzdhsQnU5K4Mda6jVIlFsyx7/bGd+LPg434yeteFw15xIb2kAn7NO25dQcmplkQ21WPOghpkLNscw6ro42zjpBn2jOwahgsBDz7KuBqa4rZ9kQAacz++0UkhQ9zqct7Mkq6z3l8mkDn9PkKYJaWtViIh6qyYAZveXmj0WSwfASn2GqNeHnRc3wOHsZAhmHb/qZb+IOAGuybUrh7Dz2f38UyHQVgvhuB+tg9098f+r8yi9uXG0hnA8+XVof2c9bBjmL78CgkfZpm7x9WGjsygEcf5jpbBch9cqTrRH/P32BsGTzptylsMFwFTCIWBybxxhMPaS5kd/HqzoAEuGsKpgJiPNiCpYXNqbqF2Uh4pwlU3u0ZiY5fCjmzBs6PVfx+0R6hSIsS8zEw0v4NH6ZrKaQKxpUqTme4dHMv5O4VBAUGwWLp+4Z8HhyzF7LpxNqzevlbivLsmVpUdYGCXSov8BfEOBkE5yY5BoYt8MM3FiFB/C8n/IeCvC5pwOR8RWHDZX26XmNUiiksbMwrX5imCTYemeAizJzp+xGqoL0rjHrO2+PSSIExI7D0Nnx5vY8vV0yAB2eairokfx+c8W2bNb7axxCUn/PmCpr7hX5MQVA+cez6Mc2/BmPx4A0EPmyL/I6B0zTpAIyDwXN3EoRfvk5VaAbGxAZd15FgIWT8Q=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB6622.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TGM3RnlGdFcrbUFDa3JxTlR3NXVtYzJnbDFKR0U3c2Jrd0xHN0ZvZTN5emZ3?=
 =?utf-8?B?TTFQckxVeW1laU9ONnAvNE5lNnU5RC9aRGh2TE14OUh0ZzNJN3E1TGdsa3Qz?=
 =?utf-8?B?VE5NalJySWdpeUd2dllXRHBoekNzZnhpbDdJRVd5UENTaWtQL0Q1UWU2MFNn?=
 =?utf-8?B?Nll4QmZQMGNMTnFpcFNHSTZrMVBxb1BGT25MbmF4cnVUbVFDMWVmWWtNeXhQ?=
 =?utf-8?B?MEVDS0xVUElwTU5EaWFvV1g4TnNTaDhDZ1lVcDFMN2dmUHNYL2ZPRjRYTVNG?=
 =?utf-8?B?UkFGalA4bnM2dG1FUjJ4UmNST2Z0V1pQWERMZVJaNFpzMFZuZDVjajFZN09D?=
 =?utf-8?B?ZG1jd3lyeUlDeTlvR3dnOCtwbTJTenRYSW5VbkNZNGdPbnhRQTNGcFFvUjRO?=
 =?utf-8?B?WWFnclY3SDZ3WXdFdHZMU3lRSzNWSE82Q1RPTzRJcTlXZk1uWUxGcStUQ01H?=
 =?utf-8?B?QTluWW1zUFRMT1pweHdJYk1HVUgxYnVnb2ZlYzExQ2NqUTd5ZFl2dC9Wblh2?=
 =?utf-8?B?aDI4a0FSMFFkenBYMHpYLys3SEptYWFEejR5S3Q3Uy82L3NrMHdIOFFhbzd3?=
 =?utf-8?B?MlBjVEMyRDkwSlA2eWNEekw4QmtlRERUZDJFeTBIZ0JicTljVmhLNlQyQWJa?=
 =?utf-8?B?ZTFpQjdrWkxQYzJMNDNsT21LTGhqWllHeDY1cVlMZDFvQlhlMnkyQWhMTm1P?=
 =?utf-8?B?UUpkNFNjU3VmNXo2bTF6ZTdjVjdkTzN1UC9wNXNEY1cvcVdJbmlYQWpOblNM?=
 =?utf-8?B?cm5MeTk5b2xNSmE1d1Z3b1k1c0p2TkJLL2RKZ3lQbkVDYllWY3ZHOExGY3Ez?=
 =?utf-8?B?Qy93b0JYMkhsSjYwS1pzbW1PNDIySlM3M2lEU2pVWG92RW10L0gya0dkTGh3?=
 =?utf-8?B?Yk5FSWFWY3hLMnVtc2p3L0Z6UjZHM3VyTEwrSVRCL2owQUNxbDdIOUpBbjF1?=
 =?utf-8?B?UFNTTVFCMVd0ejRHSnNuYmZ1RU9TYkVXY1czdTFHaVN2d0lmQ1hXN1FCbTFy?=
 =?utf-8?B?NDJzVnlMbkg2ZGpnSlhOaEJZZEZvTGtpUlJ1azd2MnJLNVdKSTBVNm9mcUlI?=
 =?utf-8?B?MkZWK1hJTmplZEpRMmljdG5OanhDYVBzYVBKOGFoVVAySzN2WkJXcUJCdE1w?=
 =?utf-8?B?cUFwajZkK2EvQ2NURElZc205OEd5bmRoQTRLUjI3STNoWUhWWXZtb1psckc3?=
 =?utf-8?B?Tm1wNEF3WUloM2RmS0FzUExOZWczUFBSVU9FVW9FblBmL2RpQ2gxMDMvRFFU?=
 =?utf-8?B?Wm5yL3p4aDFDODR5QVJaYmZJWXNvcHcvZTBzcjBUdzNSOVpWOVNwdS9ZRmZn?=
 =?utf-8?B?eEFEVVc2NHpham5EdE1JTm8vZGpCSGF6ZHJtS210Qzd4VWJ5NlYwbWNDUXVa?=
 =?utf-8?B?M2hHa2tTR2dPcDFxU0krSVQzSGZhbCtJRjB5Z25mb2xpeCtvcVIrMGpVRys4?=
 =?utf-8?B?U2puUE1xbzZ0Uk9TOHhOcFcvQTBJS0JvSG5DRjdJRUdCMW9UTit1bXJEYml5?=
 =?utf-8?B?RXFLRWxBaFF4SjBpUm51Qmo4ek4wZ1JScDVSb2VNeUpWUUE0eWtFT3VxN1NU?=
 =?utf-8?B?cmd1d1Bka0p4S0lPMDM3dkFYZzlSZFR6UW41RU5PZkc0bnpZTGZ2dFhqQUNx?=
 =?utf-8?B?RW93UDc3OFZZYkV6WmxCTytsSDREM2tydUZvR2w5WmJ0RGhzcTgrODlzelFI?=
 =?utf-8?B?TlRNKzZmeFZBdHU1UnpLRzg2U29Vb2tIVmNrNFlLSUlRcTQyclVVZXRSK0dK?=
 =?utf-8?B?eW03ckk2OGxtWGpXSUM4bkVZSjh0UnpQQm05Q1VJQm1KSGxnYlNxdyt1MmFI?=
 =?utf-8?B?bmE5ZG9IVGIwVCtjMTZ5Vnc2OGMvcU16Z2JQVDJvRVBaODhxK3V5NHpETnZV?=
 =?utf-8?B?WWZMejFHbHRMaEtzV1dhNkJLQ2c3ZUlTZGRpMjAvUTVDS2lESDlZOXd4Mnpz?=
 =?utf-8?B?NzZnbHN2elA3SlVwelZYUllXQy9BL09MaGhsY0FuOG9kNFRoOUlRckpGc1hE?=
 =?utf-8?B?QXNNVnpLcTdLQUg2SkZZUEtBU1UzVzN6Nk9FZmRxTVZiUTZNclZoV2VmRVJp?=
 =?utf-8?B?cVlrL0lrV0pkSWl2dDdrOFNsQ2U5Z0Z5NnZwa0xwcEd1d2Z0TVMrOUU4d2hK?=
 =?utf-8?B?T2ZsZDRWQ3dPVDlMd3lDUm1scW1ib3UwV1hQTXlzOEJUdnhxTG1ZclR2MGxM?=
 =?utf-8?B?RkM2elltWld5YmcwZlhUalBRVG4xS2NNN2J3R0lhdWJzOGNoczIvM2JvY0pz?=
 =?utf-8?B?MkFOMUFWQ1NyQ3lTL1I4TUJOczRUbS8wckxSTlVSeVdrR2pWS2Vta1ErQzlM?=
 =?utf-8?B?RkRiVTh1WVoxc0FtZWNMTjVqcVpyZTh1R0x3VW42RmVURWppbjBpQXJXSGNl?=
 =?utf-8?Q?C/Qxrjm/lBAz32IDKa6Kr3nQHM+7dlN5MdHWZq58cuas0?=
x-ms-exchange-antispam-messagedata-1: 9KVbbxWCa73kfeoVftOGQx1o/ClnOAO3hGA=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4A2161FD673CFC449DC732F79C054C02@namprd11.prod.outlook.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Xp4R+7uWp5BQvU3Os8piPw5+nsP52y7DdsHKNklnhvVvElgw7zT551sTU4aOHSYi/nZmnuOSGIudRPyzxaSetWljpys46fEcGUU1bsWxLJzH+6VRm4mieAYHfzbpUbPWaGy6qo155zfsosjPYuDKhncp0rTb5LV3SygjNYdrPphm08mVv4r1XTUQJ1nNCnVfFGZs362dJP4BnwExvivcsbPLX4mlk0sQ9Yiq0jW+13WRlODI6WGdpPE6P2dFEiuzhn+P9Egyg6hmpmh6BushyEvDn+/Uw1AxZh0RUdhCgmTwR7yuRZvL4HVH3dm1N0g8Qiqq2eFL2aHL2j1ZQFwLIQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6622.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d7271b0-f67f-416e-96b2-08df515f8faf
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 17:04:58.3264
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zJ2RUl20KOee4OCfLNM68MP6AtZ+TVCsKVK4vtHlxXeNh4KVhQq757hAvmHGtwxUuW62QafP/xOkTnmSpPVZ0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6310
X-OriginatorOrg: intel.com
Content-Transfer-Encoding: base64

SGksDQoNCk9uIFRodSwgMjAyNi0xMi0wMyBhdCAxODo1MyArMDIwMCwgQ2F0YWxpbiBJYWNvYiB3
cm90ZToNCj4gQ29tbWl0IDZkNTMxYjlhZjE2ZSAoIndpZmk6IG1hYzgwMjExOiByZXdvcmsgUlgg
cGFja2V0IGhhbmRsaW5nIikNCj4gaW50ZW50aW9uYWxseSBtYWRlIG1hYzgwMjExIG1vcmUgc3Ry
aWN0IGJ5IGNoZWNraW5nIHRoZSBSWCBmcmFtZSdzDQo+IGZyZXF1ZW5jeSB3aGVuIGRldGVybWlu
aW5nIHRoZSBsaW5rLiBIb3dldmVyLCBpdCBkaWQgbm90IGFjY291bnQgZm9yDQo+IGRyaXZlcnMg
cmVwb3J0aW5nIHRoZSBjZW50ZXIgZnJlcXVlbmN5IG9mIHRoZSBjb25maWd1cmVkIGNoYW5uZWwN
Cj4gcmF0aGVyDQo+IHRoYW4gdGhlIHByaW1hcnkgY2hhbm5lbCBmcmVxdWVuY3kuIFJlbGF4IHRo
ZSBjaGVjayB0byBhbHNvIGFjY2VwdA0KPiBjb25maWd1cmVkIGNoYW5uZWwgY2VudGVyIGZyZXF1
ZW5jaWVzLCBpbmNsdWRpbmcgYm90aCBjZW50ZXJzIGZvcg0KPiA4MCs4ME1IeiBjaGFubmVscy4N
Cg0KU28sIHRoZSBmaWVsZCBpcyBkb2N1bWVudGVkIGFzDQoNCiAqIEBmcmVxOiBmcmVxdWVuY3kg
dGhlIHJhZGlvIHdhcyB0dW5lZCB0byB3aGVuIHJlY2VpdmluZyB0aGlzIGZyYW1lLCBpbiBNSHoN
CiAqCVRoaXMgZmllbGQgbXVzdCBiZSBzZXQgZm9yIG1hbmFnZW1lbnQgZnJhbWVzLCBidXQgaXNu
J3Qgc3RyaWN0bHkgbmVlZGVkDQogKglmb3IgZGF0YSAob3RoZXIpIGZyYW1lcyAtIGZvciB0aG9z
ZSBpdCBvbmx5IGFmZmVjdHMgcmFkaW90YXAgcmVwb3J0aW5nLg0KDQphbmQgSSBhbHdheXMgdGhv
dWdodCB0aGF0IHRoaXMgd2FzIHN1cHBvc2VkIHRvIGJlIHRoZSBjb250cm9sIGZyZXF1ZW5jeQ0K
cmF0aGVyIHRoYW4gdGhlIGNoYW5uZWwgY2VudGVyIGZyZXF1ZW5jeS4NCg0KV291bGQgaXQgYmUg
cG9zc2libGUgdG8gY2hhbmdlIHRoZSByZXBvcnRpbmcgb24gdGhlIGRyaXZlciBzaWRlIHRvIHNv
DQp0aGF0IGV2ZXJ5b25lIGFncmVlcyBvbiB0aGUgc2FtZSBkZWZpbml0aW9uPw0KDQpCZW5qYW1p
bg0KDQo+IA0KPiBGaXhlczogNmQ1MzFiOWFmMTZlICgid2lmaTogbWFjODAyMTE6IHJld29yayBS
WCBwYWNrZXQgaGFuZGxpbmciKQ0KPiBTaWduZWQtb2ZmLWJ5OiBDYXRhbGluIElhY29iIDxpYWNv
YmNhdGFsaW5AZ21haWwuY29tPg0KPiAtLS0NCj4gU2luY2UgNy40LXJjMSBteSB3aXJlbGVzcyBj
YXJkIGRvZXNuJ3Qgd29yayBhdCBhbGwgb24gYSA1R0h6IGFjY2Vzcw0KPiBwb2ludCwgbm90IGV2
ZW4gcGluZyB0byB0aGUgZGVmYXVsdCBnYXRld2F5LiBUaGlzIGlzIHBlcmZlY3RseQ0KPiByZXBy
b2R1Y2libGUgYXQgZXZlcnkgYm9vdCBzaW5jZSByYzEsIEkganVzdCBkaWQgbm90IGdldCB0aGUg
Y2hhbmNlDQo+IHRvDQo+IGRlYnVnIGFuZCByZXBvcnQgaXQgc28gZmFyLiBsc3BjaSBpZGVudGlm
aWVzIHRoZSBjYXJkIGFzOg0KPiANCj4gwqBjMDowMC4wIE5ldHdvcmsgY29udHJvbGxlcjogUmVh
bHRlayBTZW1pY29uZHVjdG9yIENvLiwgTHRkLg0KPiBSVEw4OTIyQUUgODAyLjExYmUgUENJZSBX
aXJlbGVzcyBOZXR3b3JrIEFkDQo+IA0KPiBGcm9tIGNvZGUgYW5hbHlzaXMgSSBleHBlY3QgbW9y
ZSBkcml2ZXJzIGNvdWxkIGJlIGJyb2tlbiB0aGUgc2FtZSB3YXkNCj4gdGhvdWdoIGl0J3MgZGVw
ZW5kZW50IG9uIGNoYW5uZWwgZnJlcXVlbmNpZXMgd2hpY2ggSSBndWVzcyBleHBsYWlucw0KPiB3
aHkNCj4gdGhpcyBvbmUgaXMgcmFyZSBlbm91Z2ggdGhhdCBpdCB3YXNuJ3QgcmVwb3J0ZWQgeWV0
IGJhc2VkIG9uIHdoYXQgSQ0KPiBzZWUNCj4gaW4gdGhlIHdpcmVsZXNzIHRyZWUgYW5kIG9uIGxv
cmUuDQo+IA0KPiBJIGJpc2VjdGVkIHRoZSBpc3N1ZSB0byA2ZDUzMWI5YWYxNmUgKCJ3aWZpOiBt
YWM4MDIxMTogcmV3b3JrIFJYDQo+IHBhY2tldA0KPiBoYW5kbGluZyIpDQo+IA0KPiBJIGRvbid0
IGtub3cgdGhlIGNvZGUgYXQgYWxsIGJ1dCwgd2l0aCBzb21lIExMTSBoZWxwLCBJIHBva2VkIGFy
b3VuZCwNCj4gYWRkZWQgc29tZSBkZWJ1ZyBwcmludHMgYW5kIHRoaXMgb25lIGFkZGVkIHRvIGll
ZWU4MDIxMV9yeF92YWxpZF9mcmVxDQo+IHdoZW4gaXQgd291bGQgcmV0dXJuIGZhbHNvIGJlc3Qg
c2hvd3Mgd2hhdCdzIGhhcHBlbmluZzoNCj4gDQo+IMKgcHJfd2Fybl9yYXRlbGltaXRlZCgid2lm
aWhhbmdkZWJ1ZzogbWFjODAyMTE6IHJlamVjdGluZyBSWCBmcmFtZSBvbg0KPiAlczogZmM9JTA0
eCByZXBvcnRlZCBmcmVxdWVuY3kgJWQgTUh6LCBleHBlY3RlZCBwcmltYXJ5ICVkIE1Ieg0KPiAo
Y2hhbm5lbCAlZCksIHdpZHRoICVkIE1IeiwgY2VudGVyX2ZyZXExICVkIE1IeiwgY2VudGVyX2Zy
ZXEyICVkDQo+IE1IelxuIiwNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCBsaW5rLT5zZGF0YS0+bmFtZSwgbGUxNl90b19jcHUoaGRyLQ0KPiA+ZnJhbWVfY29udHJv
bCksDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZnJlcSwgY29u
Zi0+ZGVmLmNoYW4tPmNlbnRlcl9mcmVxLA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIGNvbmYtPmRlZi5jaGFuLT5od192YWx1ZSwNCj4gwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBubDgwMjExX2NoYW5fd2lkdGhfdG9fbWh6KGNvbmYt
PmRlZi53aWR0aCksDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
Y29uZi0+ZGVmLmNlbnRlcl9mcmVxMSwgY29uZi0+ZGVmLmNlbnRlcl9mcmVxMik7DQo+IHByaW50
czoNCj4gDQo+IMKgd2lmaWhhbmdkZWJ1ZzogbWFjODAyMTE6IHJlamVjdGluZyBSWCBmcmFtZSBv
biB3bHAxOTJzMDogZmM9NDIwOA0KPiByZXBvcnRlZCBmcmVxdWVuY3kgNTIxMCBNSHosIGV4cGVj
dGVkIHByaW1hcnkgNTE4MCBNSHogKGNoYW5uZWwgMzYpLA0KPiB3aWR0aCA4MCBNSHosIGNlbnRl
cl9mcmVxMSA1MjEwIE1IeiwgY2VudGVyX2ZyZXEyIDAgTUh6DQo+IA0KPiBTZWUgdGhlIHBhdGNo
IGZvciB3aGF0IGFwcGVhcnMgdG8gbWUgYXMgYSBjb3JyZWN0IGZpeDogZHJpdmVycyBjYW4NCj4g
cmVwb3J0IGJvdGggZnJlcXVlbmNpZXMgc28gYm90aCBuZWVkIHRvIGJlIGFjY2VwdGVkLiBJbiBt
eSB0ZXN0cyB0aGlzDQo+IHdvcmtzIGFuZCBmaXhlcyB3aWZpIGZvciBteSBjYXJkLiBCdXQgdGFr
ZSB0aGUgY29kZSBhbmQgZXhwZWNpYWxseQ0KPiB0aGUNCj4gY29tbWl0IG1lc3NhZ2Ugd2l0aCBn
cmFpbnMgb2Ygc2FsdCwgSSBkb24ndCBrbm93IHRoZSBhcmVhIHRvIHRydXN0DQo+IHRoYXQNCj4g
aXQncyBhIHByb3BlciBmaXggZXhwbGFpbmVkIHdpdGggY29ycmVjdCB0ZXJtaW5vbG9neS4NCj4g
DQo+ICNyZWd6Ym90IGludHJvZHVjZWQ6IDZkNTMxYjlhZjE2ZQ0KPiAtLS0NCj4gwqBuZXQvbWFj
ODAyMTEvcnguYyB8IDEyICsrKysrKysrKystLQ0KPiDCoDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNl
cnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL25ldC9tYWM4MDIx
MS9yeC5jIGIvbmV0L21hYzgwMjExL3J4LmMNCj4gaW5kZXggZjhjZmQwNGMwYzZjLi4yZDhjMTYw
ZDg0YjAgMTAwNjQ0DQo+IC0tLSBhL25ldC9tYWM4MDIxMS9yeC5jDQo+ICsrKyBiL25ldC9tYWM4
MDIxMS9yeC5jDQo+IEBAIC01MzQ2LDYgKzUzNDYsMTQgQEAgc3RhdGljIHZvaWQgX19pZWVlODAy
MTFfcnhfaGFuZGxlXzgwMjMoc3RydWN0DQo+IGllZWU4MDIxMV9odyAqaHcsDQo+IMKgCWRldl9r
ZnJlZV9za2Ioc2tiKTsNCj4gwqB9DQo+IMKgDQo+ICtzdGF0aWMgYm9vbCBpZWVlODAyMTFfcnhf
ZnJlcV9tYXRjaGVzX2NoYW4oaW50IGZyZXEsDQo+ICsJCQkJCcKgwqAgc3RydWN0DQo+IGllZWU4
MDIxMV9jaGFuY3R4X2NvbmYgKmNvbmYpDQo+ICt7DQo+ICsJcmV0dXJuIGZyZXEgPT0gY29uZi0+
ZGVmLmNoYW4tPmNlbnRlcl9mcmVxIHx8DQo+ICsJwqDCoMKgwqDCoMKgIGZyZXEgPT0gY29uZi0+
ZGVmLmNlbnRlcl9mcmVxMSB8fA0KPiArCcKgwqDCoMKgwqDCoCAoY29uZi0+ZGVmLmNlbnRlcl9m
cmVxMiAmJiBmcmVxID09IGNvbmYtDQo+ID5kZWYuY2VudGVyX2ZyZXEyKTsNCj4gK30NCj4gKw0K
PiDCoHN0YXRpYyBib29sIGllZWU4MDIxMV9yeF92YWxpZF9mcmVxKGludCBmcmVxLCBzdHJ1Y3QN
Cj4gaWVlZTgwMjExX2xpbmtfZGF0YSAqbGluaykNCj4gwqB7DQo+IMKgCXN0cnVjdCBpZWVlODAy
MTFfY2hhbmN0eF9jb25mICpjb25mOw0KPiBAQCAtNTM1OCw3ICs1MzY2LDcgQEAgc3RhdGljIGJv
b2wgaWVlZTgwMjExX3J4X3ZhbGlkX2ZyZXEoaW50IGZyZXEsDQo+IHN0cnVjdCBpZWVlODAyMTFf
bGlua19kYXRhICpsaW5rKQ0KPiDCoAlpZiAoIWNvbmYgfHwgIWNvbmYtPmRlZi5jaGFuKQ0KPiDC
oAkJcmV0dXJuIGZhbHNlOw0KPiDCoA0KPiAtCXJldHVybiBmcmVxID09IGNvbmYtPmRlZi5jaGFu
LT5jZW50ZXJfZnJlcTsNCj4gKwlyZXR1cm4gaWVlZTgwMjExX3J4X2ZyZXFfbWF0Y2hlc19jaGFu
KGZyZXEsIGNvbmYpOw0KPiDCoH0NCj4gwqANCj4gwqBzdGF0aWMgc3RydWN0IGllZWU4MDIxMV9s
aW5rX2RhdGEgKg0KPiBAQCAtNTM3NCw3ICs1MzgyLDcgQEAgaWVlZTgwMjExX2xpbmtfZnJvbV9m
cmVxKHN0cnVjdA0KPiBpZWVlODAyMTFfc3ViX2lmX2RhdGEgKnNkYXRhLCBpbnQgZnJlcSkNCj4g
wqAJCQlpZiAoIWNvbmYgfHwgIWNvbmYtPmRlZi5jaGFuKQ0KPiDCoAkJCQljb250aW51ZTsNCj4g
wqANCj4gLQkJCWlmIChmcmVxID09IGNvbmYtPmRlZi5jaGFuLT5jZW50ZXJfZnJlcSkNCj4gKwkJ
CWlmIChpZWVlODAyMTFfcnhfZnJlcV9tYXRjaGVzX2NoYW4oZnJlcSwNCj4gY29uZikpDQo+IMKg
CQkJCXJldHVybiBsaW5rOw0KPiDCoAkJfQ0KPiDCoA0KPiANCj4gLS0tDQo+IGJhc2UtY29tbWl0
OiAyZGNkNDY4YWZmNDAwZjg1OWQ4ZTUyMGU0MTgxNGU3ZmQzNWUzNWFhDQo+IGJhc2UtdHJlZToN
Cj4gZ2l0Oi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3dpcmVsZXNz
L3dpcmVsZXNzLmdpdA0KPiBtYWluDQo+IGNoYW5nZS1pZDogMjAyNjEyMDMtd2lmaS1icmVha2Fn
ZS03LTQtcmMxLWQ0NmYzOGY5ZWQ3Zg0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiAtLcKgIA0KPiBD
YXRhbGluIElhY29iIDxpYWNvYmNhdGFsaW5AZ21haWwuY29tPg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXw0KSW50ZWwgRGV1dHNjaGxhbmQgR21iSCANCg0KUmVnaXN0
ZXJlZCBBZGRyZXNzOiBEb3JuYWNoZXIgU3RyYXNzZSAxLCA4NTYyMiBGZWxka2lyY2hlbiwgR2Vy
bWFueSANCg0KVGVsOiArNDkgKDg5KSA5OTE0My0wIA0KDQp3d3cuaW50ZWwuZGUgDQoNCk1hbmFn
aW5nIERpcmVjdG9yczogQ2FuZGljZSBNb29yZSwgSmVmZnJleSBTY2huZWlkZXJtYW4sIFJhbWFj
aGFuZHJhbiBTaXRhcmFtYW4NCg0KQ2hhaXJwZXJzb24gb2YgdGhlIFN1cGVydmlzb3J5IEJvYXJk
OiBTb25qYSBQaWVyZXINCg0KUmVnaXN0ZXJlZCBTZWF0OiBNdW5pY2ggQ29tbWVyY2lhbCBSZWdp
c3RlciBCOiBBbXRzZ2VyaWNodCBNdW5pY2ggSFJCIDE4NjkyOA0KDQpUaGlzIGUtbWFpbCBhbmQg
YW55IGF0dGFjaG1lbnRzIG1heSBjb250YWluIGNvbmZpZGVudGlhbCBtYXRlcmlhbCBmb3INCnRo
ZSBzb2xlIHVzZSBvZiB0aGUgaW50ZW5kZWQgcmVjaXBpZW50KHMpLiBBbnkgcmV2aWV3IG9yIGRp
c3RyaWJ1dGlvbg0KYnkgb3RoZXJzIGlzIHN0cmljdGx5IHByb2hpYml0ZWQuIElmIHlvdSBhcmUg
bm90IHRoZSBpbnRlbmRlZA0KcmVjaXBpZW50LCBwbGVhc2UgY29udGFjdCB0aGUgc2VuZGVyIGFu
ZCBkZWxldGUgYWxsIGNvcGllcy4K

