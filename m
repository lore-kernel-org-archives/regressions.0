Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145243;
	b=mYCXKzVBCnNSUVNvAqU7ohdhq9mUMYlVuJhHq0tNdMMJKyRHHY75VhbIbkOuv6kM+aL2
	 OG/b/2XQi+RcWnkfdSHsF3TYQh0oktcVIAS66gHhbw+BC+V5GPVKBj6GFNva0hLot0Avf
	 AL57cImpqqYPXgE+o3j3h6Zo56FX07Mle7vdj8QkxPMG7pvzgph0eUHL6glzQxptk7MVD
	 EYOsvojuuGRor8YPYDn2hhrfCseQj6Xu3RcTnnyW2KtutvjuWD2wGsCb7iPF0pE3jTCl8
	 jqoSS7lCNjW2KDYyFHOip3Ubl20AVQ2UFkxS8Iw7ysu94Wq45nXZBZd0pIET0RSsltQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
	b=o46CVIn+4Pcp3Y3gWabWJRTVZaya9FuCQQyxqWRe5LSBXebNByGjYD4n0nD1zlIeTQIC
	 VCNV6Us/h5JVjCIomh7zjV2Jv5msWlnuq2q/1v0rkMd3SRit9Yo/C+00UAO5I5s2HrZQr
	 hPV7CshiNGxh56el37aSKwHSCn3E5F1zoRM1pjb+lZUpRiURcyWU375/r8Z2QXYN6y9Mb
	 94mXKY6m/Xi1/gS0n1gyEsjWN9eEFMiikQgNfTbH4gpXk05WGxQ6ODl/wyhNveWJb80kW
	 gAe11lV164QIK2AHOsryuNfq1VpOurFsM6hCr6BXYun8CuX1+MT51jpAUEyT8bZpS1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Zp4SPA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2A1606A320
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0Zp4SPA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0918f9e6cso40447185ad.1
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 09:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145242; cv=none;
        d=google.com; s=arc-20260327;
        b=W9aTxjOG842gVNzfbTipYmH1MiWUmt/4W1oJK4Ijj10JDDDTTHuBMu51OBFQfYGHnC
         bBHvLBNFyQNr7qekD8/5KhPn0ls8otlOWsRkZyRTb+UZWLBKtC/5ZIa3H3vTyskkZhRE
         fjFW6vgZw1xKSjo1LDfh9YOjbGyRerf4Zuzp+ovRmaFUwO51GMr4tbbM+a8hnzZk6EUB
         BqRkp2q5/NftcWw5YkJs9JN7hDXZyotTMkfFZ83mAUBoeQtLQC9dF4lxsOBRt80qXNwN
         UCR+ysfMFAoPASbIr8WXymo+VGVZX2d6vMhvCtwdB7UB0s25ppCWJgu9yWn4GJiWXNwA
         oh5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        fh=180seQstp6NKGLRNgoiUeAiDnYugbX+ZkUf0aVyUQDE=;
        b=buxniK84cmR8BrhCCsirwfMUzeoG9VqrV3+XXxHhcLocUaYmg3fA9swmcKwiOfB58O
         o3ASZ1dY1oRmEOa55k6wIdMuonWCJutPkHJTvM1P7XUkfUla0l64kH7YgtjG/bpKYO1p
         p5GBUmr98LW753XNn1i4FtlizRKjsMR6gMe832ExLLG55VIjz1kLPmlOs3XbysEBfT8V
         l/kZY0rdQdxktOQBDNm95dYTkPLp+EwYEruGtgA/RRlvsjNbhXxFOKPAYZx8Fn7vUD+j
         stqSdgAY0zC9N/1xcL89pv6ZCyLjLvuiIGUBEawc+bfgh1Fo1qk8gXzYzXcrDOLzqwO/
         q/Ug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145242; x=1796750042; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=v0Zp4SPAGrce/hkRvLMNuIv2tn+qYca1zVa+zob+ASauWPWUuqaYKRQr38HSwxr9Km
         X0A4QIJZGaU8kTVJb0ctSHnDWGEBm6a8Ihfooy5dTh1xS1NPdq1WlZXuZ4ocaEOQiDP9
         HY/dsti1xbnk1He9nNMimYXLKWU+/PCVWL0kQYG4KULPMONGGPJ17ImxjgI1XN+kC9Rk
         /oZhbr+i/EAvy/xBUTr62tRMKaLck/adP13NOF3cQNY5S5/FwqjH+sZIo23HcvLGRaqF
         28uaaD0NK1STp/B0lmoDMY/hqpS3q2aZ7GffXonAsOMyq6ae7/txbQpJ+6JT0GbOOXZn
         JTig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145242; x=1796750042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=D7lbMQpIjIDtezbgNCEEGxKMYE5caZqleA8iE7I4pa5ZmZLmvPKQ0kOA3slgWPpQN+
         Fs3qUJgw9q9UBFLYXBZWsxqzSbG3lxCQCfhmBAyE9z7VuBBDGQttVm9UFQmcr8YkDbqQ
         w8Hctc9KzTk4d9Cc2Z5/k14YWZO0ORdZEno9635CVOCLjuQN3zAe+jxWJveRa2rXfEHM
         xWvJ6SRIvldVwcbXHXG6xcrBl8Oj3sLrkl0FjILRUW+hx3wqq622txe75fyARdEe5RW/
         cqU1MSASYOp/Osl/BoKDReZTWtUbeGhUDIULMWGc+4Hut7H9WP6BlOWX0iUNnRA7gO0r
         UDig==
