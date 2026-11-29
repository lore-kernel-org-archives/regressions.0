Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994086;
	b=0NGTw7oPHAiVtVFafQ2ujs0LDDGjEpajcnSnDYmTN9YUSPbZavKbl6heYASuQe1dCb/7
	 cVsAAWq/ZajjAbmmX+zKXQDm71m43Zz9JgtHoLHVZ6qh/0Bz8EXSAEHK02YEL0ppzhg0I
	 oL5elWBTuWIq2QmQoMH20+uHh3fDebBkV1r01NqTII6CxV48tXzYGc6G/ul+V7xE86xiN
	 UrAGaDm4DOcx7rxccicFcx1t485laYGCNgsIipWsfeDP1/oOte9LXshAv0ECzO07etScO
	 Ec1295W9foS1hlekLGwNL/GK6XP520VhMBcYYRpIoSBbwq3D22WDD/qDkpiVCTsPSpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
	b=eoGhCRt+/rT6VgOsse0rayei2YHucjIgwKr6ojcSVWzzW9SJ5ukB3ZpppvYoIavVjEpM
	 aILDtxHkFvrIJzz5agCIkJoQ8GKkqQBoyeQBDKnj5QJVIMNNAyaKO5AaCafHhyH3OKdC1
	 URFQdBmkkRgU0KedcknNfJ5sUfUwMwyGd8Bijohlc/cNDeWFUoB5nRZW9foKWj4jR/I66
	 CTzkLfuj5z4Dow9zSVfHeQAdHPXj3HcWgpkrP5/HS0ZYyw+NaknORZOSTvgvf9OU2LQGT
	 AlQF22cNaMe7TH/09ztr9j0R7T0Oc5x04/0REyfwz7xiDvl5Ri9Fy1KV5D8FFp0JjHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c68pXdaf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07282606A31C
	for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 23:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07282606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c68pXdaf
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso83010967b3.2
        for <regressions@lists.linux.dev>; Sun, 29 Nov 2026 15:14:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994085; cv=none;
        d=google.com; s=arc-20260327;
        b=CH2d/1hvVsamI22iYnxUVq65fxRwY0sCqg/9CvXF8CqkC5rMfmqHydL4LuQv4gQuNY
         cuagdSj+eFXz3EBkDumsjbslyfbvOsVST2NN4N0EeLwSFvweeC6dbad8wbjohHvUNS2k
         KFQmnkZqWGXeSnJKhoeypF/MHy71vI6WldrBj4dsCpXT3xunWturjwoO+D31B5QDxBrJ
         gIgpAgaNC1oTWakNTsFtyw82vPyHANosNs8UOEfGib0//46tCIC58pxc+V7xET5Mw8v/
         VQoHmSPSE6dHhOR+QViclAVgrGZb9MJB/TsQ+NAambeyBhMGv1jBqU9kHfFVPC1o84Dt
         5BGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        fh=DqWB0x1UTgcHWT8wobI2v3MX/ER5qCOJ1bK57XofVtw=;
        b=MhmqUowWmwb2pJZBAGawhi8m7edSaKJf/L6dldm/avRP9lOo5EQHGco9Pcdlk2W0Fx
         pkpQcemiHfg/chVc6oDnzJjgfu+URHdZNZT9vdRoB9Ej47fpIijTzByxcRDHdZz7Opb3
         A/ZImGYOwszehkAQxSmdgCGSt4TfTnMZoZn+iwr3j6yJgafFM6XLja0OuTVn3vuRzl7e
         SG7OhznKxHz6GloiGSxFBGUFhoAFSCoI5fE1RL2Og6G/5Zlvaz4Y2g0pXvSka5aL56Yt
         GJHPnzemsZVDKtry3ASwIIywcV/+PQ5FtbCK6uSiUa1tLAQOFaHYG0YGKoFAzETRpnug
         f30A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994085; x=1796598885; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        b=c68pXdafJZFBk5XT3mKH7Rn0CCS8HCiXbShe5ceFGpOUif1znFTHZn2eh/qV/sxQ+v
         o3+sb+Gl3tHd7BOxUy8gf6jfJlIYiUq9FQz0hdtC6jdE4eiuwuB28xiGL+JcoO2aaBoB
         JkjRX+tFS/GTv2CB+PFX2KCdpBKNno0iYd5d21ILGDXKxccZrA/lKzRVfyC4lHoeSTdk
         zOE84YTJm25TvzGf/rCitkqGcJrjowSjFuh5QibSiIFrmomI27sd2age2udOufeZDkqQ
         r3dKckx7xN/Fr5XxonTaz6qnjcIMkKQH9WlXDgMqA3x44ZXUyCEhRKNnJc39+vzPioq7
         sDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994085; x=1796598885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w++VrqNqxFNnrXmcBYnx0pK/MKdYNGGJTrGlAwp9FIs=;
        b=J7lOaRrH3dHmvI4LUBUoQ9lw5dHv1xDWNqbYnBSSqVcICQRZLuywra+TtJMI3zsxL1
         txBTsnf/6XQT51F5DQ0s5sPfSWhCQGzFurKhpie1O0khwvI1k9GQMQHlihH1cWFs5+br
         OUbrFhU205H7Duy5bqujl1a/KDS125M1S2oZH0PxhDs6gM4laXiwt1Kxmxm0XHwu0nO9
         nKhBSk7ZM7hkA81KNKQsYSKFsYMqWCD2bL2K1m9wlcsMgWVLUbNO5NAH8QBu+qciOh+l
         EGOBvr+dNSFLT13NgfTCHipf40H8YYqBGfWZ5demfT8KVFDOYhtQesg6NkYTPEXZK0dn
         FwBg==
