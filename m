Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098232;
	b=YxaKP3WLAxuhRQYuXFVz8ORnZszJykJtB97u2a5m1Rw/rnOkEncUPECEaQP1C3cTpGu7
	 thhJFk7Un0SwiEL7f9GeWpolVFv0D15hjRZ7e+1u5/8srN+g9nF/jyRVU80fH5eQNlOcn
	 IcAzn4pDDETl3tqPo6q7fNLM3XTzRztZOwJKIdGEw/2BQmTsMfetcfd0evaXUTlVJPy6K
	 OQQTl+RfvrUY7kAMadLFJJ1VFemZiR8m26QWCn9utm6NW0fkuKF0CqqsvOS3sirM5GavB
	 hBXw22q3g/12HlhouSsnyo0N0kpgfRCHuCWceWfRrPIH8IjMSS0hRIAisyLe9C3shrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
	b=J6HoyYJIc6+CKOeJ7tX1YoNBSBK48AeS5eT+4jdlmWFs928qktFuOwQGJNDkmOxPPwXp
	 vtB1isF7SRGQUIusrwHE6RrqcOBHRVg5Q1F4js1+Ea7pjLzOjHR5cKJWM2kCtEfIcv9nB
	 JYgtnB9i11ZXyYlGnBcvZo7twK9AM6q8NRdHtCMjb6qOBneihjZpD4ixyH9IaGKnyirHl
	 7375brvC5jF0FrcxXGmisqn2FpIf4mNF5EhEAlSe5UTGoLNf74MmhQj+Oi4kqRzr2oDIn
	 Ol+kANxrQ2p0WHtSfsQ1wTMSdlNOFXtggjyza7RbAsOc5Ziat4V6WdM7c/fEk4bHW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqKQLEE1;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324C0606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 17:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XqKQLEE1
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f045b921caso12004415ad.3
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 09:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098231; x=1797703031; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
        b=XqKQLEE1u6eKHX+SYOUBUgyiBkn44JtbZSkiEbwl8LkWR3iedYYoLFntYvZEQlZ6DJ
         NySfijQmcdmv7mms6qmw5zwdb+JWES0/pDiijbLrl0BkrdvfgtP+iArR8mKPnK6dQj+0
         vSmIvAigX+9JO7wf93WtYJ2xiO47ve9f8L3hli5CNi14q8rIHNuoRMRB+exbmG1qYrbQ
         Oim7AdUSvvVmY9L6Ed0IxkXUXrG5myjX0pa9Tky7J4QFrvIjgcAu/w756ZUT40xBTl3I
         snEvnwxT+psfwPz6dDIgWU9/o0jF/NpogNJ2weMqRkaQel9Z8u8Vc6oKb4lqB2UVU0dx
         BAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098231; x=1797703031;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1p4fnVryHVTNMylzB/fKLFTK1dC6UWeScCxP1DCJ0s=;
        b=1plx3wXrfLKlM2dbXW/fyh/HfP+q75ckhH5LRe5kKrS4YL0CRIleG6+2MoZIKBURSO
         mnROJGIDI+UhSAIbu3+gFJ+nB3awvD9o6U5oPglcai13mAB7vfZ3V6W+I1dCZ9DoLT/o
         GVhP42gpOoGx/mE4q5aiyM084nWGZOFv+4Q4stsq7r+dIWCjX2ei+/pZgXIffHkLC6FO
         hPcrB6HXT6blV8vky4UJ/0PjI0XA8lSW/MNmMPtJAf+kSeYGXeHM9W+GXr34r8A2UpJE
         05RQh+P4DvwjOvPIuvPLyVW4CRN8sTSoFz7P9IQPEDgATf7Uiy9Vgng+A1VopI3wF4lG
         Ypbg==
X-Forwarded-Encrypted: i=1; AL+hErHaOmYmgpX8XXOpGcOgqsTcVz3Dubh0lKIl0vtoTrkFDovRP4gdqLQVovh2VMDkrbddR0tGMSBRvRYVoQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3YdNRjZq4H1yA2LjC9JJwRxe3yKqofH51ZOGOffNGcCBW2Cx0
	19Q+kCMM0L+a5ER1yGR6ENjKLEiVEtRPoApNmgGMuGS633mNvfxTnuVe
X-Gm-Gg: AZFdTZcgkNR3pDYahDSfAG01Ph/+S5WDbE5g0Av+Qwj/WWNZ+RHJkVJvbATWe6p/pg8
	VOeM8R3xDP7jcvkoFQFkCHffOxzFe9TY74HJdfQvC77SPxJ7GLxDDTaSqjNIIOKt0St/Ss/9dYi
	BZQp2vMGBfJw5z3aagBe12tilNk8hn30g8nT6Qd5LV/w26Wwk4RO7nPto2PTMpBCFtA7oVJqvP7
	asK9YBN9lxXZPK1Xt60kgAOxvLIAUbh7mXSLjb7Ow5B5MDyVjy+fWGRwz1yp87Li6N+e4WBcLUv
	yBINMIzWZRSTh+nv31Jmb7+DEb2mQEVaOtPbSqyM+Smby8PXXApTPd/ZW3PsgDIDmB95wRjK8yq
	4E9L96x+9LgsVlSZ/3DI49C9tkTLykUP+5LGvPnc+qYBkw5qU/EQtCd4tU6ITUQRf/9SYRBEIWQ
	8wbgBlYLPim+xySdC3pHIhXHUCc6K9NKP273kzuKpzZi2klJP2tB1lcEvO3bzT+AIRQDZUN1kQG
	kF4wrLunM3KRYjfP5Q4RA+Mvrc9kP3sZeMmkevarADn9b48HpCfFV6jWcUJPXcHPMpzAcdo1/A3
	Xw5XST3pSQSzuwK1ilM/P0Zt3d32f9ed/8whOf1olCZFSxfNmlMOPqJHFh0Pg6ysr7yC8BJncjX
	3rKvWLFVR+hWsyO3F4K4VSIG7fJ7xqA==
X-Received: by 2002:a17:90b:448e:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b8e9fecf56mr1068198a91.35.1797098231616;
        Sat, 12 Dec 2026 09:57:11 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a0:f106:d368:4364:49b5:6015? ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm161853b3a.29.2026.12.12.09.57.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:57:11 -0800 (PST)
Message-ID: <e94c63c6-bd4a-4c3b-965f-7ae15a635457@gmail.com>
Date: Sat, 12 Dec 2026 23:27:05 +0530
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
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
 <GVXPR03MB115251E4CB8E1B1F8C8107523B7532@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB115251E4CB8E1B1F8C8107523B7532@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/12/26 2:35 AM, Slex wrote:
>
>
> After the resume in performance on battery, 12 threads under load ran
> at about 2.8 GHz with each fix, and the kernel printed no "Failed to
> actualize power limits". Every reload logged "Registered as platform
> profile handler", and no "Failed to restore platform profile" was
> printed in the whole run.
>
> As a control, the same stack without a resume fix, on AC and on
> battery: after the resume in performance, platform_profile still read
> performance and 0x95 read 0x00, and the reload left no platform_profile
> and 0x95 at 0x03, as on 9 Dec. 
>
Thanks for testing both patches, requested patches have been sent for
V5, for power-limit I'm seeing other patches doing same fix in archives,
so i would like to hold it for now for a review. As per the logic issue
pointed out it's fixed in local as discussed before.
If a similar fix arrives/applied i will send patches for our board.

Patches:
https://lore.kernel.org/all/20261212174803.19785-1-nonameblank007@gmail.com/

Thanks,
Sourav
