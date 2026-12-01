Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128202;
	b=TGHDpaxvlbykGeegNFKHxAJ1twkvJLINxqfCWYkS/1yr27nPfDoRalfSoXQjCteHo8ww
	 nxsB5SOTWXaC58xYKz2JKCIEeNKSVf11x7UEK36+OaJIaLrAZe425hL/QiPDiNUx4JVmI
	 N1MxIS36spSBPZ8Par7i8uPEF1wwSJIeXljonmPlOJciYzOST6VZQO+Ihw31inpMNmFN2
	 Ly0Abc20d+tbsfDJn3miUM/i12Yfm6Xrb4cpZsBNOOJluMKdc1noi17edqdOhtOD9zXxu
	 SlXHnPtxexUnzS0G+lQEqDOqypZx6MvVEWXfIdirPU/A/0dAHvTAbesyLIxB00ZuSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
	b=pi5/NPzGZ+ij9L97DwZ0RM1Y4UUqUZKO0C/eEfdUBc0qJkepT/ZwhikZYV/FMs7mOJ50
	 ydpk6jP3le9wQKfBAECCEte1SMLh2QRJtxKZx0vqLSzbnfICQ6qByGMDUDpyFJenBZUee
	 E3Jhu0U+aHlvR/eB9uDiiDKubqxUlKP0W9ogbeCPHpOwGN3JVsEz4T/EvhhTpWQhkia/l
	 yN15UxBummISKsnPyfkemgsCzmmKMUB+Ofc4eYUuwc1dox1+bcSI6HgOF9DIj1H1hiuVN
	 hcgi6MhA1W2VqU7cKoS+NTRlnPmGR9yyyWQBRlvi5BYkV8A6gUjQkdpH5/I48YM2v4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q1/VbQQn";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F40606A32C
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F40606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q1/VbQQn
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so96862115e9.1
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 04:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128200; x=1796733000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=q1/VbQQn7G2V1jQ8u1r/Ir8fRPpD0x7sU66gD+0r4kPqKa0qwZAeuZ5QlYSedy4tdL
         03JOwaNFY5Ng03DHfry4hKc+H7csGV+bnl5FoDcHeVBREnElrvX9uGAhvc4Nl4gRv6LV
         MGkioat3bHKINjNqGVZdpat49X+NZa2pJFPiBOp6vz5yHmtO5Ig+ZbZW0srBbliLeo/l
         2+IzFDAiWW2Shfo/JsWO+eF6DdHnVm65eLCVMDfZD3X6TFasEfm/L5sV0LqSINoOJiAw
         xxEzhBElGvt1R70fmq/ULKQu7wWqd+MlDOxucnge8ftJpQcfgrtL5bMt3HBco1AJ2bQw
         TMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128200; x=1796733000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=l5gb+aqeT1yPF3PzRHtnUNI+EBmGTMI5AEQ3FNSNMAcCt6+dKKx5cEaEE2+xM0B3vd
         y69SyhXQ4+IfG1s7KAD52jVWeUorPzwdUhvoSiVCPXNz0M8wkQwA8RecdJV2rZur8gJQ
         /Qktf2nfwbnBbFNqIO3mpkmIv4UCYFu0W78WvKFVgc8piYGMfsQ2nurOmy4mIxCtp/fe
         Bjp3j2Ian0+Qv/jAJYgeMMXczqYf8kaGk8HajujufoITle8ze0gHGEzXA/cI2u8OKDSQ
         K3RE9CG1zNixPgwrF33MBQmLxSmlaPA8FasLOJyd5VudaTVdR2mfk76GjhfPDWa2SSis
         tCsQ==
X-Forwarded-Encrypted: i=1; AL+hErE7lfPNLOFPJhzFXV8PSp0JFhTgIEKQG0d3hmKyDoZrEQSZw3WgIv6gcakkQh8uuKTCtDa0KkfNeHJdSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+hWZHV4AzzjWrsnrfOq29E/pWhgSww20FfJ2r9Ih4yPoovEfN0
	n6Tzhs9B9Up5FxhAhGVO13TRclk980Zuzpc58UHSuuf/BOs8ae2aLO6Y
X-Gm-Gg: AZFdTZdMTYgXzAawAi+MVbczZ23Xm0XbVZF1dXsY5LChI6TYX6ySr1+k334loCCHbWm
	5Z/ucdYfW853Gc6pbVxURXXoSADVSoDotBavumf6RxNNJh2u0jTRWv+mf47PJK0JRW1cu4QLTbf
	9w3Ee70qnU6FP85uXOAnqvNjyer6hhCELNohWgjniJvmISER0QGSVbjJedsc0RrSQiSMbqKwiy9
	438l1j9EGa5trZziCnhyNxj5g7xzDtdrZMuhpOkIqR8W8N0Nhfl5SxqViN/YZQHa6gcjMPta/iL
	MtEJ/O1hY1nDtvMNgksuE5G4tBpNIGp0ZSdaBovHLl60IlxqO+oRfQVwc13IDDNB1feTKSaFDME
	o7lKs0iw2BuOhj2NNBhQCtiwccGlELD2QzNksL/b4Vnen74ds3S8npzZBPGSDkMNgNa5sVabeab
	tjTnt8GFoFEQY3vpgJ240QBbMeh+FTlbTjS+MTbCHdoqu4p9724MPXaBjDrFfl7G8LdtPxTvZ7o
	987KQaVciUdREqIBC/rIU3bhMGtYjEULs0QNc+mzrNNgvNdUegi8BGSDVvO5z9EVJYeT50P105f
	T2x+gYBHhR6TXdpNwPze7pJoO7n9R/oZdysMSA==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr804562595e9.22.1796128199899;
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1850679845e9.4.2026.12.01.04.29.58
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Date: Tue, 1 Dec 2026 13:30:02 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Flavio Giacchetti <flv.giacchetti@gmail.com>, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org, regressions@lists.linux.dev,
 regressions@leemhuis.info, oneukum@suse.com, tiwai@suse.com, perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201133002.3ca8e13a.michal.pecio@gmail.com>
In-Reply-To: <87mrqpz4bu.wl-tiwai@suse.de>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> On Sat, 28 Nov 2026 13:37:17 +0100,
> Flavio Giacchetti wrote:
> > 
> > Hi Michal,
> > 
> > I checked the historical kernel logs for both questions. The same X3
> > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > interface 1 on these Fedora kernels:
> > 
> >   7.2.15-200.fc44: 4 boots
> >   7.3.3-200.fc44: 10 boots
> >   7.3.3-300.fc45: 6 boots
> > 
> > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > high-speed comparison. I have not yet reproduced the failure on an
> > upstream build or identified the first bad commit.
> > 
> > In the meantime, would you and the ALSA maintainers consider a quirk in
> > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > 
> >   options snd_usb_audio
> > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;  
> 
> If that improves the situation, then why not.

Because it was apparently never necessary, until an unknown and most
likely unrelated change caused some problems nobody understands.
Unless 22247f502468 is somehow responsible, this bug is practically
guranteed not to be a your problem:

git log --oneline v7.3.3..v7.3.4 sound/usb/
2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200

Regards,
Michal
