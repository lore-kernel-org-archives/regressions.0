Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759613;
	b=gv/a8B0YZ7hHZVWBBv9rOvZGAC1N9fbSO9CJhdY/zR+Yxtmus3qA762EXklFOfdXEsIH
	 S2zpITFiSk1NeUzP1Yf1DU2bpCmOA4N2CQgWZY5wFMpPGu/ysmEfM1RYe0K6dMMz2XB0G
	 urukTLMcScVJa+HupJRWIgDHskMqlRWvq7ocG4dgZkBH6RERQHg14n9+EKX/E5NF+2GY3
	 x78gKuN/2Q6d6xdr86/OnK79q3W3R4CfF/Qm8PdieZouPTerS3hjPpsd9MLylCmWIsWaw
	 oM1pPvXSCJkpNc+Wz9iF5QrQ67uazFfYF7/eTol7F5cdnbcp+TdzKNu6Jfc1J0eXe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
	b=vdc5whsC9HHWU7pJMQe469euzlkgGf1l0daNiDhOQFzijczIY1/HHZJh+RoxeVTm5orD
	 z/5/7IMFA/GDwAUlDPWITjoJ8enyuhtfXnaQUgGdFB7SG2ZroUwoRx6kto4hESibdwpTS
	 hsATTQgJMafuI2m/pk7immiNZYBVkDTjvzt5UeJ+AC/PCe0qHJWrVKu1VbuVpnrTOCKN0
	 pcHfVpvuV6Ay7YEBPl7TIhEodEDghA0ZAvMak/4Shypit2FuiTc6DanUolnPhOTAg8Nes
	 +5qFNG65nCdYq53BiZs4s8bmomxq82R06uosRSrjuIu5dAaFrjkrXLFTcC11J1/PwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyMshVFN;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B77606A68A
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 19:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B77606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyMshVFN
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so104980b3a.2
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 11:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759610; x=1797364410; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
        b=DyMshVFNFh646T/+wqfe8YoLEtk7FPZWojPzpaJEbQ7TpH75zq/JtrOlk8zSobdcSI
         k6zlwitfDdFrzz0F6u419neAiuTQFopXZwNBAz3pqc/gcO+bixa4x/ERzz7F5Jax3cvG
         nme54avSaoT3kPxYDzjv7wzbaySMKaNOe/n2nT4X66WXILfmohCxJJtOtFPItN2asfRv
         EOFmnbUV3B6Zrmhz9SEg4WJUNpvE/xjyEn0l60gA7UCJpdun9ezjBoeOQFe+qilbKBjm
         fVVaOzfFNukpbFtbsbDTmMVu3BhBOMcNejMs05YAFMG7/UVwIpMuV8E/tHCcgn71P8Ty
         5Y7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759610; x=1797364410;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BdcMF88/wHbc+runpFhpWKBAE//K/XkHxh+CYXvBawM=;
        b=WiJH/A6aHYRxNK91JAxxlvylyAOV1mekZdjh8S5ywqwvMF6/TrVbEZnR2kbe9ib8Eu
         lkG+1mabCQDhBpGZW3QPA83z0P/l/cemoH41mVbmrnfjeEC5O3fekmnqs4M38l7cep/9
         V+9xhK+EzWEloiY2rcoMqQhHNVJ1g0mLopFL1pWx3aCf9FObnRIkpiAtmpiwZI2aKWE4
         gDKSnNdYZKorrrA9eZdfnmr7jz5a1MwWUmVqwQghtLEqODoDtOZZ41UfP/Th+HIJ7ZWw
         gm/0RXi6u9xrtoQWa3GIdwQCjGOHW9dQ4MIhq3+V8PT5NYnRtHohOtcW9j047Kl8FKzG
         d5Qg==
X-Forwarded-Encrypted: i=1; AL+hErHM4hrJ9V1eQmeA1qYlQ1ZmaxAyhCVkCC8lXH6Y2GRg4Xfwv0Q0A4FNuy9IJ+Ck2HFjkpqJ0ezVqSeZBg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVsKd2ipwdl5TjHKhuw11UzCGZmSw/fJ4TTiyDV8k/GNAk18+k
	FyZcazWEyg/+swz9hndy+dgrzZYrcErdGewVS4lbpsIjlzfEFwyxma7K
