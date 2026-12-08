Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763466;
	b=hzVxgw2AE9fhlb+JvOGF2tO5YytxYMtVpOyO53FXs+b/6OftSsU76X8AeYjp8hO9OgwC
	 JIGQq7bhuTBQOj5teqakRkY3twWMCym63GOzAUdFZaniD1LFZS7deF+CBI41hisDMXxZ7
	 kUTO6ROkC+21ksavZ8kAfDLWs4Ht+K8KlSCI1ffiRwuzfOYEq7KbfDdyYaw/oKTpZVNz0
	 4AttbBa9vJM/9AaaviHwsXxiMikqtRhPSIKJ3oGmlqHALw6YhXDifHzBo0TO6xuBKNuJI
	 vDpxW0a+SG41OEi3sMe6f2+8lrJCrOIcHk/hYyijP8cFBQ3+IKDjB9tovxPtux+BAkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
	b=f+JZAqSpQyuy5yMrtyseKO1ve9c4sl37a7lfoUaZXZnEZI5ngZn46QNE0CAJY8wtYUmu
	 XDhupm8Q8s+nhL78CqZ2QDaQWF+TExyQJx15RRVnmrhxA+GiBG3QheMJlT5Zm11EVo+Ch
	 kEja8sUMxrvqnymwVdFCUszJ3skSoWQsnQu3Xb8z/qY9wUJhleT1I8iTGLzFSjUiLAsDh
	 12XnH9Zp2RZUjBORbS4cSegO/LgEN5jyn+h639s7H57RdolP76YfEJCcNrsyLRzVpRFVa
	 tePLR7p4AhuYtiOJFc+CmzEKdhmcRKftqdobAlSkk4tfzDQSscnLM8dEYCAxWdRv46w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB1YLpBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B182606A31D
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 20:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B182606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB1YLpBV
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c530a7692bcso8323566b.2
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 12:57:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763464; cv=none;
        d=google.com; s=arc-20260327;
        b=JwVuZn3uOTfFdnjCVvZ9WK+H6Q84T4FnRxdUu8F68xGfuwqlV1NTvP/xMBnJNxM8wc
         2XdPfiOeJRSNbklPsMnHMDXOxCdWjxxFjmjMzStrG6l8kRFDmj0cVboO9k+fbUjEGugY
         LEDc5BBRPACYAfv7w+cfhvmFKgqTEGZHlx1vlbg8tYyuAYlYLnKQtY4pv1K1fwuVt9Nn
         5fB4f29LxQ//Fx8K5hxKSxEQBqqjBvc+zbD8w0VWiXMrdKmaKwmSaSoGM65LKSukZH2X
         3goi12Qogrlwb9O+zQ4K69Xcb68oN5JCVWx5/aTcppyP6jNrYIHWwoRfoL/8SyK4F+g3
         2MEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        fh=ZF447Rjvre+JVkaduemL8WIMdYyJ8VbKXdUVhgoAoDo=;
        b=fyFSU/BHWuIhIRGdYrGt4jpagdT4MLNmSkOHyoW8avW3hjmJXQaGrmTiiyObMg1yQ6
         RgT+UA8oiyiOZTfy5ixQTdx2A209xfdfM61pVwRB6SbdXjk399PNScE9PAzt3GXEsnss
         fxqiKEGSnMFzjaQG2BJn4s1EfaQOWaKZzbSSqYEJFftf555RHwtX/1jkfuKaV6weZTka
         zbPmD12B3xAQgAIKudG44KUt/JMTBHqs8mIPoCeBYwTnAXeLOICGVWVonDZtpZXERiQF
         OlCzbuCK50Q5Go7q8YXIibJ297kt/oDVoTh65eEgaEMSIs5Njo7Dh+4CKNaOQWTvhyTj
         lKNA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763464; x=1797368264; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        b=lB1YLpBVylIE42557DfHytFf3VGA+IVBk7eZQGRlvIyd2XBcPvnPD9aYQ7ZhEAOvjB
         rtwguPF3aBUdeLGOWmMJR3fH3igbZiI3G6C4PRQYG0OxTO/sJw2JiMlcHJqGGM9dRthg
         LP2XoYwUkb56iq6lzkKUeMLPbRvGQlsxnrHaANoBmDhQ9ANM6uTo1sqt+3tvO+JSYprP
         QHet77kWVCN0U8oAHd8Hz5xlIF+TL2HXl1TfpR3x4t82Vy4r7eDkB2fOfkWcFjwNs+wT
         7j3mBfs0DEeCT7YFzioKp7mTMfxe+WkdlYcES1i9zvP1Z/COfszQPkLyeCvCXt3OPdNE
         dVPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763464; x=1797368264;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uNZE5FTR6QRtluxOcNdByjC6daWzpnnxRn/9UumnHwE=;
        b=m+8A1K9cDnaxbB8nsPPaT7Q232U82t6UPkSWcGttGa6piuqQUemZBquKqLGP8q5iA/
         EesxkNmW/eEaMbSRwW9uOzMlv7hgjOeYPDsBI0mwbs0cGq2vmJRtaRUomrfWOC21413h
         cRj2WVLCto79RLQ2I6CSD/+v0Kg8NXS4CC2DOMZSqVa2xTyEPHtWKv6XAAFo/wg0wt5d
         8/x368QfuxcgmhfWZtwrnfJSsmQgjM8VG9yHJ5mV4WtwJlmhCD/W1QYg5q2dtKIeDbsd
         4ZxARTN8+ksDnNil2yyXVDIX21ibYK7osXD8CrwQ6CK/Dns1ZwAxZCGnw0H80EbI75Bt
         romA==
