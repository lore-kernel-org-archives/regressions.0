Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795869449;
	b=Q9nGEkL1Bn8sup+OtZ1d9hTwTbl86Wua69wRetxfQ6eFyW3CuYC7L8Bknx+rZZc8oPef
	 AMWU1Aq5MA40jxL1o32GOur8OSv6GEdOPRDJavsBijM+v+RmtajyUQB2FPzzb4U4hbUUj
	 YqwVk19P+iGT5WUZ6PEIILwUO9oQ7nThtK7uoNjlCl1T4aGOfYHVlR5+aeCVh3r1m3Etq
	 iSsbO8OEyBoG3Z8bBgmpZcKq/8fAS1GmcI6DGOtlhS4FGFEKiVfiXCXAf4afPE+2nEpen
	 dPMs+xQQ7GvFoel2Best8o2AiXNKJSABz7x7dfo1qS3svYTskkbv1bEi5INPoPJYSZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795869449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0RO3qiD5tktHmu7hVGvHm1czmbnEy6csWv+ixUNs694=;
	b=yzRcjI6ifKrMUY+NxJEDB5D7u3nT2ZjF8ujA0S/hOm3xsnJ1CLRy4NyiHCBrqoqanA8A
	 Mhsxr6f0nh3kq2126f/1En8254Q2T+Rse6EpbHfrlr8CDTg9n/dHrz6gOEku5XRnhCJ4Q
	 vYaMI6kp7YcLWobnyDRDwbp8fcsY+Vt2Ec00rsqDZSYAibzvZPQQMD/b/8DS/LWl7kHky
	 Z4cJzTmyYN6OBDsQPa6ZWt+u5iW3fRtKxnQQbf+T8tEE4cBeXPcos2jU2v67t76anSjDQ
	 ZmUtnzDHEP0SKvSfp2jhO0towubO+rwk4QdkH0RTly4DlUEnnFmQyoLPZul+PFYjypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy+ms6Qn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C976606A31F
	for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C976606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dy+ms6Qn
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0414c1062so53565115ad.2
        for <regressions@lists.linux.dev>; Sat, 28 Nov 2026 04:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795869448; cv=none;
        d=google.com; s=arc-20260327;
        b=XfN+WMI3jQfjQztd4Zdi1EbVfAKokT1AIno31JNSKq4HooOlJBlfRshvVlQ96ujXlu
         bTMJ3g+0s+8649ks72nPFrUCle4GVrUm/PdLwxECXNkWuR62KXicsQpVCIjpUmp9BuXg
         j0fE5Vr2qrbQOVNzuhAm0Z9Jzy9e9E9xni+mZ7RwTQc0z1nSunNKRop+D9qUTXvqHTNo
         Uk0+9OU13zqB/sdPYZ9FkN/gtaarI6BAxjAQGoFdlHwN+KXP0SkS2cwBNJ9Nnw631cOQ
         YsRdDYP/Siy9osFxg/h0vYp4ngv8vy0e+WOCQNwfv+Ne+lc7+E34HSoHyPfsgkF/4dIB
         7d0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0RO3qiD5tktHmu7hVGvHm1czmbnEy6csWv+ixUNs694=;
        fh=Sp/v2bZciuIZCff/qjnF13oRSieyVAFOmJsxOP+OvXw=;
        b=O2WsrDNi7k3rkZO2ee+Iy0kW1TjHVT2sg8+TwEeaz16ekYLyJVithYJ4bF04nuetVQ
         xRDCVCx3JUUM610Qu0txR3nXD/9QUJrVo5A/zRdXmend0d3lMUNNUcEjcOmGksAc7Zcq
         YzyZMnaiuOpmc3pe35PTJqbTEnsnF8n5J7LBBon63cmGgzDY4fG2kxuwY9AGlWJabzLz
         V+QB7AbAAOBrHczzL+2VO+mE/cxSN97G2j+XrAVzgsJSfus2i6EybMn0drYuOw7gCbMI
         p7A+YItVGXA9fmKfc6jG6VLekejVTgdVpBEgeZLdbmSeAqyhlGRk941xE6xkFKQedGuC
         BMLw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795869448; x=1796474248; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RO3qiD5tktHmu7hVGvHm1czmbnEy6csWv+ixUNs694=;
        b=dy+ms6QnLubt3PRcQCNeUPVgGnB52GxQ8FpIHh3SymlWFgzCfuf2QVoYFx4By0+j+i
         MloKWKUlihgstZ8+iuSOu92Y5fb383Io5f/bAJ5iNGGnv4CiLdiF7wh+bEYGPcB3zdSE
         cEmfRxYYZjNnkx1ig3ahLoAkgRp904rbQjxxSimBOIIn0hM/QH0qQvohGCVbC10lpeQf
         6aq2T26YEjKrldX6iO/FAgrAlWBPV438NMjJoIa8Rpu9bI68A1YGB5fxPUMdE5MB80oC
         eXQny+9+2MmYss4A65pQw1hv/5v/FRIcldrb6bJf1ZdUPbRy/5JIbV2LQ18oJpa5zawc
         7keA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795869448; x=1796474248;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0RO3qiD5tktHmu7hVGvHm1czmbnEy6csWv+ixUNs694=;
        b=iY+7irHLDJE1hraa8A7EtNk2eMTmUvxsDcPGx51M8gdIg7i786EPgRJGMbSpAr1eY2
         lPCH9OAlV9A/FqYCwFlOBZ0d/AZMxJDgo/rn8MtxujJUvWE1Ca1sgDA80JML48lYPM/a
         5wR+OEIWPQBsAdJCGPFpn9HgcY/LD3KaGn7PLScv6cR5fkkuMp3agyyAizn2iQNaqf+T
         5hFXj4MEPCquZTglKFeixWQdv+n26aavBKSFXsfBk4SSANTNqoXtnjxeINw5UYeJD/rL
         zZhYtxqEtb16RGb6HzLQ/zaFiZ7kDSTaJ1PqaKBSDAr9bYSCSeIZ+t9gzFkUawLKxwfi
         6ymA==
