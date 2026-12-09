Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838595;
	b=pqfbom6tyiLXnfMmF+PNf2L9dB1vkN5FXWbpXdAjWQlQ1RMdFBBF1mJOUt/Ts1dZQZue
	 eV/VJ3gFuy7S8hFPtwu0nyGMKQinxre/JysDog98kYNhfupp92j/n/ZmoZIgqXV1jBgkN
	 HFCVBMINRPN4GJbOIOOoXWAr3e4cJ9yIcvMt/d/f0+koDxbYyHHMc/l7KvVG6D+sIx1VN
	 K4BtCSsLEdo0/DvPoiRTvx47cOYQL9wO0Hu4LPipPcnSqnAOdAdWI2gDOjqYfItmgUL4g
	 eFc+4WOpASRyNH85GWj79vD1z5XvS06hV1APv199llOrz3icwPA/q68nBIlHDb3D6Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YcHrMZk39vAWG4Jw51AHxXAA//hvyZODX9IyPSf+66k=;
	b=SlX2/wHCBT2vd9JAxnMuYJC7lihtQBNYXipJ1ZZKBnkdUH0khuGfJWZhYaxFu9F0ukMk
	 V1QDe+5BFKTrXa1DPUUCwWyBwe5362gJD6OqwMBePOnVUU9SjE+0bT3Q6/TiMwig1NQ3C
	 3jXtJNausx2fPrGUfR0PEE3PgJUxNmKwXKsdDCRzPaN3cqhanQcVYtoG3WBCL/sExI15X
	 8FiSQTZW9tdp8/ggEfGv72LrJne9Pm9gZRtYWSQN3pGt3Lks6i/BOBI1TNDbo0PvYPScs
	 HO42mZ/GZWbROZzzQnA0wKAksed26HfLUT13FTS1zR1vxhKk6Pzv1f/ItWKajejFseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luBW7YbQ;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93C9606A323
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 17:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E93C9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=luBW7YbQ
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso430240a12.3
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 09:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796838594; x=1797443394; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcHrMZk39vAWG4Jw51AHxXAA//hvyZODX9IyPSf+66k=;
        b=luBW7YbQXgV01OjgoiMiNATU6JS+Wrngt3EDHdHFvfWn6n2OI09zmXToib89Zf7gBQ
         gNbLbmvAQnD0IpdSNFD3jvK3GWMIXTmKkds0LxMGLePG/7unLZrvaKgRnqpqi+p+BA7J
         8xowUVgbtvBJDAkmh0+b4e1V706e4jzheeVurc3Rc++UEZvQiwpkeUvCqGgw3UpTqg3e
         IwcPEPXY1dC7gZE9QXojB1l/SN8CiWcammtZ7DZCvNxXd9EFtdHycRBcxtAU0Lz3TCRk
         edp1MSMcBYnYTE1WsBPmBAH93SOMlMUWgd4BCTBG1j1wRKYMp707p1ZMg0/sr4fyatPp
         ZEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838594; x=1797443394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcHrMZk39vAWG4Jw51AHxXAA//hvyZODX9IyPSf+66k=;
        b=z7VN9sNawLUBz3H7vxevpl/G9dSvm/ueueD1UjEl/TeHnLI/V87Hq3yZSOgfphULZY
         opDFzB5waVR/xbdFd+zXkUvbtEpoWOVgKoakSbG/iNOEiEnrtVU/PO3SSIPk66T8IOnD
         EYpVOwTGnAHPmPfC/x6jjcjvFGLmcIuGXHJr60qaTBSuGwJ9NieD4cpmE2IuVS4iuONY
         8+mOs59MRZK2n/GBalD0CIanACst61WLwc/pU8OcWF1Kvy3roOtjsKda0wxf3dgemY8R
         BsmI9azCC0AFGdwBT99Yfg3QCdyPCf1UMbynZIi2X7DIgbhkANuYuzAeD1SrOq+8KMtd
         CiJQ==
