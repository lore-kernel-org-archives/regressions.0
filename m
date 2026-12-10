Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900992;
	b=nX1YUAIlf5j0H/WRgcRymYXdjZtnbJFcICXgAu4hIr1/H7crM7BAv9/2qrFsxYndTSF8
	 2IO/P8gbjOPuY3A8uK0HPRpyVRtPAFwDhIuzqdalpkmrIdvANoQrI87r9xTynWu9kwwr7
	 COZJTXw86QP66sjjQA8bW3U2h816jsu1/7PpnBfq+vFV6VPv4JZRphD8BsctKBg7V2yWe
	 UyXF5e68LujmeKhV8QP0GMuAS/dq4u2jiyYppfcrR7S6GBo/Ne/Bbf0O+Ypbru+b4nOYM
	 FtK0LpTKGE64Ls44RzZAGikc4DubIQ1wYRXInvG7JbgczoXP4djnN4oloph67Ankg4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
	b=mvARn7lP6f0Es2LpXSiDjOnrE/vfowiZfwqteQQRt3r4Nms/Zb8tZA4mS/b8iGRiQzX7
	 CVuiuFEat2+rb6VW2szMWy0UX2UN9824ATQQEZO/SrljMTKMz5ZjmwKEepE1yfd1TbUA3
	 Dv49RuVVA/z9wlkWbBch4pk4mtodhQEnH2FK3FdJizM130/WH2/plkxQ4K8Qad9+iOpf+
	 XTpgR79lTjH64Z8YIvSEhtiKAHYuAM26bCMSfRIFoAa1JV/X/xjDsnGr3J5EZv6ejso/+
	 39pkADynEOubaOBnzSbfW4xRmHJSGa9Jux6Dv/tGwfl1Prkp8gbwgjeRoYNXPKlm2sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NtZotD2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31A4606A31A
	for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 11:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NtZotD2/
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so279821566b.2
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 03:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796900990; cv=none;
        d=google.com; s=arc-20260327;
        b=K5oopWUH3ZmZNFBPWKxD0E8/APheNSODGjqR9TNn3oMjI4VjP2cvsVkPmMomNdXXz/
         4heh0pW2UqNm1o/q+KiBjHr7vA7ca8ZjccfppN8x3hcfqRVw7aGANbycURw/HnYlxuia
         el6pO+hajFrbPaj1r6iT+l5oOtDyZ2L6fPHoVhqVCqK88KAKv47Vri1sNDhOCXB51DXA
         6TC+VHCk/dP1vFrrot88elvQsXAVepWmXtfXkJc89lqpytbWbLg4c/aK9CxpdNaYdZJo
         hydbgP5tfNIRJdZHPafJoFgM9WYohTyZ94DZWg4bTfsyXKVsNoL3UnZNPCvCU2JdKuh0
         grsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        fh=yKZ03d0gXvnPzVAXYxuqJmMl+WiB4Dg7+HfP1RdfOeg=;
        b=GTlcN0UJI470IlEc6fISoUXtWS0bKrkKG6uvFc3Gptn9Zs/eO3DDMTXcNMVeLdGcO7
         kHTi+mxP7Ffx+VfTab9/+MgsSMIb0C77/5sIWcKhQAe0IFQGk+gAJ84/MvCw/zGaKvjy
         7sJwgdPR6W1OWXa3rMZXxWV7N/HFbu1Bt0etJNwCv0v2JyVwvCGGt09ue95P+BrD9G96
         altsbB8LiQGA7IRa/uui/8qhMAnhaKcZCqhf3IHp8FtWfnv/1219q4tj7u198iy8arv9
         N6ifWmiRzxBKQhu95HkRU/kE+PwTo18K/DD2a+jsXqObfVB+KKItqh0vj8Sm/0JmtMl6
         60Jw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796900990; x=1797505790; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=NtZotD2/1UnW582V12uIyBpm+nzvhcLJB8P3DyH1DKFQZZzcDOuTYdkH1+LN8r3sD8
         ky5FqIeHGDe1yIYCE/Ahm+DlvflVyvC68vWcxMbhM0LGMbm8eX+WnN0NI6/W9H8WQ1fU
         LuwsBT4iSi5hIBHie36v/lO8ayj0rw0WDznehaCX2w0w0gFcW+CAb4DBn86REznCOJqD
         GmzpxevNzQmwsU7Kx4HJ090SxJ0XEKWfgUyYnsXk5BQISZjPt3y2vwGlaoLnv5Y/eQrN
         xcxTicIkym3q4raq2iInTFEoV/GN08wHaHSVuB9crFe9G1vkXlNpaxYitG5dWN503JNu
         9RIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900990; x=1797505790;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q/SfSsxhVA4eNWh4VcKJUXVeVC5eF6JLWkAHufERf1g=;
        b=mWtGpB9+RCTRJ+G8hfhBmw4DHa2o6A7GHrcZwPNwE45sZxX3hJRtaQFYKazaa7DW6Q
         rChZKfyr+W9GNNfIVpAYO6fOAQCba5WO5yrIQq1vzyQo2+3uX/d7oPqY0T4EW7VQdJHh
         96eJ2v4rVFecazvc44qDY2hDW9MvSDfbFExv2W6hJloZga4yOhQHNSfvxP5YrbnqJJxw
         52U76fYdMnDGkhNPgn+Q+ddX8snRnyB3maYgrQAnyGU4/FTC2O6/JZl8yDJzFqF1m8Hf
         3IPLQXzSpMfAbte8lNkSJLDuog3D+znjKOt3H9jtLnhuIxHz+r5qAhBsfWSkTqkX/6TS
         NRrg==