X-Forwarded-Encrypted: i=1; AL+hErFTM+kYxVxunCX7TBCRQCjPmR2OLYUU271S/u5ctvFlzi8G68MQ1IXVhceswrLuPkFw+78LxUy+rD4RVw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Wk3Zz5n4XP0ztW0giRR74gleFswa5imzqQPsp/jYdvqPlNFaA
	XPzzvP4QwJbHRcETL4tJXhBniFdE+PTKCGFf1adJ1GQCx8P4OMoAyBj4hQfxa+SImLqyoJB499d
	/kNDNxUUKKAGPSrJPAQ0JeJTyyjXVclM=
X-Gm-Gg: AZFdTZdgaMr6D35f6uBbQe7Tbe/9/FL/Im6500vhBmmyCNPFsTW+1uKBwY8Zfi/IdU3
	kXWhETArapXUi3jhamcq0LosMp+uQEF/CuC3ZfmZehgekZFXwkp9QIdm64uZ0NnW2FB9fvmbWhA
	nzYSupQZ7DeQTgrZSLZuvYkxTjmlkwe67OFN3eFpVYrEuLZPyXmuF9cKME0+6g02a7KTOCNzh9X
	UwrxCHPrkXZL4rDKLri05FrEJp6Ow9HucCE881moIqMF/9V8NNzOv5KlAkv+135XnL2V+x3Zvz5
	+9O07TPTPySYCCja5UJ46JAnHM/4SzLI+v2THXs45bjKyCphEra3ToFemF0oB5A+D7bwTbw/Drb
	cAWGXLSdj5TWEbpDqmfWSKfQdKFQ8aDTHKLf9BVZhvnZ7fQJhxk6MWFyZZbz3JFw+VXmEVlqc0Q
	MyQJT+4Mev889MOBbGWANWYTSr0edbjnJMhqFAUyeNW8RWNvTHJxi+gql0CJQ2GQ==
X-Received: by 2002:a17:906:9f8e:b0:c55:84b3:c731 with SMTP id
 a640c23a62f3a-c5595f7b18bmr55799666b.17.1796763463872; Tue, 08 Dec 2026
 12:57:43 -0800 (PST)
Received: from 313336824172 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 12:57:43 -0800
In-Reply-To: <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info> <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info> <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com>
 <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com> <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com>
 <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Radhey Kalra <radheykalra901@gmail.com>
Date: Tue, 8 Dec 2026 12:57:43 -0800
X-Gm-Features: Aa3M54rwujBImpksuEn5PwKnBeWPZQD9m0FDTYXP-48carRHsa3kgXSoakaxuFM
Message-ID: <CAJ5VyXKg=pxR=vDPZJhPMpTmZY47ec8tD+_4=Ku3XyZ7vqVneA@mail.gmail.com>
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
To: nonameblank007@gmail.com, alex22_7@hotmail.com, regressions@leemhuis.info, 
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 01:23:24 +0530, Sourav Nayak wrote:
> Could you and Radhey test this change on your setups and confirm if
> it preserves the existing profile across module load?

Tested, and moving thermal_profile_setup() before hp_wmi_hwmon_init()
preserves the profile on my 8A3D.

Setup: Victus 15-fb0xxx (8A3D), BIOS F.22, Ryzen 5 5600H,
7.3.8 (CachyOS), AC only (no battery). Built v7.3.8 hp-wmi.c
out-of-tree with v4 1/2, v4 2/2, and the 2026-10-25 power-limit
patch, loaded via rmmod/insmod. power-profiles-daemon was stopped
and TLP is not in use.

For each row I set the profile via platform_profile, reloaded the
module, and read platform_profile and EC 0x95 two seconds after load.
Each row was run for two loads; both loads gave the same result:

  Before load          without reorder      with reorder
  performance (0x01)   low-power (0x03)     performance (0x01)
  balanced    (0x00)   low-power (0x03)     balanced    (0x00)
  low-power   (0x03)   low-power (0x03)     low-power   (0x03)

For comparison, unpatched v7.3.8 logs "Unknown EC layout for board
8A3D. Thermal profile readback will be disabled" and sets 0x95 to
0x00 on load, even from performance (0x01).

Suspend/resume was not tested. For the reordered patch in v5:

Tested-by: Radhey Kalra <radheykalra901@gmail.com>

Thanks,
Radhey
