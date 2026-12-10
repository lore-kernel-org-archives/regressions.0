Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908796;
	b=Nr00Gno7GtiNxPoiFfKW/HM9sMSn18s+q6jGkdVHBU+tHIzl/ZIvkWLrGDOv2Vocl/cG
	 Q/SJ+468Mphx4iGWjuiZIq3KhcQPMxJssK7baxHKhQXKcuSOnqEO/Qd76Rnvb1hEhPSBF
	 3gSYSUOaDa2Vb0P9KVWy7cZuGxMTDZVxW/5udgP5bn85X/4KM40HvOyPU8oh5ZhErEk9p
	 qz2n4jHuh3SulQlun8FLXdBQtpCdpH8GpZ8FBDmhvOv8/fUqaHVpuBtPkG9sP24hQMM1y
	 nPQ/w/ewntGy+GMhr28SwOHTH0fRMrmAo/xSyeWrJqaRpmTE6JJgrpaRxpUP28B0o7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
	b=KqMrOVtcLunB1LaihF2oX5GEgXmgOQIo9qwg8TywSlCK2IZz6kRRJqLIQ/pBfpLKfW6U
	 6irSplKjjLFHxFZqVvdAa6fYkLG4SWQm20g33d0gc9W5c36NdSZKFjRTethSkch0guJTv
	 q4Y/Glh5eXC2MA0kwjuUUhSopuIDXRm+SCYWMV3Ufmu8zBSGDPAXZTig4KCzcwRS/A32t
	 IeNhY8maUmSeghnLt8wbAZoDvrYcxb8WPkxcTinioOJzH9y+DTrXI81e2hQ2f72etF+I4
	 FwCF9iY6DVmzdu+Bm87xk51yjYQh/5Af+xld8ab8qN1pAenynVWn11Bvwf9ppNQJJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hhGclj/3";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD80606A31D
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 13:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhGclj/3
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03920c477so16040905ad.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908795; x=1797513595; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
        b=hhGclj/3iQ8Whb79a5SK30pKMRGU2etIj8RVFqz8Tz1tyWRZaObAMqVLlqdj/ogFuf
         YkWiU8t8rzqJ8re10Xn1YvPvYw8t+V2ZQMJ9crhl56wJx9tGnHdqdid3iRyyVR9e5t6i
         Rsft28kmcosW4bMnnSV7PXJbGTowLGbjeEsRudZCuXrUC2JwPFRjloeiiYukI2b7rjxK
         OUkPdSZYEue85ZbKWTrd+Ljr6zN7R47vu/5GU0OMV61HnIlbkUhZLuP7CBfkKfBksK9X
         Wlnyl+Zjz6cmeEjj2sLmyHs/YOXoQNrpqZ2iPbJkf3EgbevSwK8ts9Swps8eE6ORyAGZ
         5YcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908795; x=1797513595;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BSp0CwowBaQZ1u1osnIyv1jHPj+ReLqSA1X7ZfQv8Sw=;
        b=DcMw1MF/kc/gfL7UMbJRRNTvlEBAhHQDzne6LFdkuvmeDavuRZjUXsrjxj+Py2bOZr
         rIZ67eVXSyFZqZi2iijtQrXDUgjb1VgYHGkFKb9ZU7Yht3NO+5ddmPv9pDtOre6tYCmy
         lkT0421omh2M3tqb9CC610CI4bLksKvJXQG9t042fSwRUlRbB7EuwYluWR8kNIdaqLww
         461Mt4F2UK5ntmgc2h1HYdpgCf78ZNSj1A4WgC/q8o12ZZr79pmOgi4d4J4trynBvrY0
         +HCq/McGT8QSTcdY8hABrDEWX9vryDDwwrh9slypUUS+l82b3imKJGIaOPoVXzMVFp1Q
         PE+A==
X-Forwarded-Encrypted: i=1; AL+hErG5z0ufXpj7bNKkUEFsTunmXnZ+SMtUNuOimgKbfJxo3cgNdcPMHiW8rpKP0LdIUDLFFKIReInvuArn/w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGv5jfb7UNmTBUhMPZX11yWBg8t3Pweh8oCy2Lv+OGhftQ2bJ4s
	Vsg9yfiFoRBf1nlKndaXVbpiAZ57FU7vAGTXe0R9b+6Yx/l2RqxPE6jA