X-Forwarded-Encrypted: i=1; AL+hErFdcghXdN5Kh1dOW1uAsojBVGQuOKE+FeXwmp5nWjDvfo1jNXIdKMrPNMqNHkDySxnSewXX0Zh6xuEeng==@lists.linux.dev
X-Gm-Message-State: APuU4Z+v2/ZOKXXgVHP5A/1RbLR2XHT1k6auisIAKLX9KQ2Q6KUBgjTd
	c7YOwybKgbhxpvdpbnzjPGsSvBmEqEbmgp5laAJXg/lXLzOY7DmVYpSLsWEYqs82vlGASyI8po+
	ICLtuyEYJ0xrFVXT4/rN2Gfrnfa+TLlM=
X-Gm-Gg: AZFdTZcpZOSjoPcvz2uFqvEZgVQfmbXi3SRk4a/D+LBOyGsQo9e5/F8y02bBkD5VPRV
	4Os2SUnbHftHkZrUC4wbgQDhuqYqAQXzluTqzlNWSiWVKWyRMpLnuHn+XWeR8oHdrMz8Vi8t+Ee
	+oNP/Gtf9Fvx5b8prfcogroDq7E68v8ih+SzOBi1RJ2099XlbOs3ySlpCDLzmQPWsJTmCJ9Brai
	dLqlFItec82Mg6j5h5k3geP4B5i5nKnmVIyvvjgfAJiLzAI6rr5uncYnYqFHVr/gmWZlwHEcq+a
	YsOOZkdRR6hed3IbHN5Crl+7OhJ9jjYjR0IYBULwA5C2gBnTYv7Oze4jdh9D/irrx/s0HAWUP7O
	47E4ZaSr0pT9U7eJCRk/WCqELGlbuLulEKOhtaLE4JUai5sYhC4AT74AK1PMiWjXyaHW1r48NuG
	MAYpSlfpp+fh/7
X-Received: by 2002:a17:903:26cd:b0:2f1:5c05:f967 with SMTP id
 d9443c01a7336-2f15c05fb7fmr41781115ad.54.1796145241968; Tue, 01 Dec 2026
 09:14:01 -0800 (PST)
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
 <20261128064331.7324a947.michal.pecio@gmail.com> <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
 <87mrqpz4bu.wl-tiwai@suse.de> <20261201133002.3ca8e13a.michal.pecio@gmail.com>
 <87fqwhyx2x.wl-tiwai@suse.de>
