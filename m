Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511220;
	b=pQqeCl4mzGLkBl8K9nbEUFQ+vn77edVxky21ASZgxyLZ2Zs4d2JBjFWzVyGAVwnzUwUv
	 j4xehARXmWWt/zeFghbHOkwynNG6rUbnlHOzOX4fCJ406eOT0ohHvqsXK1YGecteggLCg
	 fy6w90LQCQSc6R7M7wG5O48OCXoGw8rsFbMqKM/b1/oUDVQhndL8BNIUvYYg5Et6+h06k
	 wVw3bNK7Ww+2YyJKKtBLkEvGviZs/H7/dizXX9uNNk7WoEUiq6hsagX9d82d1bbIn8yiB
	 CxGXxfQ0LNfX/lizURfwdrmnNETq7Af/Eu0d9R4qHdmgLURcdBpWCn6CUBxopZbfW4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
	b=0jlvd/FvlTCvYwN+PlBz5QsndkRdfBLAbqkgadx5gDvgDdhQJ1zGv1sTtce2WZXyUZ7O
	 QEaxdJo6/HAewNBd8/WOO/pvfMic7HMzJcm/GouSRECMnDhGLuBtSL+GHhVpvjQoSROCf
	 pZzueHkKDSzl/ARNzXsIYXhm/d2OXVEfaFkwjnEuMS3C4QXNG7BmPfFIkePnPlUsojEi0
	 gE0QJydc+cCRXuwd3xy7Fvcffw2zhIDFy6pJp8VctYhKMp/arFt+CLpVbjcREeZ2XOrZ3
	 l4Zdc70vB4kE5XHChMIDslVj0TEjoYAPgoLSfKLSw9s6I9ADjQqdeWsWqOnDUTWhDHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwhdOxYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0CF606A31D
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 12:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwhdOxYA
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559e9bf774so100112666b.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 04:40:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511218; cv=none;
        d=google.com; s=arc-20260327;
        b=m6yjCUk/YToPcctQn2LYN8k/Y74/IlrzSRbqyi7CF61FNhFJYfGKkcqBgxKgTDkgXe
         UWzjCIdq9bGAdjzUsq1Cv2bQxbi1PuIg2HDyu4Rncd41pFQamjBIR/wrMCr5ddxjPEmq
         7M+oja41P1z9/V/Bi2M/7X1V66c9AicWrUsJgaFKIXMgfZ2toy3GVAVElW37oZoSqkfV
         Sntf31kVufmoSa0f+KSWbmb4ZGfPlDNCUT33K1+1iBmJuPJGwcncuHoknPHhYxWcSSqO
         d4/upB2S9f7aYW20abwWCUygwaNvf1+amjWWVTZOxc99nQnezbT9HdUS9HzAcncxS4gJ
         Nxdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        fh=ayY7otl8AwQMMWHmQ0JzytDdqG/0dtAoRJoNHFI3qM4=;
        b=LHFicLEJfdKjbOmSv7Ww1Pb/DGUF3c7HQlL+vLmbJs9fIGgunwVCnmRvrNwphub9Ib
         +HxnrhUTkr56uY4PmSvppMzTCW5q1UL35cBn2y9Enu8AZlKP451E7MSktzqDzHYUuIwJ
         oW+Y/AlZl7g+Yh5rZs+sfJlWtYxqht5A3K1W65TA9dPFCj4q08aiXxddSYI0kZi8m67B
         YYwC4coUbvrM/P45PSQKXRs/IEXZh/VmjUuJG/EcRFpy+dhx7NC8sXHs//0QmgZ97Z5S
         KzYN3MWuJkdYGmVfkR7dHw3m0bSZ44SLE+lwu2u/moGAStps2TWgTq4GcKZ1cQ1nzsW6
         w7hw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511218; x=1798116018; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        b=HwhdOxYAUx8NzQFEDec97kJ3NxDq5YP4ka4r9N5sWc3ze+M6YM+wORdsgpLK5LdMY/
         D0hEXTf02xJcDBq1KHRDPUZxRr8qFmKX0aXl2Zlu7z26jf/pjD4vHOQWg54ud+Eh6xOH
         fcR1mWUr2mldwgOX7MQhdC3THN/N02IlmuiqoJlRWLBdrEE0n1g0Y62ACCfKNrZEwcYr
         +yblymtf4EofzB8PrdNnNhP+JLnGsMIXJNd1Y31S7dpHyJZQt8Qt6TWknUQHKSTG1EPa
         MSCJ4xrn7FjRBbH7sFLmOII4VGmDbwPRDPJA/G3yC80rgSqLVBgU/B/lrdWgBZshX4tL
         m92g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511218; x=1798116018;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5iRuzlO408Xh7l/OnvEjSSir9IoZt73XeOHcoZrjYU=;
        b=fL9xNnArwOBvKGJQlnTeL2ASOLlFNfNq31IYQZnaITcsvazuePc4XQ38fdWAneXJEg
         S90L2gyDot2Asr6K2eVJf14acZdNwa0a7FYIaBwz+OezlapaeWjAYaTNwKqRT1touHqQ
         jVwaHfbyFtzPtzd7s2m6lz0w/7UVIrOdG/ZX459WM4ILSqPwkOHD1yU1uNek5MurVLlz
         N/dpkHt6Ho5FWnNNp3WUuC/atQSWS+gGy43WglSExYzKjGj9OlJY1U2zZJMW+F2Q2ZwM
         9rp4OPp6P+3BYyDHR60wt/EZeJYls28hO5Zxw7Cr4TpWW8+h1ydw2tVaTl1EqbYcDoVj
         PNVw==
