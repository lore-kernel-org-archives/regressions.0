Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798327859;
	b=ZIdBISAITktuVVnVJlEMTNiI3sCiR6P29gX4F81C7cvCGvRNDSJBzXVnwnJq+ubtnuoN
	 us5o0Or/kRyk71K5uQMYL0qrqRO6BC+lM6AftQgo7gf11BFHuGrqbQddlyiWrJL7rYU0r
	 DfOYQoDgLAvmdnK2+dx38AdPIimhwcWAsWt5L27/K11VxXvC0anuwRt8KVeMmtesskT2N
	 mgLeEs2WMJ+5dsPvGdBhNv6igT1oYeoHnnZXi8eeaHv6xhq5IVgbhvo2IgNzd/urw6B8U
	 KqoGNO2hofhs42eN6z7tqJ65zF9vNW6AF92BID2wizObFefz5Z1kUBptp5B96JuuUGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798327859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
	b=Fd7nZUV8YhEhmtpXXO72vStb7t6lmUuXhl0aXq2EwC3o2U4JkNzyDMmhTJFPaN8R0avm
	 qmHW931FzWkVyKrzuqvZxDyE4tuLF8dq2nls0rhxxBSNxmsBiHVliWAUZAyUcu67356sc
	 hw53shQdZDFnQDAEL3emC3QUElff7jRU2r1qDtm0wR0Z93azDg9i5BsKyjGD/M2ClpQBn
	 +fwMCvd2Vahvpz0WQEYA9GMXGIYH+txy4NqQU73dOAsJM4TZqsvpGgq4yAAJ5rMEkr6oN
	 1KqehmtBLT3Df8eyb13XwowB/vu8H4VGXhyBGrntPFeXkAMOe4CovhpLNWHc45ddeiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuMj0OFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E4B606A31F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 23:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuMj0OFv
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so35629157b3.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 15:30:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798327857; cv=none;
        d=google.com; s=arc-20260327;
        b=REKEfzOLvbJImOtC+I4W+SZMmUSRuT5pFLa0urcdrWqdLsD9Cc8FIXGClttnMk1wJ8
         FmULysv5s2IZzldZUjJVaytfXo57g9D6HWQs28VTG9k93GuFHwtQa6fntQhxbe6/UoVu
         DtpcH1RrueyV2lGBQA4lWwd4Lmdn4k1/7xcAxswHan8pET+kiZlDVwX0Rji1ILu/0OPq
         5pyjugf7sr7LXADgr+RdKvBEcVOhXQflLe9a9dfO/a83wReTdXt14jtwfXe2IDsVDbp8
         OeJmeOo2KWKJpOasomhK+F+GDQGFpCsbWT3luHuJPKmMkfssrgNkCEDK2MGeWqPNQKrT
         9Bhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        fh=Ma9aMGk2UDuqaFU9pjzvytTW4t/Ha1Asl5A/fsyXfWs=;
        b=GfT4lBOujr0KN3v38OYm8sM1RBTNRm2ub8rluj4Fm1bRN02tlQeLLLbDemzWzAAt42
         py4YT3dehEcapbpH+z5i/Ivq/uIijOK9DqxrSi79RbKBFTNWxgHUdx6PEoGCdM8JbnZe
         ZYDsWKCLFicYCzYYpsKtpRxIMBk1Db7gX4vp47LHJUZ9+9xUzP41E+UUCJ0+a+QH/EFx
         ktg0LKz9mX4EnPJ06kGvRSW1BHhjlCFSgrLLrB8cG2MysTVoYxEe9mijdOMFV3NdKONO
         6znyYy5x/0I3tauN6tY8FTvcA4QPTuePpZdKQxjC4ofMos74fFDpI2S9ZMdcgqy/uFsC
         VaqQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798327857; x=1798932657; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=wuMj0OFvmXKNjQCjZOU7eASVRmgb3mfp68gwfQJBdTYApwJ6ttQZv5Te3V0W7ctHNz
         7gaTYxeDJMLU0GWABolB+vbCFQTGAzgL0OwPSN93JfRHsnBBLG1txqao0IFemO+x6cTG
         ru4SoZlOgB3QHg7Pm+BxLo6aYCAlSGlPeGWg8HhqtbuanMQED51DutZJs4pie4psgdFs
         fkoTkRhglpQGwwiDExMCcPDHsSIO0ZBGO9Pe0Ksd5oCMEbgKKWJ3LrhcRsJD3U75BV10
         6tpQZcsfWoxayk6Vx3T83UxK8VZt9/ambrgL528P0ZkHtpx0m+iOOq7jUidyjF95fE9s
         SO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798327857; x=1798932657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJZjy/26sJqFzkXRewi0N0R2OA1LbLel/zhRDFXmYWE=;
        b=RCM/EcdEW+ayQFKpNI+HffAbq5ralbjielGvqbX/MqIaxUyBs86vl6t1WchXzv12pM
         DpyIM8pN1oGc/3+Qoh9NMZDBHUsfHc/U9U2CvvL0y52vguiQhNlZQCfWE5FzjamsDtyo
         zQLI8fw0TLPvb/7mn2VCsPO/LBSuY/wjkWhPs2fnGM+TMiBZD5MFNZbHGvcquJft+Z/B
         s/1FwoQ5y9IH1ZjQgdPWS9Iyg7dsFDxeEWmP3FP2YJnDDHCQg3hYl5DNLmiueKsH4258
         SAZVkzBifMo2dJnrCWm8EOO0S7T0C+5of1O+vvEaIyLcl2dSjMOlsnr9ThkI8UTvOn84
         3yjw==
