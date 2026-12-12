Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097859;
	b=Mcw3yEqrzr52Zt1UDi5Gx1mhWIK8v41uhS99caM/n//30UQJkBxBZL1tDCjSbZo3ETJp
	 AVVggp253iwuFpodM2753x3bTeON7i8fxS/YavDzyDSfNrrYgK/FXn7EZgi7EYO10LtCX
	 5LzvP9Cw0eUtcHi6nPiFFSUae/+IcQVoeUmsB0saCnQUQkoJAxJbaZqDGJ4Smvc8NO9B4
	 HqRY3x82qkqpLndxl0Rxw3WSS8mJGMu3UoHy2V+HunB2e4ZeeSAmrKVL6wXJu5VdbvQFx
	 hB9AZUlusP94xCra/8AVkcYCUb+P4RLp5y6+fOaJrRBfP+91/2UIsqeElwe8nBIbloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
	b=h/52DVZJH/fkOey08ilySqmLKJlHxdvxQxatgXqMWa/6MSVoRyQWdy/Hk1G1sYM2TQ/P
	 EZ9OEEBpIoYTxvVZS7fSaTQWHqMxvoOjENoBgaJlLVKLe3d1nuCscD4BQA66HzMy8f0Qq
	 umbkJnFYPikRDv/i+OEbGPzimCa0Jh7ShfegBB3slF5jBDcYWDrBANTzz5D/ZobNIVdvY
	 4Ej2N6Ggx4qmLppH4eORPl40rlY8KQ6xVw333N8Vi3PqaFRrcG6NLQG7hfkip01zx8dQO
	 PjtPuvge9Gv8hwF2JgdxsXjPGpBa32AwDfdRU2YCwVFgC3PponC+5FLi941mVOHnbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edg2vsB9;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C8606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 17:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edg2vsB9
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1d18fbb98so15160965ad.3
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 09:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097858; x=1797702658; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
        b=edg2vsB9LSDX9j/az/AzOOhEsJLFNNgbyK0ycPWXTp1RufjZlWJUMx14sw8L52YYfs
         dL5pCv0NmODap/D6N6th9ptb+yc/bz4nKcXPldBcskz7+Vu+aOClbDJUhuEw/LnfXskT
         Je7/EXmJTqLj9OBZW7EjNFIzxd7yfh/1hyIfK3TCGByysERQ1ynFjqcjjDLu/g4PDjer
         ws9Dfg2HXkXC9FBt7Ta1W+oWoOuZTnAGmgti13FOifXZPY6MIIx0GwrR8EKXGC+weCVP
         AsS7ET0viLrgv/L1WSwshnoOqlMndDY8YbvWxZYDBc9co/afDCeDeTf/e/JO849wBw1b
         Ia9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097858; x=1797702658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pACepi/aSAGU4GW8ZVAP1b1YAjrMCdbub28alqLvY3Q=;
        b=LLrJlNAVVrSoBXuc57uIG0+Lkvk/U55fybeae4Ft7C58hhyUtkXMeXKBx2uKU94Uj5
         66dYd5Bmj8WWtYPf334kJ/bh2Mpy4cbAWy2ALmLdiOmMmAiZHGC+CGpVmPnqtVVJ89kU
         JcOF3Tb/gXcBNZf88Jf8GU5zn+HKi4FXTbaf4NjJvUnks7CO61i5Q5p+PhvBjzLjUu8T
         fqxd1WD4iweFSMaxzGYvy5jQ4LtEEa6eK4qefdg/Tx5p/NEPvJHIzgAlAh6D18OIQLjQ
         h5qnbla1DI4P3kJzRtvCWBvzTOWbmAYBOp3LKJYTjTqtik0mnapLMREBeFZxzWW07yKZ
         ilmQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ+6Q+Z8ndx5HgoexWNyPq4dBdYq7N820bMTD2N5OPkUtUXjm2CCSmU/UhaDzhFgQFw6SZWsnTXZoNjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFg23r8NM5ySkcS5eiUyp/55ptGcpYy6B5BQ6/4D1uuJAx2YjHi
	3iVgozInD5H7RdAsBFNHm157xZez9pUJwZ1HjM+oZJ7eiIJjBKvdt4d8