X-Gm-Gg: AZFdTZf1pT8CNN7Usn10Qu8l2ToxvSAr6iDWSbHLbpf0qEPSPJetfwYDP8WljYUdCxm
	odfcZvxXmzBtsuVsuyOT4Xrz6id7qBNhVZFCYDY6ZpkF3MtDJVjBDOp+QVA3tR4pAjaqM+Rk1/v
	D9MfCLVZ9tCaK1wNFyXA4ugBKfvNPNvx5hcYxDYcLRaRK7gT4YR59V7q2bjlqmyXELFozajpFKp
	tUsq799Y+estD3XtCGpwdZBW45taUmM69BZ1XiftjdLLLSMtGsXFlfYvsDiQxn5pMWDST7kkL3n
	wNbjCxVVNRoctTa2LU+0TCY6ZefNWxbstd1kfeve0Z8HNcH92WMHSXPS1+tnou2oGNIV//VOSzg
	2UhJBMNcsU7bzHN4wA89TJBMQYATDmtFq6iP/oaCOZVsLZpWc3DVum5cdksaUw0Ch1zrvXEbOlt
	Zh5q3GVXGFKHS68+3v8bltUXnjDZSbxFmgtVLBoWhAFRdI3eJdsjf3Jpv43ilkrs2CGxBCg5lXM
	gAtGVImMasKwu/DWZooykqPmdOFo0lCu6N8vhi/TgvaNo9VVNG/d6NYBJ6SqGKUtyYNuwf+WkwZ
	u2CKslA+UjZnZtxxTcgryuyp7EypJM6+9MRGO2h4ORcu1h3xR/3VR+9NTUtUhdwh1JSiiMgEW8a
	uxEOX98Y=
X-Received: by 2002:a17:90b:4a11:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b86f393c20mr669578a91.64.1796759609953;
        Tue, 08 Dec 2026 11:53:29 -0800 (PST)
Received: from ?IPV6:2409:40e2:16a:5f25:7670:e158:8f0e:4a44? ([2409:40e2:16a:5f25:7670:e158:8f0e:4a44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm100651a12.29.2026.12.08.11.53.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:53:29 -0800 (PST)
Message-ID: <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
Date: Wed, 9 Dec 2026 01:23:24 +0530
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
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/8/26 10:54 PM, Slex wrote:
> I mean the module's load alone, with no charger event and no reboot:
> with the stock module in "performance" (0x95 = 0x01), rmmod hp_wmi,
> insmod the patched one, and two seconds later platform_profile reads
> "low-power" and 0x95 is 0x03. The same from "balanced" (0x00). It
> happens on every load of the patched module, so at boot too. 

Hey Slex,

Thanks for elaborating and tracking it down. I have confirmed this
behavior on my end.

It makes complete sense, because hp_wmi_hwmon_init() runs before
thermal_profile_setup(), active_platform_profile is still 0 when
PWM__MODE_AUTO runs on load, It writes 0x3 (PLATFORM_PROFILE_LOW_POWER)
to 0x95 EC offset before thermal_profile_setup() reads back.

Could you and Radhey test this change on your setups and confirm if it
preserves the existing profile across module load? Once confirmed, I
will send out v5 with this fix.

Try this modification on 7.3 kernel with before 3 patches:

---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c
b/drivers/platform/x86/hp/hp-wmi.c
index d9a51406aea8..7d2dddeedb41 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2838,6 +2838,8 @@ static int __init hp_wmi_bios_setup(struct
platform_device *device)
             hp_wmi_rfkill2_setup(device);
     }
 
+    thermal_profile_setup(device);
+    
     err = hp_wmi_hwmon_init();
 
     if (err < 0)
@@ -2847,8 +2849,6 @@ static int __init hp_wmi_bios_setup(struct
platform_device *device)
     if (err)
         return err;
 
-    thermal_profile_setup(device);
-
     return 0;
 }

I have also confirmed this fix doesn't interfere with 7.3-rc-6, That
added hp_wmi_charge_control_setup() in hp_wmi_bios_setup().

>
> TLP 1.11 is installed, and nothing else of the kind (no
> power-profiles-daemon). It runs at boot and on a power source change,
> and keeps "balanced" on AC here; nothing ran between the insmod and the
> read. At boot, though, TLP sets its profile after hp_wmi has loaded,
> so after a reboot one sees TLP's choice and not the module's write.
> That may be why it looks right on your 8A3D, if something sets the
> profile there too.
>
> Resume, with the patched module and TLP disabled for the test
> (TLP_ENABLE=0), on AC:
>
> - "performance", 0x95 = 0x01 before suspend; after resume
> platform_profile still reads "performance", but 0x95 is 0x00;
>
> - "balanced", 0x00 before and after.
>
> So the EC comes back from suspend at its default, and nothing puts the
> profile back: hp_wmi_resume_handler() refreshes the switches and rfkill
> only. I tried it with the patched module only, but the resume handler
> is the same in the stock one. With TLP enabled, its resume hook
> re-applies its own settings. 
>
It seems resume issue is not directly related to just 8A3D and affecting
others as well (I'm considering this pre-existing issue separate from 8A3D).

Thanks,

Sourav



