Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747668;
	b=sWLm9uVzr8h2eqhcgPuZMO/3Ga9vp9YoYyEIsm08EvzOGwNw2c+UfpHsxOmIvKZ1ftO9
	 DyZlDelN/pzWVsjmlUBMKmmlUQpodJt7rtnxT13Q/fyXH3IciegS/8q0/ZrBzVjKrOMZC
	 Fk+SfR5wp5JDfvq/Hm8DN/4muIT0/Uckj+ZxLtPAhwmmdfJxPWmhM1SL1LCtoAP40EEhD
	 eGL0Afw+LneRrasOmpWYJC5bKysAGxRnC8RQUap6YAlNklGIL++qfGuEQA1VNXNOBx/HK
	 aB5Rj2g1oEh7UBZXN2vVRpeATkIvmAk7xpm4G4902oCcCmqC4SbTTTJ1j0mwa0b+8nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
	b=QlXDJqjBgu6Xvz8x1YfHpbxaPUTpOIdo0QnPTav3NPcGnQ7+GliXuYuIdX9uMKwLMX02
	 nuzbE7la/olDXvGadmp+72ohqil7isrvJrVYqdy/CarkPkspJSNmQL4xy9teW1yi2hKLs
	 6pzdmx+IzYfsuEecPA9LCP+kKSwKvyEoAbZJhh/nGsEpgTCFWqbVeK0ZTMnYtUFc2mBnA
	 HRpgm+AzIXOftJjHBNRE46stoM1uR/l7x4T4YlN0bOHEB0VqconvlemnnKQEjm9ovDZi/
	 eFeDNw/21R5dxgKwJ69btjjA9QMFY1HAC3YYPntMbBSRVZb3RzJ61f4M43BKl47ddLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrFM+qUF;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE585606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE585606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrFM+qUF
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce150734d53so1109384a12.0
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 08:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747667; x=1797352467; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
        b=NrFM+qUF8jrDqsec/a+Ti5bMgtuI4Rer0XiVKPkW6bkjllbifMm97hBdf1E0qw3DGz
         C7IMzy424kTmm4MW7BsclGsU7syjD02YWprbqnnE4JjHJ2W1vnJndxN+CLUo6Tip2Zkc
         GEFbqM3fN3C8+Bq358skidlVd+Oq18+pUpVcX8g65IrbcRRLyLYx0DOQYMJsuwTUHTS1
         +vFKSNmLw9IJYN/mIEuF7Ald79w+jzpIZCmKGl0PHgIEpAGjRol19eFM3og8GPEnYOoU
         qGbpLSargMPk974ibpY7aJEclpxdyfzUJ7myUWB7n67Xvt0960X5oWXonLqOoaZssQyj
         9hWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747667; x=1797352467;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7+AHdhxmccpMk5uWp8bV2g3X7+29DuxXALkXMBypo0=;
        b=YWK1ancLWLtOu3qRYwuDuvSw4VXJUsIKFY3+giwTshKv0/wPjOL5BtkHJkTZBP/Mht
         x8uRzYzZFBA9yin+IahvXcC+c1k6OD2NqKH/RcbFkLtVBxspOBckz7ydf5CQf0uAPYzG
         1byjne4pE1CvYSBnd6nQCywYy2eGnLE1Sz0+xiSUZvaSeTcgZaxcLxl6CqNKNsNjAZHe
         hNGrMiggN+wyb9HenGdZASI1BtAbK9bTw4dcA34UzJkq5mC3Drc5yuJFUYmykfW9lP1E
         HMtjQn5qH4tqK0dPbC4CwRw/EOGVVFvB6FLhKNKbtyeargQx0i9dUv/qMxa7qP8zOSvZ
         M9CA==
X-Forwarded-Encrypted: i=1; AL+hErH0TtYTSscBXdQ17g3/4qPIqmm/vs0g/y0uI3Lo0AKSduA0lYTPjwzofIuMddjQTAzCGDFHEKJgVevyGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z99h+l72IDP0LEF3uHkY6r6l9vm6R+hPsbwxOQ/bsMv6Je/AMKn
	zQil+c+tFYJzo5/KLDQN7YuflG53bOABPk8J18PMwA7BKe3IqCSwsfTJ
