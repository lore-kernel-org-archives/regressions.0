Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948980;
	b=oGANwZ8aD3ZIaeFL5wGRB0ZoP5rCDg1iCkAgbPudWme/sReULkXQ+qBsU7ZhD/UTHElf
	 78p4O470/U8f8/W+3lMmTOFrIG81YihNX7TGxhM3koi4FAdEPxhzlkHuU7lnIHIKcCcr4
	 dmTJqCPuAwR4cU9VgX5KnzFHZpWpItOYWxNyWqER6FL3ncS5bpg3y16Pf3WjA2w6HX4Kh
	 PkXvUnjeMgdiRVfh0ip92VYB4rW9aBr/E6dHdcLkzDGeWPPsF6QJjQ5I8UY8+2v87aPxm
	 JMfJx1BYOhaGnadI8+sRo10Z+m4geaah2uAnHGN7tX6E1Injz0b76XFxit34YZS3Thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h0bt+APEL273HoSpz92jyLXwSFYFPdRiJA4V48XpasY=;
	b=F9OiAr3oGHaY8I+0aXZ8uwLYMYAdiZDMC9t7wwMmrY/28CgdiK9agQEwLXJuqKxb1LUz
	 vDHRRon4uFAkS3USbp/2GWB/xeflXu/ttwbTJ8apqtTj5QUca4FRfPmVzGWkxl3pNZS1i
	 QheC9ynwwGgvTKpKv1f1O1vkQJSljgyjuyRzUV+8UzF7QiiNdUxXYugyXJW3x0Cmq9Hci
	 5T/nEM1GpCCAsmaB+tnvFjOBuSBl+dQLIV7sMPhL0Mrxjm9jrfsdNmNcw8wFWh8Ay2CAk
	 A1/Fm/fBWk2Br+zsSM93frYeVN2d/YwXvBpRJt2o7vUaVsxO+ggCL8xIeTSbr9UL8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux9WdYqP;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AFE606A338
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 14:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AFE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux9WdYqP
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7607efdb3so6744355ad.3
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 06:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948980; x=1798553780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h0bt+APEL273HoSpz92jyLXwSFYFPdRiJA4V48XpasY=;
        b=ux9WdYqP6qX181PFoJO7NloVu6npTptCO5F7SPzu5Rv74QDQ+zwOhWr8M+oDpmzVMT
         N+dnocPZSUlvwnxIUYh51DgJRfAMs20M+QjqfF2Tvc02UlOOOUx8nXbiJsIXl+WHj/FN
         wXxU9sEWhiac3cVo8rdzXr/mBJ/0LsY01fPpLLEXKODPTJ9GVhwwGEK1yp6vJbXXuPxe
         v3L5F0LAcvw2KPfvGYHeZt/d28HKYVsj7Na4/u9ytKRIYjV/hQg46FMBO7dlvM//xklk
         VvwcF5fzOSTtJ3HmxC9y01EXWLbdf1oyaPZm6mR8FduS8K0yJr2s7Jnnm51LKZIsazei
         q80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948980; x=1798553780;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0bt+APEL273HoSpz92jyLXwSFYFPdRiJA4V48XpasY=;
        b=mD7raOBg1kc6xTXUuxNwQP2TovW+m3Uaji55L/cXyMRxzWiyupgvZ8Szp0iGtwezBD
         8gcl2VdNqYgiZOiWjeLwqoygmRFG/vwKMeFzxiZpWtG7ci7fWCZPE7WFmP+8vae+PcCU
         oNw+HsS0qlRjhpumD+aWILGhTfP2FArGMbZo7KF2qTuMfbVBZyyYCQADZuvdWMo0rLc/
         r696EyICOky0Ue8F4hBiiLtdApsGmV+fw729NjQwJ/BB4bYUPadQx5kkJ5usbYWrritB
         Un+47yy5ErtSFWrTYsQ/xdxa+ViOKC27LeMKc44jQDhLQg0YAcLE80dAfLlfpZjLSGC9
         WslA==
X-Forwarded-Encrypted: i=1; AL+hErGCTF8/90CLY5ByQ4rD+XRFbKbhiAStd+yxs1KMrQ11bRIItPW4S3UOzIHwaJU3/QZD40R7euF5gQcioA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHBlxWVtVpMiVW4jIs0C0qGREQGguEO25iGPK4yfam/QVpw+zHl
	uhBA8s9P2GYummTWYKS6IK80af6wcuB9+W//e1S2vmsO15k7mmmkSeThD65YAA==