X-Forwarded-Encrypted: i=1; AL+hErFKDrJCBEG8opsRhCFl0CFhvBksjas2+YZUW1iRoVelBCIIfC1oRQn1zVinUukdVOFrQP5xQIm18P7z4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGjJ3gRlvTM7b9fHwgeesCU1jbcJXm5V2q3Gu3bLYdbvB2yYrZW
	73KqLTGQuJDf1Ozc3bDBuapodZNA+kkpejUhXr1R1uSSXzMGMHPtsX70H2vfo8ricIpsb8n0ot+
	SmpYJlkkP+4HR1C3aQwDPgsjeNweXiNg=
X-Gm-Gg: AZFdTZe38gOd14odhC24WvUgjt4fejgW6d4uK6rPazcoZ9GWN3XokjjGgjlAvR0o0dB
	SCi4vht3ngU8s9B8o3jkdbzTEHWEHNzkjNTybaBjEt/DvzPPXLOeNkhUM1ECDkhL0enQUG9u9k4
	rVHE0BV8diJMyHhOQzp95YaA3C4o8uq29CH/OfSe6QUY5kPufTQo+ZdBvnQNfquQQEc8cWITR2b
	VzC9r5kpzHL0zrOST3V0T/fPJ087JbiXSx4Jtn0f3j6+t4/AtywUzGRp/b0GnWAIYxOY4tpHHex
	UEBrIQXq6AigqZOBPdGxywLYaQNAmAPE7u25/dnHVPEk5pgb0lxV2+574w/GdwSJou2sllq9Z2H
	0jrrG97/UVt5DDCnyXWRN3Dtu6fbpkeGlg530
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr346389866b.26.1796900990001; Thu, 10 Dec 2026
 03:09:50 -0800 (PST)
Received: from 801862187583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 06:09:48 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:09:48 -0500
X-Gm-Features: Aa3M54q2rmIw3JYdNBL2lL1COlzivEQlRm5--a2_z6WtZuv760TsyY-3upWUdd8
Message-ID: <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Joshua Crofts <crofts@kernel.org> writes:

> Hello German, thanks for bisecting,
>
> Any chance you could send the PipeWire messages from dmesg during boot?

Hi, there are no pipewire/wireplumber messages in dmesg.
According to the clanker:

 The ~9.7-second delay reproduced cleanly on restart (07:29:39.398 =E2=86=
=92
07:29:49.155). Rather than a single 10-second hang, every ALSA PCM
open (spa.alsa: pa_alsa_open_by_device_string and spa_alsa_open) is
taking ~205=E2=80=93220 ms each:

 - WirePlumber probes ~40+ ALSA device strings (surround21:0,
surround40:0, surround41:0, surround50:0, surround51:0, surround71:0,
front:0, iec958:0, a52:0, hw:0,0, hw:0,1, hw:0,2, etc.), each taking
~210 ms (~9.5s total).
 - PipeWire also hits the same ~210 ms delay on each spa_alsa_open
call (front:0 playback/capture).

This is extracted from the wireplumber logs:
Dec 10 07:29:42.930873 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5180:pa_alsa_profile_set_probe]: Looking at profile
output:analog-stereo
Dec 10 07:29:42.930894 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5189:pa_alsa_profile_set_probe]: Checking for playback
on Analog Stereo (analog-stereo)
Dec 10 07:29:42.930910 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:714:pa_alsa_open_by_device_string]: Trying front:0 with
SND_PCM_NO_AUTO_FORMAT ...
Dec 10 07:29:43.146097 KRONOS wireplumber[3615]: I spa.alsa
[alsa-util.c:724:pa_alsa_open_by_device_string]: ALSA device open
'front:0' playback: 0x55b99fa6a510
Dec 10 07:29:43.146295 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:327:pa_alsa_set_hw_params]: Maximum hw buffer size is
21845 ms
Dec 10 07:29:43.158642 KRONOS wireplumber[3615]: D spa.alsa
[alsa-util.c:341:pa_alsa_set_hw_params]: Set buffer size first (to
4800 samples), period size second (to 1200 samples).
Dec 10 07:29:43.158684 KRONOS wireplumber[3615]: D spa.alsa
[alsa-mixer.c:5237:pa_alsa_profile_set_probe]: Profile
output:analog-stereo supported.


--=20
German Pacenza