X-Forwarded-Encrypted: i=1; AL+hErEvPaLD1RgwjgAEiRHvXp5COsEhpdSur1Y54wZSZfZfhHRj++pnwPFP8kH5++P/AIdg+k661FH2GtNVMw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Xm95o8Zlawa6yVtONRxzg1NLJHmEQocZHIWjoJmgYWourcQOe
	d0OviESvnezcZouIOlouGxA+bbCQh7xZToSRxnN4OBYJduqH2ebRZFBt
X-Gm-Gg: AZFdTZdqKzDudpelgSB+ftMa9fyNfEC0TK4WvwOYTB0+8QotriT2XsooxVJ/3vWNBTR
	aYFUbf6rRnAiXUhYUMcNctVDUx3mRntpmy11bzr1HM8fsTbVmyhs88XeUttyqsm1L6e2mRjR+QI
	ihiLG0QQVQQH1uNtjQ2yrx5NBrCp7pgecFRitW8vgfXsl/b03vossRv/5d4HoBJIsfqjAynEQmY
	0tM6rK8dptczFEp/ZnIDPcfccNXhT9hqDwqkN282QpkKKWGT9jETBMGzxuzskOzsiMJS2lFONdV
	S4xLf8ixg1pwYpc8lLHCqnuwqTP9AQfZqWb7143grffcs29FupLUv+e9HmnlP5dfEfWC3sk0Tez
	TQ5a82D1HmrMPyMUjdrTKhMSVFr18/zWDODk+VZJzN0vjHkwpejlw8sFGLvNwUjZdZEFBziJkzx
	She/1jO/wwhdX6Lh+gX44mTyAcSZ5XRqbN1cylrCu2txcfOKZhq/afHH+LBdgwa8cfcHWfc5H76
	GPUdEl6K/UMWQbtz0s1ojzRqzsT/AGrXhdJcNlH6esUBFQx4QJ7ctSRGYX3vn0U2/seFjmFrYzo
	6OvHV5d/qMpdoT3LbvoIzreBiQicXBuYqRh+IMkgDCdNE5IQeownvNmw+EGnnJmsTj6f4SUyNuv
	5ySjjObm7tA==
X-Received: by 2002:a05:6a20:2d21:b0:401:d3:b917 with SMTP id adf61e73a8af0-41c5da82804mr4028765637.63.1796838594081;
        Wed, 09 Dec 2026 09:49:54 -0800 (PST)
Received: from ?IPV6:2409:40e2:11e1:e972:d66c:a400:dcbc:5879? ([2409:40e2:11e1:e972:d66c:a400:dcbc:5879])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17471dd11sm1865736a12.17.2026.12.09.09.49.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:49:53 -0800 (PST)
Message-ID: <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
Date: Wed, 9 Dec 2026 23:19:46 +0530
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
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Language: en-US
From: Sourav Nayak <nonameblank007@gmail.com>
In-Reply-To: <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/9/26 1:51 AM, Slex wrote:
>
> It does, on every load I tried. I applied it to 7.3.4's hp-wmi.c over
> the same three patches (7.3.4 has no hp_wmi_charge_control_setup(), so
> only the call moves), disabled TLP, and read platform_profile and EC
> 0x95 two seconds after each load, on AC:
>
> loaded over after the load
> stock module, performance (0x01) performance (0x01)
> stock module, balanced (0x00) balanced (0x00)
> itself, performance (0x01) performance (0x01)
> itself, balanced (0x00) balanced (0x00)
> itself, low-power (0x03) low-power (0x03) 
>
Good to see it working fine Slex.
> In the same run the v4 patches alone came up in low-power (0x03) from
> each of the three, as before.
>
> One sequence ends worse than with v4. In performance (0x01), suspend
> and resume: platform_profile still reads "performance" and 0x95 reads
> 0x00, as I wrote. Reloading the module then, "Registered as platform
> profile handler" is not printed, /sys/firmware/acpi/platform_profile
> is gone, and 0x95 is 0x03. No "Failed to set" line is printed either,
> so it is platform_profile_victus_s_get_ec() that fails: with 0x95 at
> 0x00 it asks the GPU, and either the query fails or it gets a
> CTGP/PPAB pair it does not map (CTGP still on from performance, I
> guess). hp_wmi_bios_setup() ignores the failure, and the AUTO path,
> now after it, writes active_platform_profile, still 0: the EC is put
> in low-power with no platform_profile to change it. With v4 alone the
> low-power write came first and the readback found 0x03, so the profile
> was registered, as low-power; the stock module does not read the EC on
> this board and comes up in balanced. Reloading after a resume is not
> common, but any state the readback does not map ends the same way. 
>
yes, /sys/firmware/acpi/platform_profile is gone on suspend/resume. I
confirmed it to be because our 8A3D board supports distinct EC without
sharing CTGP/PPAB, On start i didn't consider fact of resume so mapping
alone low-power for quiet won't work. Insted for it needs explicitly
pass through if (params == &victus_s_ec_thermal_pram) to make it work
for boot and reload and not let it ENVAL with -22 value if detects wrong
setup for s2idle is to pass active_platform_profile via
platform_profile_victus_s_set_ec() in hp_wmi_resume_handler() with
proper guard.