X-Forwarded-Encrypted: i=1; AL+hErHNCOZeIkJ4UqQOkEVDPZsiz9OnxFDt8lYAShJBNxOfdrv+1ZPkofUmdyEDL5kR6SwHTOBcYV2z5580Bw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFvhWhSkCBFZCMJ++5+R4o5poVyD5ZIQq3AeMe0RTA6wYYloS6Q
	Dr0275ZIOH/U92De3I5Gqf46ehSDmJH5UCGf0Ed2JcoWEYmYGaGjPzeihYoMltLjA4uRXwYCHHw
	+M0HSuycohzyDGBj5U2jJqcqS+lGdlGw=
X-Gm-Gg: AZFdTZdrc6Zyt4n6sNqvp51JpsLeTL5NyKtmAOfraxsh2q2DUklH4Y2khtt/Q3Za97/
	4+BN5JstmZvK+broEwNp9sya4eiQss3P9cUMcAfxly7Qh5vYCRDc9GcymarL1ny0fFK9pm3eHSl
	xBHdzddeL2mjHjwJ+MLSZTaQQ9xtyrc5U5c2g7FoVj5fdJHC/yJyinQvhPjoCXLHBx3XpoCEKGG
	nl1EqiXQTkk87OHMZ9x4tVgsUyHjotujR1s10wJhk5/MSzJ5syt+30o/xPM/PP+rtCo6JlwimOL
	s7gCY+wySsbzHTM/ZP0Q1/2iHi6bffBhH6Lwvd+2vljeBZa4fR/1CjI/I22pwGYCq0TwmRymkGe
	k7WpQtOxdsl6E6yNAdwA3D3DoBoHLBsvWS0U7nG3OpgkrRt6tlyLCjQcSZQ==
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id
 a640c23a62f3a-c56a379be25mr132341066b.49.1797511218088; Thu, 17 Dec 2026
 04:40:18 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 06:40:17 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com> <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:40:17 -0600