In-Reply-To: <87fqwhyx2x.wl-tiwai@suse.de>
From: Flavio Giacchetti <flv.giacchetti@gmail.com>
Date: Tue, 1 Dec 2026 18:13:50 +0100
X-Gm-Features: Aa3M54qUuHLWfecpv19PkmTvfbei_ZQUhkJwv_1UT0_1MTjvrMcMSlrc4Ka83T8
Message-ID: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: tiwai@suse.de
Cc: michal.pecio@gmail.com, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org, regressions@lists.linux.dev, 
	regressions@leemhuis.info, oneukum@suse.com, perex@perex.cz
Content-Type: text/plain; charset="UTF-8"

Hi Takashi, Michal, Thorsten,

I ran the upstream tests I promised, using the physical X3 in QEMU USB
passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
7.4-rc5 in the guest. The host was still running Fedora 7.3.6.

The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
but presented configuration descriptors with two different total
lengths. With the 1245-byte descriptor, all three guest kernels
registered the card without quirks. With the 893-byte descriptor,
enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
during the ALSA probe. I did not capture a descriptor-matched 893-byte
run on 7.3.4 in this tracing series.

In both failed probes, SET_CUR for the sample frequency on clock
source 0x21 succeeded, and the following GET_CUR returned -EPROTO in
the guest. On 7.4-rc5 I saw -EPROTO on that same transfer in the
physical host's usbmon trace. The host's "Event dma ... not part of TD"
warning appeared later, when the device disconnected again under a
new USB address.

I then tested the 893-byte configuration on 7.4-rc5 with
skip_iface_setup alone and with skip_clock_selector added. Both
allowed ALSA to register the card. Starting stereo S32_LE playback
at 48 kHz still disconnected it in both runs. The physical bus
completed SET_INTERFACE for interface 4, altsetting 3, then the
next control request completed with -ESHUTDOWN. I still haven't
tested the 16-bit altsetting in this state.

So I don't have a good/bad pair for bisection. The VM reproduces the
failure with both 7.3.3 and 7.4-rc5, and the quirks only get past the
probe in the failing configuration. I would hold off on submitting
them as a regression fix. I also don't know yet what causes the X3
to switch between the two descriptor sets.

I have sanitized guest and host traces for both failure points. I can
send the relevant excerpts or collect a targeted trace if there is
something specific you'd like me to check.

Thanks,
Flavio



On Tue, 01 Dec 2026 14:00:54 +0100, Takashi Iwai <tiwai@suse.de> wrote:
> On Tue, 01 Dec 2026 13:30:02 +0100,
> Michal Pecio wrote:
> >
> > On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> > > On Sat, 28 Nov 2026 13:37:17 +0100,
> > > Flavio Giacchetti wrote:
> > > >
> > > > Hi Michal,
> > > >
> > > > I checked the historical kernel logs for both questions. The same X3
> > > > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > > > interface 1 on these Fedora kernels:
> > > >
> > > >   7.2.15-200.fc44: 4 boots
> > > >   7.3.3-200.fc44: 10 boots
> > > >   7.3.3-300.fc45: 6 boots
> > > >
> > > > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > > > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > > > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > > > high-speed comparison. I have not yet reproduced the failure on an
> > > > upstream build or identified the first bad commit.
> > > >
> > > > In the meantime, would you and the ALSA maintainers consider a quirk in
> > > > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > > >
> > > >   options snd_usb_audio
> > > > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;
> > >
> > > If that improves the situation, then why not.
> >
> > Because it was apparently never necessary, until an unknown and most
> > likely unrelated change caused some problems nobody understands.
> > Unless 22247f502468 is somehow responsible, this bug is practically
> > guranteed not to be a your problem:
> >
> > git log --oneline v7.3.3..v7.3.4 sound/usb/
> > 2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
> > 22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
> > 43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
> > b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
> > 60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
> > 658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200
>
> Aha, I thought Flavio's suggestion was something that isn't directly
> related with the regression but an improvement in general for that
> device, but if it's about the recent regression, it's a different
> story, of course.
>
>
> Takashi