Test these with previous patches for resume only and provide a Tested-by
acknowledgment:

---
 drivers/platform/x86/hp/hp-wmi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c
b/drivers/platform/x86/hp/hp-wmi.c
index 3015d049fa36..9d7320950f65 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -2909,6 +2909,16 @@ static int hp_wmi_resume_handler(struct device
*device)
                   hp_wmi_get_sw_state(HPWMI_WWAN),
                   hp_wmi_get_hw_state(HPWMI_WWAN));
 
+    if (!IS_ERR_OR_NULL(platform_profile_device) &&
+        hp_wmi_thermal_profile() == &victus_s_ec_thermal_params) {
+        int err;
+
+        guard(mutex)(&active_platform_profile_lock);
+        err = platform_profile_victus_s_set_ec(active_platform_profile);
+        if (err < 0)
+            dev_warn(device, "Failed to restore platform profile
(%d)\n", err);
+    }
+
     return 0;
 }

I'm still in debate to send resume fix separately or with V5 or with
power-limit issue, would be happy to hear on this from Hans, Ilpo,
Radhey or you.

> Perhaps the AUTO path should leave the profile alone until
> thermal_profile_setup() has succeeded, and thermal_profile_setup()
> could fall back to balanced when the readback fails, as it already
> does for an unknown EC layout. 
I don't think i require to add it now as i now added if(params ==
&victus_s_ec_thermal_pram) in platform_profile_victus_s_get_ec(). It
won't check for CTGP/PPAB and read back wouldn't ENVAL on 0x0.
Also skipping that AUTO leaving alone until thermal_profile_setup()
succeeded, because hp_wmi_bios_setup() already runs
thermal_profile_setup() before hp_wmi_hwmon_init(), meaning
active_platform_profile is already initialized before PWM_MODE_AUTO. I'm
keeping the change of the initialization reorder as it seems correct (V5
will have it and would consider removing on review) and i expect no
regressions.
>
> Another one, from reading the code only: the AUTO path reads
> active_platform_profile and writes the EC without
> active_platform_profile_lock, which platform_profile_victus_s_set()
> holds while it does the same. With the reorder the platform profile
> is registered before the hwmon device, so a profile written as soon as
> it appears (by power-profiles-daemon restoring its last choice, say)
> can race the re-apply in hp_wmi_hwmon_init(), and leave the EC on the
> old profile while platform_profile reads the new one. 
I added a guard for that, before passing to active profile. Good spotting.
>
> Unrelated, in the power-limit patch of 25/10: the comment says the
> profile is restored "if returning to AC and the profile differs from
> EC", while the condition returns early on AC or when they differ, so
> it re-applies on battery when they match. The code, as it is, is what
> I tested here. 

Yes logic doesn't seem to adhere that comment and is backwards, I had it
fixed in local before this (as i mentioned before "It was in works") and
was waiting for review, will be sending V2 with a pr_debug addition.

Now, I think closing this as resolved would be appropriate as it was
mainly related to power-limiting, like to hear from Thorsten and
maintainers.

I'm going to add Slex as reported-by and tested-by for resume and
initialization reorder patch and Radhey as tested-by for initialization
reorder. If any objections or additions do state as it's my first time
having tested by others.

Thanks both Radhey and Slex for testing :)

Regards,
Sourav 