X-Forwarded-Encrypted: i=1; AL+hErF55iH4NUEhovafnahHMpp2SQ1i/B/1PLzqmoh9rb8yA21w7r+Cv9XP+7IwuVsIO6WGXXOrTQBRQwD37g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Or1FPLW5PwgTZ5O23exvez8iZ6bl0QqPZW0A29UH67mYELEQ0
	nmtyFNW9O5og5bQNo8I8TQKzDVokhZBpnCpsABaVCQQcI+t+F/OM7baXMnW7DZZJtZsdAlOtxPN
	57XRFR/JbKt9mIATgtyD9yvFMjUoep6w=
X-Gm-Gg: AZFdTZeceaqSm0wH1mc0cnvFYwZ3X5Hf7yNcVHabW8PKR0E96c6gPMZjYdF7b/sLw+W
	gEY9BiCSkINGPLPQ+dRJZzo96742N1cPzPSjj/Dp5gsx3n5HqdSrAi0VeDwTcb26X74gsO5yjui
	IfdfdHspOQ6MKh8p68viz97EI7IlKfG0sjCQAerF1MmTWxq/ps+Vf50KY/5oz6XQwdodPQKvKzJ
	AQy2K6ZRgwlFZ2T/XyDrF6DkNgsz4GgvJnQajgfpGBPV9qLjP+cRl7qmrclq06fOGjET1qnXteW
	PxrpUBYA6S1iWtd2RwCxQwDBvu7ghUrUfzBKmThHxmj0oPy+yhgok46RF5e9ZQQWk0nP8f/L1Go
	tRByCwkRYmjs9gBba4CdeIOke0yZdlo93amgnmcs7tfh/95d9r2WrYJkEe1HY663iRyU=
X-Received: by 2002:a17:902:db06:b0:2ef:efaa:17ae with SMTP id
 d9443c01a7336-2f03f1bacacmr250134215ad.71.1795869448227; Sat, 28 Nov 2026
 04:37:28 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
 <20261125203211.76029bf0.michal.pecio@gmail.com> <CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
 <20261128064331.7324a947.michal.pecio@gmail.com>
In-Reply-To: <20261128064331.7324a947.michal.pecio@gmail.com>
From: Flavio Giacchetti <flv.giacchetti@gmail.com>
Date: Sat, 28 Nov 2026 13:37:17 +0100
X-Gm-Features: Aa3M54o2QT3QJIXfLvvkR3OOeoo-XJZUArKHTXl-P5Eh7Uw_Rs9h21sTLV6aurw
Message-ID: <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: michal.pecio@gmail.com
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, 
	regressions@lists.linux.dev, regressions@leemhuis.info, oneukum@suse.com, 
	tiwai@suse.com, perex@perex.cz
Content-Type: text/plain; charset="UTF-8"

