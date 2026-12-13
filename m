Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797127687;
	b=RHDgLhqZKl7RNdtDrhsJOgMGL691to/sJUh25HqGvyEgNFfxTojSG4C4E711H+tvfr5T
	 vLMAMELDFnS3z/nrMV/AOnOHDCMM721ll3rhBbKDrg27zBydbFiHzW4GhQeJETyVS6SYE
	 0IgY6gNZ3ibzs8K3b4ckPd3ZF/OYbSDVxkDnVTdrO6nSYZOrGwHymTiTYF/P7OxhBlIsi
	 jKHIPPGhs7b0KPReeCoaHqAB5cna4iUxXS2Nbxud/H20kBWIbsYj/zKqSPVFwEXGSSkg5
	 t5uZce6W+2JKXR/ieWVEves39126OYUvQvcbpJGANEctuXNDAFzUmFovvIvZOmulJNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
	b=qXr4e1ZUSVPYiPLZk6hANP0Rre7uU7N0c6u9jydc2rm47rdJWBxOqXOTCn2f1kmwWv+a
	 ygwpgtns0578zlhsjA0k+2wF9qo8BAbDS+e2i6tnync6EXQc78/HaUrIQvvM5WzJmfREu
	 mMLyy1LqGBnzgel8UJhtST3WkXOdtavbHAbAD5IKlqYlRGvHutHTvmyPH+UXBeMDhuL8V
	 m9SXek6fZzy5EqIgXND5BC5pYs8ZCLf0Ks9lT7hBX7V/JY1Wrie5azM8TSY8sP4smXmih
	 cJSWayR29lGl5wa/v7FriW0DxkzqFbehNHauxeF4y2pHYoqHt5eKhgOWy9GagY6482Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=delmaradv.com;
	spf=pass smtp.mailfrom=delmaradv.com;
	dkim=pass header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=NhjDnzEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B74D606A31A
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 02:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B74D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=delmaradv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=delmaradv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=delmaradv.com header.i=@delmaradv.com header.a=rsa-sha256 header.s=google header.b=NhjDnzEm
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b00804c30aso18845541fa.1
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 18:08:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797127685; cv=none;
        d=google.com; s=arc-20260327;
        b=K90ZB/T42przA7yavlDp65uNzvZRkryhGXex78JiwlvOnwqb7SRlFz4UgMFvMdfjgT
         /s2Z3OXW9yWDvLJwfOkg0+vgwnKKn1lAX+d6hY8yAuZAC+FfQH6QIeqE/IixafMyouEp
         VYI5AyklCySI7GubYsD8DgQm/ldtiy6IMLHQTfYnrFMusXLuco6eDCZOugXne86Eomsc
         9ElHQOnYOHAfChzQXXaFSBjZJwDEbDrUn6GymhfKghZfK3kOI1Gl1cN/Qo97eUgOzsWh
         yIwF+mqP/preVF2G0StH+ZyzfvVH6YK4ksUZfCz2nm6QYcv+3hemvH9QjmKkHy/T8jMW
         qYxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        fh=h1/PEPlHKqitoAvBcmMwT0copQw6EWZiVR5Xh35N3lc=;
        b=ZARU75UmiiX/65QCGAmZ8lZwLlpp46laNwIzSB2lTOd2iFnV6+Ry6IEnbh3qc2GeUz
         EYEqMH+G8JcQxYiJsnrmwaTizsEz+1eCXEgxeOcUTx9LCU5i+F50rGgQ8XKC2shL55RK
         Re3fsRgQZYbRmqTRpXXC8kYBzgGE+AaWmyC1eEdziRPPSLR+IMwg2Y8jQF9jR2Ir/Nop
         qpAGY1cHKLo63WY7HwZnrab9AN96gvEiYdOa/1kLr1+ofqgJL+hIdeuV4d2zhBLZrwQd
         p12ITA0i6SUDHj0WuJXhN179KtR6LyoYJ0/bpDSp/AzR7x4A+WdT3xnE6+S/vIQtPHuC
         fqbQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=delmaradv.com; s=google; t=1797127685; x=1797732485; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        b=NhjDnzEmZRhqjB4su3dZ/8of3vocDvTIh3X836BRzXhdcUnAqFvsb0e0yFmm0sBbC8
         cpkrRw5GGiVkkvIzIr33vChnI1MSkD+d6U575uKcSoYMcMC9cPV5xHo1tcL4jS3jfCtt
         VG88OisXUa3HelqzeZYx4gRLl8cPuA//ZR5pLN1eq83tIo6MPyMDgimUxBicbeE6EL++
         dcAxvHTtWkksadzVYocakiI/l0u5Jatn3aHJbLMPEmcv4c40ubYkn7N73eOgKFg+AElM
         /o4PxfH0Ocyvoy4Qp5CIbHyiwqan0NGt90drhNV/NoSGoR+eqGhs19bxOR+DRZ6i7hZ7
         xOdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127685; x=1797732485;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lob1vzY79YsPrCc26L/xf3XKUwLVj9ppLDGOPdGes+M=;
        b=ppejBpg7mgBGlf/UESYX5AZys4LYcMbMY01cNyLWVhh+gDMXpGsQe7LU8w8FVJ2Cu1
         1W4hxgoCLlluVp8XSS2hMXsSuPxb5ehuZdavviJL3w1oTCno29jtlH+NfcsgPIkymBVM
         SE2vC3ISdHlpsMV6SYoPIirfhcK/gdbUx5P2bP87be7Mjy9oL1P5lv4h0NFpvUFhSv7r
         UTlPNwUFcNkf1vqwY7r+MVmF/iIC0sZl1sgnluZ6XBTa40qM+88vv6pZFH0S4fR5hR85
         XSGV33GJ2mWTXM0qyRNqNBXWirv0KnLf7+KXGXIDarXzkQ18sFuzUWXqA/EIPeReQbn9
         +I7w==