X-Gm-Gg: AZFdTZfKDp0pDKBTIefubKf92WFrvFBu1h4TPyS391al/d/9YFIUIXDbafVeECEuTwe
	SPHieKFdYmtikFKfPFUjbxo8CFk9XAfJthQ+cRNiEzzLXbcMKfPAgK2qjdwGeeJqIdxHz8zpEw9
	8aHhpoBt6FdP32/nq17pPUOte8SqGvjOe0viPeReJ2lDGJd+D7+XLS47mS1TZfIowEuwFAIOoKc
	eae2CvqSwkiv53/DnkhKUSuiacJnFy/XrFLOa9TKD0pSVAVGP6YmWBNnF0tm2PxtCRYQ2H2EdTa
	rP9v48se4Gzsf+Fio2O0WIJEHGmzOoVSstb46Ct+wNxvGU2oFpu+KGsrzB46gnfk6HOHftLGglz
	HKPrNoi7hhkt2gJXgjMSFWZKCuFLh87SQVi8wK9FhL74SSeVI99DspCPJu3RQf5CpcPkbfppKRm
	2OlKBQr/XooX1Nm5TwMsHhPfJAju7moGrFcw8oNsH7AIUJoxeOiDYHVdMYuKKyRWG1S3hO2TWOK
	JInYhBKM7jEfknfg5unMe9A5jjFcw1+ZMw5CYM7vZzg+NKmIp3nVZEVXdkkQw7TRzBsxv44tu1u
	F32SQJWlnK8uX6yvK8b2Q8Pc2D+2a5szGRdUFs87SN2wbw1aou33NQdbGtmlkHDy4Lr/fu1h7N1
	2N4T4XA7XMO0iceRfT5SED3VOX2xl/Q==
X-Received: by 2002:a17:90b:398f:b0:3b4:f260:72d8 with SMTP id 98e67ed59e1d1-3b8ea028d45mr1119363a91.58.1797097858382;
        Sat, 12 Dec 2026 09:50:58 -0800 (PST)
Received: from ?IPV6:2409:40e2:1a0:f106:d368:4364:49b5:6015? ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm6134835ad.53.2026.12.12.09.50.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 09:50:57 -0800 (PST)
Message-ID: <aece0aee-e4dc-4a50-850e-5844f1e8d2b5@gmail.com>
Date: Sat, 12 Dec 2026 23:20:50 +0530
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
 <309a524b-687d-4d96-aa5f-fab521fcd10a@gmail.com>
 <179692244288.181370.13255376090306206345@gmail.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <179692244288.181370.13255376090306206345@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/10/26 10:37 PM, Radhey Kalra wrote:
> Here is a small idea for that, in case it helps with v5. Feel free to
> fold it into your resume patch (with Slex's Reported-by/Tested-by and
> a Fixes tag) or ignore it.
>
> Instead of checking hp_wmi_thermal_profile() ==
> &victus_s_ec_thermal_params inline in hp_wmi_resume_handler(), we can
> extract a small hp_wmi_thermal_profile_restore() helper that reuses
> platform_profile_support, the same Omen/Victus/Victus S dispatch order
> as thermal_profile_setup() (so overlapping boards like 8902 stay on the
> Omen path), and platform_profile_victus_s_set_ec() under
> active_platform_profile_lock.
I would like to skip this at the moment, i have stated reasons in code.
>
> That avoids a board-specific pointer check in the PM callback, keeps it
> decoupled from v4 1/2, and covers the other Victus S / OMEN v1 boards
> sharing the cached platform_profile_victus_s_ops path. The PM handler
> is used for both .resume and .restore, so hibernation is covered too,
> though I only tested s2idle. If you prefer keeping it scoped to 8A3D
> until other Victus S boards are tested, a bool flag on
> thermal_profile_params would also avoid the pointer comparison.
Thanks for suggestion, i have gone with a bool flag.
>  
> +static void hp_wmi_thermal_profile_restore(struct device *device)
> +{
> +	int err;
> +
> +	/*
> +	 * Match the dispatch order in thermal_profile_setup(): boards also
> +	 * listed in omen_thermal_profile_boards[] (e.g. 8902) use the Omen
> +	 * ops rather than platform_profile_victus_s_ops.
> +	 */
> +	if (!platform_profile_support || is_omen_thermal_profile() ||
Here on (!platform_profile_support) you removed the IS_ERR_OR_NULL()
check i had previously, It was a intended to not let a ERR_PTR or NULL
pass, assuming thermal_profile_setup() exits early it will load
NULL/stale value to current platform profile and assuming registration
fails it may also return a ERR_PTR, So i had put it for both cases
removing causes to evaluate it as false in those cases.
> +	    is_victus_thermal_profile() || !is_victus_s_thermal_profile())
> +		return;
> +

This code passes boards that may not have the particular issue. It is
logically correct but after thinking for a while i realized it can cause
boards that don't need cause mismatch in state (rarely) that are already
handled.

> +	guard(mutex)(&active_platform_profile_lock);
> +
> +	err = platform_profile_victus_s_set_ec(active_platform_profile);
> +	if (err)
> +		dev_warn(device, "Failed to restore platform profile (%d)\n",
> +			 err);
> +}
> +
>  static int hp_wmi_resume_handler(struct device *device)
>  {
>  	/*
> @@ -2653,6 +2674,8 @@ static int hp_wmi_resume_handler(struct device *device)
>  				  hp_wmi_get_sw_state(HPWMI_WWAN),
>  				  hp_wmi_get_hw_state(HPWMI_WWAN));
>  
> +	hp_wmi_thermal_profile_restore(device);
> +
>  	return 0;
>  }
>  

Thanks, Sourav