X-Gm-Gg: AZFdTZfgs5R8L5zK3XRIJLsG1PybruCqCsSrUAWF6rgGkSubBIRDsBr+QCYlom4usEO
	L2ycVMCI96HzdVFW6HY7gtpVJBIZTNzt13SahMTsPTwei+MSyNxpd+bPilrca9GOQdjs6CAPpFk
	9DygJe7txUHWbmc6IOpqbC14b7iE0m2Zc3+tKx1Nl1g2RehmMeAs5MUf9QBVAEx4Isn57mU/DyU
	cJTMTuSrNxwgPyG0LS3/r2SNtqETvmlpBVo3e7xCLiE9VXN1fRQeW/uMcCyKHLFY84X+w5Iawlk
	MMi6MybsI4IVw/h1yRhPZZk+MbhVsYuIHLEccJ2oZAqYL0aZQA2Oh91p2o5nZDmrhQovs8PVYe0
	otSGgX41ey2/BPCl0jea5WYKyP46oDLDYljgPCpZyK4rc2naxPfTZ3EjCbyYCFGWf4IvircveBt
	ZfuJbknneZRQw7cSJbV8xqB8IbT4vge6xT1J51+jmI9jRrgKHveb2gcSvdHUbMe7HkLaBRyEZQP
	/6YuOKAFU5XVR5Mi0gUWmPVyfgnr1vxfRCB6oqUzZCq+D9oY8ZyeV2gSKxrWbq8SXa0vvzcDedC
	pdeTaiXiL3lM+QLmtiJQ7Z2F3OU0t+WiPAOK6JtvJSsvI6vVxstjSVPjmOvXiDzwUom2sS6mACl
	mFWTxVQE5JIE=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr65440445ad.41.1796908795071;
        Thu, 10 Dec 2026 05:19:55 -0800 (PST)
Received: from ?IPV6:2409:40e2:1021:14de:32ba:e2d6:3b2c:4435? ([2409:40e2:1021:14de:32ba:e2d6:3b2c:4435])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm40264935ad.15.2026.12.10.05.19.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:19:54 -0800 (PST)
Message-ID: <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
Date: Thu, 10 Dec 2026 18:49:47 +0530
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
To: Radhey Kalra <radheykalra901@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis
 <regressions@leemhuis.info>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>,
 platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
 <179684187819.274562.15066015654900694447@gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <179684187819.274562.15066015654900694447@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/10/26 12:14 AM, Radhey Kalra wrote:
> I tested the resume fix on my Victus 15-fb0xxx (8A3D), on AC, with
> 7.3.8-1-cachyos-bore-lto. I rebuilt hp_wmi with v4 1/2, v4 2/2, the
> Oct 25 power-limit patch, the init reorder, and the resume fix. TLP
> was absent and power-profiles-daemon was stopped during the test.
>
> I set each profile, suspended to s2idle, and read platform_profile
> and EC register 0x95 after wake. I then unloaded and reloaded the
> same module and took both readings again.
>
>   Before suspend       After resume         After reload
>   performance (0x01)   performance (0x01)   performance (0x01)
>   balanced    (0x00)   balanced    (0x00)   balanced    (0x00)
>   low-power   (0x03)   low-power   (0x03)   low-power   (0x03)
>
> All three reloads logged "Registered as platform profile handler",
> and /sys/firmware/acpi/platform_profile was present each time.
> There were no "Failed to restore platform profile" warnings.
>
> Tested-by: Radhey Kalra <radheykalra901@gmail.com>
>
Thanks for testing Radhey, It seems to work. I will have to see if it
can be done better later.

I will be busy till Sunday, So i will wait for Slex to also test before
sending. As you have tested, I'm gonna include you as a tester :) .

> I'd suggest including the resume fix in v5.

Got it, will wait for any other comments and include if none received
before sending.

Thanks,

Sourav