X-Forwarded-Encrypted: i=1; AL+hErGnxPTst/pKQF93tItdc4+h5pZHwzW/GQAfpBfjqtfU4r6KHno/1QD36/dXRrwwubuY8kQdblam3/cNuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqJK8UQSC+qvCNUicMi34Lunl3yBercqDqoMiF6YOhIb/oqyGD
	uawe+q4KT8m/aNYiok5LJ8M+dHlgk4HNVgRCz6vSerU0wSPiro9I03KNcTQsoKYZo/nDGVG4Pac
	+V417vqpbNT0A+0giCd864SkMZXTiInY=
X-Gm-Gg: AZFdTZc5w8flF4xHrG/RGmZgdrocu2X9H+C7iLot5hKgcfxl3r9I+LG463O8MVJLktE
	i63dGXdz/f5wNB0JP1z15u9bC5mT/sH2a40n14U2I1bPiJIAsJPXEYaIFooNVGLXpxh/DQiGzV9
	EBHTXKIX+C4jhlg99wU/JRUm9Jf6ZeOxLxNvdA9fyAPbAS1VsBct7iKJrUrZyCCn9OQz6DHHMjg
	uzCyUT44sAs2yHcLINjQjvg4xfiheiqVWn6JB1ZAs0KJnsI04fl+wZBOtl0hJfzjZq1csXS5X8s
	9Ugv8QHkWKP0oY9gpbEgCJFb0SNQVDqbxo1YHFJwf6Dpx3wFdDll3V73sA1J8O6EFXQhSuOoIYm
	BvhqHw3LIxDOnhUUX5CxwtmtORx09DgfEHthdyC8H8G3HyH0v3SAP7fkmIWEYra6b4Sz5w7fFBP
	GDTwMfWr0b1sSYg/JXzx33Iiu5gzSI+BeWOaOnqBA4sSXCu59trumWRh/zwNyIBVhrmMl96Q==
X-Received: by 2002:a05:690c:3588:b0:8b9:3d8e:18fb with SMTP id
 00721157ae682-8b93d8e1aedmr21072017b3.47.1798327857053; Sat, 26 Dec 2026
 15:30:57 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Sun, 27 Dec 2026 01:30:45 +0200
X-Gm-Features: Aa3M54q3aMypW1C5FZU_5k2PyBZ_ySAHuWvC5b-oODrbQOme82gnxUwFPeTFqHM
Message-ID: <CA+zHp_aX1-z744wLd+6j7Rx2arAAy-SHN-M5KxVUZDf=+MMArg@mail.gmail.com>
Subject: Re: [PATCH 0/4] Input: synaptics-rmi4 - F01 doze and suspend fixes
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, lovekeshsolanki00@gmail.com, 
	=?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	Benjamin Tissoires <bentiss@kernel.org>, Andrew Duggan <aduggan@synaptics.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.

The full series works here too.

I applied all four patches to 7.3.9 with nothing else changed, loaded
the driver 8 times and tapped six times on each load. All 8 loads were
good and all 48 taps registered as clicks. The TrackPoint setup was fast
every time (about 0.16 s), and there were no new kernel messages.

3 of the 48 taps were only a single frame long, against none of 48 in
the same test with patch 1 alone. My taps were a bit shorter overall
this time, so I think that's just me. On bad loads, some taps don't
register at all, and that didn't happen here.

What this covers on this laptop:

  patch 1    tested, now 20 of 20 loads good with it, counting the 12
             from my last mail
  patch 2    not tested beyond loading the driver: suspend doesn't work
             reliably on this machine, so I can't test it properly
  patch 3    not used here (no device tree)
  patch 4    tested, in these 8 loads

So for patch 4, please add:

Tested-by: Naor Livne <naorlivne@gmail.com>

As before, an AI assistant (Claude) helped with the test scripts and
analysis. I have manually reviewed all of the AI's work.

Appreciate the quick turnaround,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=90=D7=
=B3, 27 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-1:06 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> This series fixes a missed-tap regression on ThinkPad T490 (LEN205b,
> TM3471-010) over RMI4/SMBus where writing 0 back to the F01 doze
> holdoff register overwrites firmware-internal holdoff state, along with
> related F01 suspend, DT property parsing, and doze configuration issues
> spotted while looking into it.
>
> Patch 1 is the minimal fix intended for stable and for-linus. The
> follow-up patches are intended for next: keeping cached ctrl0 unchanged
> across suspend so SMBus/HID resume does not write sleep mode during
> reset, fixing syna,doze-holdoff-ms scaling and u8 clamping in OF probe,
> and leaving unmodified F01 doze defaults untouched instead of reading
> and rewriting them.
>
> Naor, if you have time, I would appreciate it if you could give the
> full series a spin on your T490 as well.
>
> Thanks.
>
> Dmitry Torokhov (4):
>   Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
>   Input: synaptics-rmi4 - keep F01 ctrl0 unchanged across suspend
>   Input: synaptics-rmi4 - fix F01 DT doze_holdoff scaling and clamping
>   Input: synaptics-rmi4 - only write configured F01 doze parameters
>
>  drivers/input/rmi4/rmi_f01.c | 152 ++++++++++++-------------------------=
------
>  1 file changed, 43 insertions(+), 109 deletions(-)
>
> --
> 2.98.0.rc2.307.g244b56dba8-goog
>