Hi Michal,

I checked the historical kernel logs for both questions. The same X3
(041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
interface 1 on these Fedora kernels:

  7.2.15-200.fc44: 4 boots
  7.3.3-200.fc44: 10 boots
  7.3.3-300.fc45: 6 boots

I found no disconnect or re-enumeration of the X3 in those boot logs,
and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
high-speed comparison. I have not yet reproduced the failure on an
upstream build or identified the first bad commit.

In the meantime, would you and the ALSA maintainers consider a quirk in
snd-usb-audio limited to 041e:3264? The setting I have been using is:

  options snd_usb_audio
quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;

On Fedora 7.3.4, skip_clock_selector alone restored ALSA registration on
two consecutive high-speed hot-plugs with cdc_acm still bound. The X3
has one input on each of its three clock selectors. In the failing
traces, control requests stopped completing shortly after ALSA rewrote
the single-input selector 0x22. Adding skip_iface_setup also restored
32-bit playback at 96 and 192 kHz on 7.3.4, verified in ALSA hw_params
during playback.

With both flags, the X3 also registered at 480 Mb/s and plays normally
on my current Fedora 7.3.6 boot. The current playback endpoint
advertises only 48 kHz, including for S32_LE, so I cannot confirm the
96/192 kHz result on this boot. The flags address the probe failure on
this unit. Whether it shares a cause with the xHCI warning is still
open.

Would it be useful to start with a device-specific skip_clock_selector
patch, with skip_iface_setup considered separately once I can compare
the rate tables on upstream builds? I can collect more traces or test
a patch on this hardware. You can reach me directly at this address.

Thanks,
Flavio



On Sat, 28 Nov 2026 06:43:31 +0100, Michal Pecio <michal.pecio@gmail.com> wrote:
> On Thu, 26 Nov 2026 00:17:40 +0100, Flavio Giacchetti wrote:
> > Yes. The earlier Fedora 7.3.3-300.fc45 logs show the X3 enumerating
> > at high speed and cdc_acm binding to interface 1 as ttyACM0 without
> > the rate-query errors. Audio worked.
>
> I suggest investigating which change in 7.3.4 broke it. And try
> upstream releases if possible, becauase no one here konws what code
> actually goes into some downstream kernel.
>
> If you got kernel sources from a distro git repository, it probably
> still contains tags like v7.3.3, v7.3.4 or v7.4-rc4 created by Greg
> K-H and Linus, so simply use them.
>
> > The failure also reproduced with Fedora 7.3.5-300.fc45 and its stock
> > USB and ALSA drivers, with a different known-good cable. At 480 Mb/s,
> > the X3 disconnected and re-enumerated, then failed to answer USB audio
> > sample-rate and mixer requests. On 7.3.4 the same high-speed failure
> > also occurred with my experimental cdc-acm module loaded and the ACM
> > interface unbound. Please disregard my IGNORE_DEVICE RFC as a fix.
> >
> > On the failing 7.3.5 run, the USB hub worker was blocked in
> > usb_start_wait_urb -> usb_control_msg -> usb_get_string, called from
> > get_term_name during snd_usb_create_mixer. A 30-second usbmon trace
> > showed repeated endpoint-0 GET_DESCRIPTOR (string) and class
> > control requests. For several requests, the next completion came
> > about 5.12 s later with status -2 and zero bytes, consistent with
> > cancellation after the timeout. In a separate 7.3.4 run, the Intel
> > xHCI driver logged two "Event dma ... not part of TD" messages at
> > disconnect.
>
> You should *never* be seeing this message, that's a bug. May or may not
> be related to other issues, hard to tell with the information at hand.
>
> My best guess is that some innocent change in cdc-acm (or elsewhere?)
> triggers a bug either in your device or in xhci-hcd, possibly related
> to the whole disconnection SNAFU in v7.3. (Some of that should be fixed
> in 7.4-rc4, not sure if 7.3 series backported it yet).
>
> Did the device disconnect and reconnect on 7.3.3, by the way?
>
> Did you use 7.2.x or earlier with this HW, any difference vs 7.3.3?
>
> > I have not isolated a bad kernel commit or reproduced the issue on
> > upstream mainline.
>
> Officially, kernel.org only takess report of upstream kernel bugs.
> People will often make exceptions when the bug's cause is clear and
> reasonably believed to exist in upstream too, but this doesn't seem
> to be one of those cases.
>
> Regards,
> Michal