X-Forwarded-Encrypted: i=1; AL+hErHd9tW/fjQiLVt4wqQoh3J14MoeXZmmYqgAdlaj5od8dKCN22Z+T9wUnBGf+/+kEesf9Cdaov9t/4Zi+g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9gcE4GurojPE70PG4/b8WlBGsKuJQjtSEb2CIQfwV8DNUL4+To
	nVChv13kuUUeBnkPSx6Qj8bp9pfNKSxdziF6ovPXYcIgFhowZTgguiU8kdUPm7jqlWnDmWMbi5y
	ntvA483UNQ9euqd+3mQj/oUSu/lx/JbE=
X-Gm-Gg: AZFdTZdEkwh17HwU+awiBlaKpaBEPKAEXZAIEDO5hCna29Sl2xREzmizF3UCsH4zPsN
	NJR9zfrwQHQfsQ/3mbifvOquoDCInIQ7P874ZD4/J1ODrkHI9pUoQBq171uquP5ByqBa5KYzNei
	ejH0nAb02+BHu4d4DojvMFH1Px3A6NdoWWqsIjO1K11hXX5CpguEu1HnbViKrO9JPmVcS4oEauz
	9YfVyeAxq+QjCn9ev7v0YBcW8TRoU+tMiqza/xzunNq0fI2Ng8nDdZkW62XWbqLtNDP0wKkISi0
	vN293mfp0gBz3dhvYV/uvduDoPkpLFCPDXVv2Jjb7NOUE5/Qsasq7kCfhK+moOQ8SA+kNj4bPl0
	QwIdv3BB485kJs0hnwvX4/zBEnhkeNPEEeqOtPNyM5n/cyQcwmp3R6MYG1gzaku4Dcms+co0369
	BSbGFGJR9gRXKsf+ib2fl7dST7Mdg5PoTDat5SPg==
X-Received: by 2002:a05:690c:9690:b0:8b1:2b0b:eae2 with SMTP id
 00721157ae682-8b5204e0a3amr140709947b3.43.1795994083881; Sun, 29 Nov 2026
 15:14:43 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJOGg3x1KWjXrMpXoCDEMAV10i4Utk8E+hoJx7UW6Lr3uDkbEA@mail.gmail.com>
 <e46ea453-5a56-4009-8b33-900166345905@gmx.de> <CAJOGg3zRpJeaoZh=bSqcH7w4exu1Dvcwi73WRBEO0sfbFrpqKA@mail.gmail.com>
 <377e5035-04cc-4424-ac4a-890921b209ec@gmx.de>
In-Reply-To: <377e5035-04cc-4424-ac4a-890921b209ec@gmx.de>
From: Julien <julien82453@gmail.com>
Date: Mon, 30 Nov 2026 00:14:33 +0100
X-Gm-Features: Aa3M54pyGV9jlssWlQe-ZaXL854UxTU6p_NZRNbwsGZH_d6dnRztb2ibcc76SlE
Message-ID: <CAJOGg3yE6mPStHVa+z1sTOnRpUZU3g8rJjjN3tyGCcLOkZG9qA@mail.gmail.com>
Subject: Re: [REGRESSION] hp_bioscfg causes boot failure on model HP Laptop 15-bs1xx
To: Armin Wolf <W_Armin@gmx.de>
Cc: platform-driver-x86@vger.kernel.org, regressions@lists.linux.dev, 
	jorge.lopez2@hp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 30, 2026 at 8:33=E2=80=AFAM Armin Wolf <W_Armin@gmx.de> wrote:
>
> Am 25.10.26 um 12:34 schrieb Julien:
> > The same thing. The system hangs as soon as I load the module. I think
> > it is a firmware quirk. I'll try to dig more in the next days.
> >
>
> I see, can you share the output of "acpidump"?
>
> Thanks,
> Armin Wolf
>
> > On Sat, Oct 24, 2026 at 6:01=E2=80=AFAM Armin Wolf <W_Armin@gmx.de> wro=
te:
> >>
> >> Am 22.10.26 um 16:29 schrieb Julien:
> >>> Since commit 467d4afc6caa ("platform/x86: hp-bioscfg: Fix automatic
> >>> module loading"), the hp_bioscfg module is automatically loaded on HP
> >>> Laptop 15-bs1xx.
> >>>
> >>> This module causes the system to hang during boot. Blacklisting
> >>> hp_bioscfg allows the laptop to boot successfully.
> >>>
> >>> Sometimes the screen will go black but there is no kernel panic
> >>> screen. When I get to see logs, there are no messages related to
> >>> hp-bioscfg. I suspect the system crashes before it can display them
> >>> because on a normal boot the next message I would see is "Module
> >>> hp_bioscfg is blacklisted".
> >>>
> >>> I think the hp_bioscfg module should be disable on this hp model unti=
l
> >>> a fix can be found.
> >>>
> >>> #regzbot introduced: 467d4afc6caa
> >>>
> >>
> >> What happens when you load the module manually after booting the syste=
m?
> >> Does dmesg contains any interesting messages in this case?
> >>
> >> Thanks,
> >> Armin Wolf
> >
>

Sorry for the delay (and the double mail for Armin). The issue comes
from the ACPI method WQBD called by the hp-bioscfg module when it
initializes string attributes.

When I call the method WQBD with the command "'\_SB.WMID.WQBD 0' >
/proc/acpi/call", the system freezes immediately.

Here is the link to the disassembled ACPI table containing the method
WQBD: https://pastebin.com/aY7TL7df.