X-Gm-Features: Aa3M54qW2fgStibbAOURmQBGq-cfrvhLTROHl7wAJuKR_zyTFe2FikxCpphDW3Y
Message-ID: <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> Hi German, sorry for the late reply.
>
> Thanks for this. One last check - could you run the following commands on the bad kernel
> and the reverted kernel?
>
> grep . /sys/bus/hdaudio/devices/*/power/control /sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
> dmesg | grep -iE 'hda|snd|reconfig'
> cat /sys/module/snd_hda_intel/parameters/power_save
>
> Thanks!

Sure:

------------------------------------------------------------------------------------------------
GOOD 7.3.9 (from manjaro)

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
/sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:10000

$ sudo dmesg | grep -iE 'hda|snd|reconfig'
[    3.178226] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.178450] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.203436] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.203953] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.203956] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.203958] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.203959] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.203960] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.203961] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.203961] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.203962] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.203963] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.215858] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.215892] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.215915] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.215940] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.215965] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.215991] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.216015] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.218030] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.301976] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.302496] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.302500] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.302502] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.302504] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.302505] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.302506] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.302507] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.302509] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.302510] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.314048] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.314094] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.314136] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.314178] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.314218] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.314259] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.314297] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20

$ cat /sys/module/snd_hda_intel/parameters/power_save

10


------------------------------------------------------------------------------------------------------
BAD 7.4rc7 (from manjaro)

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
grep: /sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:
Input/output error


$ sudo dmesg | grep -iE 'hda|snd|reconfig'
[    3.063453] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.063887] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.084263] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.084762] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.084765] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.084766] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.084768] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.084768] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.084769] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.084770] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.084771] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.084772] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.096805] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.096832] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.096854] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.096876] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.096899] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.096919] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.097320] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.098960] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.195400] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.196022] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.196034] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.196041] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.196047] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.196051] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.196055] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.196059] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.196064] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.196068] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.211988] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.212115] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.212231] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.212357] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.212490] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.212605] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.212710] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20


$ cat /sys/module/snd_hda_intel/parameters/power_save

10


--------------------------------------------------------------------------------------------------------
GOOD 7.4rc7 compiled with reverted commit
d1706f9da9f40dffe8621cc0ee03b847f41f1d6d:

$ grep . /sys/bus/hdaudio/devices/*/power/control
/sys/bus/hdaudio/devices/*/power/autosuspend_delay_ms
/sys/bus/hdaudio/devices/hdaudioC0D0/power/control:auto
/sys/bus/hdaudio/devices/hdaudioC0D0/power/autosuspend_delay_ms:10000

$ dmesg | grep -iE 'hda|snd|reconfig'
[    3.135687] snd_hda_intel 0000:00:1f.3: enabling device (0000 -> 0002)
[    3.135938] snd_hda_intel 0000:01:00.1: probe with driver
snd_hda_intel failed with error -2
[    3.162402] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.162902] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.162905] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.162906] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.162907] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.162908] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.162909] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.162910] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.162911] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.162912] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.205371] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input7
[    3.205397] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input8
[    3.205541] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input9
[    3.205593] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input10
[    3.205643] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input11
[    3.205692] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input12
[    3.205739] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input13
[    3.207965] snd_hda_codec_alc882 hdaudioC0D0: hda-codec: reconfiguring
[    3.438163] snd_hda_codec_alc882 hdaudioC0D0: ALC1150: SKU not
ready 0x00000000
[    3.439059] snd_hda_codec_alc882 hdaudioC0D0: autoconfig for
ALC1150: line_outs=3 (0x14/0x15/0x16/0x0/0x0) type:line
[    3.439061] snd_hda_codec_alc882 hdaudioC0D0:    speaker_outs=0
(0x0/0x0/0x0/0x0/0x0)
[    3.439062] snd_hda_codec_alc882 hdaudioC0D0:    hp_outs=1
(0x1b/0x0/0x0/0x0/0x0)
[    3.439063] snd_hda_codec_alc882 hdaudioC0D0:    mono: mono_out=0x0
[    3.439064] snd_hda_codec_alc882 hdaudioC0D0:    dig-out=0x11/0x1e
[    3.439064] snd_hda_codec_alc882 hdaudioC0D0:    inputs:
[    3.439065] snd_hda_codec_alc882 hdaudioC0D0:      Rear Mic=0x18
[    3.439066] snd_hda_codec_alc882 hdaudioC0D0:      Front Mic=0x19
[    3.439067] snd_hda_codec_alc882 hdaudioC0D0:      Line=0x1a
[    3.453903] input: HDA Intel PCH Rear Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input14
[    3.453928] input: HDA Intel PCH Front Mic as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input15
[    3.453949] input: HDA Intel PCH Line as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input16
[    3.453971] input: HDA Intel PCH Line Out Front as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input17
[    3.453990] input: HDA Intel PCH Line Out Surround as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input18
[    3.454010] input: HDA Intel PCH Line Out CLFE as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input19
[    3.454028] input: HDA Intel PCH Front Headphone as
/devices/pci0000:00/0000:00:1f.3/sound/card0/input20

$ cat /sys/module/snd_hda_intel/parameters/power_save

10

-- 
German Pacenza