X-Gm-Gg: AZFdTZdXPxUf2q8Y7oO05/CKRXUOaJq9w5yYMt5+oh+db0t51IOoPx4hG+uqb/gXDmt
	whbQU3ZQOPK1F/ddFc5rWqrSU1/rB/3Py9ts+TSFdS7VKP4igAOcF+9zNeByNBrCledMMvcEFN8
	SoNahX5pP3zpj73tTc9EODmzWGiCCDZJlIwEuQik1DzT6WTfUHCapjmwmg3rnnI52yeIuGckffj
	yP5G50r+Ry+PHBCpUw3Lqq3z5aCcSlKRI1SR1u/tZjW6WWPg+TP6tqi2aU/gjbVxOG55am0whhP
	k2KJSBMg76MpGlTe+P0ABvuu/6I6djCOMra/2KXgtOwrUyG3N5XbCP8icSVj9Q/yXvyT8PR8AY6
	frq0Yz794rcD3p/MQ++UyT+aysAtGkz+NoiIYNsNrhOLHBdeAwRpONAVXYilYNKUkkRidbpuHlw
	6IWZdNnTMfXVesrNmflpF9IaR1q0til+E8cnyAO56JSAuVoW1qSCKVmW5qBvnPbMQkLjj6UVl7n
	bUINw9HSHdvH54ZhI0IkGY3Zr1AToOrCRauP3sOxLyjOcH7Hk9OKCTqlvsZezTa7UParHXhv4vW
	tqv+eDBIXPVFAtqdV0u2v6wjn3K7pR7AmVVp8aIcN1NZpCDBjqT3cOlla9DPuI2tJLsqjEMN8LM
	SX5bbY14=
X-Received: by 2002:a05:6372:a748:b0:3e2:a849:64c0 with SMTP id adf61e73a8af0-41562726ea9mr13001852637.51.1796747667371;
        Tue, 08 Dec 2026 08:34:27 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce169618699sm1166674a12.1.2026.12.08.08.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:34:26 -0800 (PST)
Message-ID: <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
Date: Tue, 8 Dec 2026 22:04:20 +0530
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: Slex <alex22_7@hotmail.com>, Radhey Kalra <radheykalra901@gmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 9:45 PM, Slex wrote:
>
> On AC, reading EC offset 0x95 through ec_sys (read only) after each
> step:
>
> - stock module, platform_profile low-power, balanced and performance:
> 0x00, 0x00 and 0x01;
>
> - patched module (the three patches) loaded with the EC at 0x01, as
> the stock module had left it in "performance": platform_profile reads
> "low-power", and 0x95 is 0x03. Loaded again after "balanced"
> (0x00): the same, "low-power" and 0x03;
>
> - with the patched module, writing low-power, balanced and performance
> gives 0x03, 0x00 and 0x01. 
>
Hey Slex,

Thanks for testing, I have same board (8A3D) from your testing it seems
to be working correctly,
If there is any issue do report.

> So the patched module does not misread the profile: it sets low-power
> itself on every load. As far as I can see, hp_wmi_bios_setup() calls
> hp_wmi_hwmon_init() before thermal_profile_setup(), and with v4 2/2 the
> PWM_MODE_AUTO case of hp_wmi_apply_fan_settings(), which
> hp_wmi_hwmon_init() runs, calls
> platform_profile_victus_s_set_ec(active_platform_profile) while
> active_platform_profile is still 0, PLATFORM_PROFILE_LOW_POWER. That
> writes 0x03, and thermal_profile_setup() then reads 0x03 back as the
> current profile. I have not checked what happens on resume. 

Please do, i may revise it if required. Also judging from statement do
you mean it stays in user set platform profile even after reboot or gets
stuck after unplug then a replug of charger and reboot in low-power?
Do elaborate a bit, also do check if any other software like tlp are
being used.

Thanks, 
Sourav