X-Forwarded-Encrypted: i=1; AL+hErGkpLT6SB9p7hkNiWYv9mpbNfURYsABU9Vg+nlEEWR0lFmeK2jNe7PRI4KUXcGkOtpFbXKpniFn6Idksg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOmQB40mJOwKlmJY7lNqAT6/WP0aps15ug4EzhPAWM0o/B5Qj+
	TY7wP2gByXLRhKvLU1GdFfBQTubK0PNAJhXei5LCK6qaQxSxpbh6pY6U+ag8OW0b01CLeGOEmj+
	Mj98CMz7rg1FOoXPwcLuGA+BFynftxXGFSVCVvZZ7iw==
X-Gm-Gg: AZFdTZenokDPAP2l8vSk9LXpcFFW5Z+3101LRKwrsbZrhkF2PtLxiLqcBK8C7nNUuOl
	w7np+5eAquE5zEF1tRiPLbtbNJhHBE8YdCO8wIUXptmS206sQIQTrU8NI57KcFzydWP1M8rQq5O
	5o9QbkyjoDtV2z1Qq+WHCuR9Vp5XnoPtmKqy/yBjy01A7bocnsxnAAj65UPFfrWyRWbLBBW57dg
	e+1sIONJJAtS/hQaC8P44U9Whf9XDBFun/ANnTIr7fhtWmm3Dc1cz2/fIy92WLx/th95wsLwWaZ
	aUJhsU9GGXkL6A8xD6luQrhvBomLV1b+ZXX8SXtNr42QoY+sm16D1GWtkO0tXcG9BV2wdsqd5Wa
	UlDW2oNd/0pBJlXriTVB0r+a4fdgFefPqwV3uTEkCHAjvleq/xuCZcobnn55VuFK1+g90i/rDKV
	mT77a8iZND4P2Otnqx6LQhaGHp1pJ9R9ekdIMjEZi+WZukAYJmt2OozUUMoKGTvJvl28Uwtf35U
	Arwq6v5QrVGuhnH6sZ3ticAxzMVhBOUlClJFAOtrd5+jrt/wVWO7O7n3t6JCfrqeROJNm8sxcm2
	jcIE/OZkhoPzCmuYyYOWTyrH2BUjSHugbUc=
X-Received: by 2002:a05:6512:a88:b0:5c3:a4f1:2528 with SMTP id
 2adb3069b0e04-5c5128df14bmr707045e87.10.1797127685274; Sat, 12 Dec 2026
 18:08:05 -0800 (PST)
Received: from 673534119842 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 03:08:04 +0100
From: Andrew Kellogg <kellogg@delmaradv.com>
In-Reply-To: <20261028070404.1913843-3-vidya.srinivas@intel.com>
References: <20261028070404.1913843-1-vidya.srinivas@intel.com> <20261028070404.1913843-3-vidya.srinivas@intel.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 03:08:04 +0100
X-Gm-Features: Aa3M54r7YSxe-wau7mQk_V062QVgjaaENoXHU_ejelIRQTB6J40yQ-nHBcOXfJM
Message-ID: <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
To: Vidya Srinivas <vidya.srinivas@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Uma Shankar <uma.shankar@intel.com>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Charlton Lin <charlton.lin@intel.com>, 
	Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vidya,

This patch took away display modes that worked on 7.2 for at least two
owners of the Dell XPS 13 DX13260 (Wildcat Lake, board 0865D8), so I
wanted to report it here.

My setup is a 5120x1440 ultrawide on USB-C DP alt mode (2 lanes HBR3,
through a dock, DSC on). On 7.2.15 the driver joins two pipes and the
monitor runs at 144 Hz (about 1306 MHz pixel clock), 10-bit. On 7.3.6
every mode above the single-pipe limit is rejected with CLOCK_HIGH,
including 120 Hz (966.8 MHz, just over the 960 MHz single-pipe maximum),
and the desktop falls back to 60 Hz.

With only the intel_dp_has_joiner() change reverted on 7.3.6, 144 Hz
works again. I have used it daily for two weeks, including dock
reconnects, with no underruns or corruption that I have noticed. The one
oddity is a WARN in snd_hda_spdif_ctls_unassign() at boot from the DP
audio ELD update. It shows up on stock 7.2.15 with the joiner active
too, not only with the revert.

A second owner of the same model reported a similar result on a Dell
U2725QE: 3840x2160 at 120 Hz used joined pipes B and C with DSC on
7.2.15, was rejected on 7.3.6, and came back with a joiner exception
for this model:
https://github.com/omacom/omarchy-pkgs/pull/3788

The commit message says joining is not supported and points to the
documented 4K60 maximum. Could you say what goes wrong when the joiner
is used on WCL? Is it a hardware problem that some configurations will
hit (underruns, hangs, power), or is the mode just not validated? If it
is the latter, would you accept an opt-in, such as a quirk for systems
known to work or a module parameter, instead of rejecting these modes
for everyone?

Omarchy, the distribution I use, plans to carry a model-specific quirk
for now, but I would rather this got sorted out upstream.

Thanks,
Andrew Kellogg