X-Gm-Gg: AZFdTZeNBkboUAVzzQLxBnk0cE8z4Me/ngJWZo9niCvvt5R0G52nUxPfCbm5LaaN5f7
	maF10zg3oBZpL8Adv57BxisLavr4S3LeU63yUI0rKnWy9vPzNRIgTTE8W2y0w9EogXl1sKTrufF
	JFgBZ1OLdJuEg6N6OAaG1bw60u2G3kgvli0HBoFjJH3TqNz9masuITzT8ji0nuTjlqg8amWWyte
	psPkxOXQdoXEhsa6QdZ6kvCW/VynCzVXXhk3meBh1aHVcvdYQYM1kt3lq8JcNwAmkdr9bOgPbSq
	g7hjDqdlUilUsuUAI1ifDsCmcSAQJdpg9fYdqKYhj7BSwPlfdx7ZbFyjagrnixYbIKdK58qg8dL
	xCgrWcgO0Zm+OlOAzm5iZK6R+UcNYoiz9z99AOzf2veRBl4le4+kwJ//YPf+IUEYRBdn2DvI0lx
	7YRpnhTKH37TvY3PwUz9nt/OqpSRdPsm2ePPzwdPAJjHKEgIUjEOHDUQELekpKIXojNwJDqlq/q
	qhLbSFOo/1wu8bKh+uQwcNDDjIKFIkwPq15wCVJ5Tje3+fug/d3WyaxchfZPNDLI+rAb29n6M00
	O6OK6t3Df9zmrpsjrs+6NBpeZa2Cahk8e1wOuEqwgW1QadjUSwy+nA==
X-Received: by 2002:a17:903:230f:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f772326206mr18776985ad.34.1797948979659;
        Tue, 22 Dec 2026 06:16:19 -0800 (PST)
Received: from ehlo.thunderbird.net ([2409:40e2:11da:ad77:8000::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm70443675ad.11.2026.12.22.06.16.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:16:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:46:15 +0530
From: Sourav Nayak <nonameblank007@gmail.com>
To: Aadhavan Pazhani <advnpzn@proton.me>
CC: Chenyu Chen <chen-yu.chen@amd.com>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org, regressions@lists.linux.dev,
 Thorsten Leemhuis <linux@leemhuis.info>,
 =?ISO-8859-1?Q?Christian_K=F6nig?= <christian.koenig@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Subject: =?US-ASCII?Q?Re=3A_=5BREGRESSION=5D_drm/amd/displa?=
 =?US-ASCII?Q?y=3A_brightness_control_broken_on?=
 =?US-ASCII?Q?_BOE_0x094D_=28HP_Victus_15-fb0xx?=
 =?US-ASCII?Q?x_=288A3D=29=29=2C_since_7=2E3-rc1_=28CACP=29?=
User-Agent: Thunderbird for Android
In-Reply-To: <NVNgDjj-uKRaG7eqsbHGvHmkRFBBvsGRfd3JPmcf9peWtbptjfEjZYNwKnv5F4_Wl7Mhnj2RmkL9A8VUzGGqu7EdN5Ix36-LMS_DTruKpA0=@proton.me>
References: <12d4f7f1-3954-4403-bba0-6bb45dbcf120@gmail.com> <NVNgDjj-uKRaG7eqsbHGvHmkRFBBvsGRfd3JPmcf9peWtbptjfEjZYNwKnv5F4_Wl7Mhnj2RmkL9A8VUzGGqu7EdN5Ix36-LMS_DTruKpA0=@proton.me>
Message-ID: <3634786A-96D7-4D84-8D66-D09DDA403851@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 22 December 2026 6:07:12=E2=80=AFpm IST, Aadhavan Pazhani <advnpzn@prot=
on=2Eme> wrote:
>
>On my HP Victus 15-fb0xxx (8A3D), repeated post-boot reads of
>DPCD 0x317 consistently returned 0xd7, which has both the OLED
>and MiniLED capability bits set according to dpcd_sink_ext_caps,
>despite the panel being an LCD=2E
>
Hello Aadhavan,
I haven't checked on the returns or what it is making it do so, from my un=
derstanding it was due to the cacp being called without a fallback on our b=
oard that seems to have stale oled bit set, making it seem a oled display h=
aving aux support while we use pwm=2E

>With the existing remove_sink_ext_caps quirk applied, the panel
>is correctly identified as LCD, max_brightness changes from
>512000 to 65535, and actual_brightness reads successfully=2E
>Both the brightness keys and desktop slider work with automatic
>backlight selection=2E
Yes, your panel quirk works and seems to handle it=2E
>
>I had also tried forcing PWM using amdgpu=2Ebacklight=3D0 without
>success=2E Given that the panel reports incorrect capabilities,
>I think reusing the existing quirk, as done for BOE092A, is
>appropriate here since it also corrects the panel classification=2E
>
Agreed=2E
>
>Could you also reply to the original patch thread with your
>Tested-by tag so that it can be picked up there?
>
Sure, will do=2E

Thanks,
Sourav
