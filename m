Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435382;
	b=MccIac2yDtsP8fumuR8EOPfxoi556VW1mTE5mAO5Du+DmcEO4A169WqnZt9Bw8D6E+4n
	 UiuqWW7kpE+bgbY9TyUgu02TvPmVD3bgpILmOeFxTcbt28JFLfAzvmOm164YEeqYGCy/f
	 yFl6AAgA0Q5YN3uswovF8M0VlIXX3W6Xyrh/7oTgQGIE0/cdyzL9IDX8mQ1D45TAQKlQs
	 dvNM+6HSAypiwBYyFq/uPkYH4hTkrNz429lB7EXdSr9arVPtoyYycBCDZHs4zmOHp2oVq
	 /nbeEeHIQI9QED7jCKzjy6JA+/34BcMV+K2NLbH+KQv645JugeINtiXopq39lRNgL+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
	b=wP+jCPilrh3QZf1meqGGoT8KimN+S0DKhMAeeQr6gFxgqGeQ5NgiaijR7939AhOKjbL8
	 XURvVtUGhM+MPmzmIiGO6OPqB5jCe2mlKKOCEt+KhwDCjOUiebLu1WN1RmZWEA24FgzC5
	 HZSajfULJwB7IDK132foKSRW4Rn/5BSAOAtu48NhIbijBvr7LyulZQzZrW1X8U/+8DeSc
	 1Y7xLU+sZ5kOpvmeaETTWUPWoy4Cw+Mg1K/b7sA65HN9xqJTqxuPB64iiZySkeYvgkdXa
	 K0uOCxTIpUv6dNzUEgYm+45w+X11nFsfavLBE0Z3FBv++53Uiw8Wy8eUbbuE2RyV27A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYGOXGzv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D222606A322
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 15:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D222606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYGOXGzv
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b76a7ecf59so22230927b3.2
        for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 07:36:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435381; cv=none;
        d=google.com; s=arc-20260327;
        b=eZM4BM2yN56btKtb3wEbunteJzzJd+bQZNQ04uPl7EvSRnyUMRntPcUt7whM3Y2aUB
         eAIHAdQjG2tk2QfbjBakR2fsVKuHZqzuMNMqqO5V0QpZ9pJeYRgIug79JOgMJ00p3G9R
         MSGsvg3DDhtATgPXDj3Ud3dQf1nEzWvJNHZAH6bFh6OsFwVQ8bSgeGwl3tabgV9YZ4C8
         DGbL68rC0mbvPRlf7ZyOIc7lP8EhcteQo96ZKTnoxoGoDzj/D0c8caKVOqRf6AMZ4DXL
         fTqxajIFIvY0/b//t88RoECoKTiWFogOIlNKTHLE1TL3CSi4H4SriSBtHQuzlFvf0usU
         iWdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        fh=Hbd6hiYX0d78Mma/Sx3X/8dQ6RsJM94xVX9WHS83ams=;
        b=FF1lqOlWUbYFXJ6KpdqHJbHoByaV29ZBl3IvxppZ7FPvBdW1geICzb8oIX9wyEasvm
         juukkVvrbGm7tCmedxxsxiCc1qdTtpVIjwSJh/Mem0VmRblEvgA6FdEjnBmkjChEkEN1
         fF7AS3c9P31WmX0D8R6ujl27my4Sz9nTGSKZ/SF/LLoz3cYBZyagsXxDnfYzdKBspaWe
         C8r1hwRn4w87ETgW3x/ebP+NQvjETI2GP6KtCKS4+O+lHZkmMg7mJGV95eOLwZ/A8jkY
         rSxSA4kdRkQ0X9E7a/bKZjItE6pUJU9HTHDjgl7eO9c8P9Lg2iympnzyp4lRXGyDi0/r
         Cb9A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435381; x=1798040181; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        b=XYGOXGzvoLm/weFZAp021WgFzKrpMEgBDDDWmtTeCoDlEkEpKvngmjmmOOn3nsmDQR
         SkrFFJ91lSm6Tr459U/n0G9/SBvkIpbojNTLURLI62O2jezwqjZ6l/prnSb378SVlkVx
         UEkXN/J2gpp4CHu3Vs3BfwwPcB3pxtHUkzK/ncxr53wxQc5Wd2HqtN3c+8zPhZ7wchF/
         Tr5NfkHLldbU2K+AhIJsZ1I9YHSK5XtahddqRpvmqikPG1u5WCv4xR4C4he7/zLfvGoQ
         FWMtyXsnjNMXmPp6QNy0ZDpzieLXVvJ0z/WxN90P1UyDWknuEQDd3fPsxuoZUfVgOFEd
         Oz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435381; x=1798040181;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6Un2soRYO9n/PtupQzFzMK/sWnNDB40RwdLo2XcoFk=;
        b=uuwYGfdPJj4ZsTv1ZqxjzC69oXvoCY2iZ2+w9xtGFtL4S1qqKM8+BMXElcnzuARI2G
         oC0kH4MYxz2AP7h5fEdcN4tKUi0PUXiQaJ+W1/77GVqyKtsp5NU+B4nm6px5wmlfqvFW
         ec4WrKtC8n9lOqp3jQSi5L54A2l9MxqcUzJTJeeO11wk+elg4QF6qfGj/zGH9rEYtqE4
         9W9vuMaDpQICfMZN6MkilOwpMhLmyY7+jdPiMOHH/6FQiayaBYA0X4c398O2x4yYdZn5
         ILuq1QK+cO4dyS5BMtSiedGABJi5+MK0GWs4nF/1907Ql0tcPEJeLS2hz68n9D8X/kQC
         5Bvw==
X-Forwarded-Encrypted: i=1; AL+hErEAzYa4NymlYK0ZP3IpnVMGHIWxf1JQFY6r6boYKuLazzBuDTfByNPsYS6AJgLFDXDjtiB7O+B13Z2nxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH7WZLN7L4K+XVY+O5WUViPDCmfg3502i+sJIFodFcw3RNXhDDo
	ZLstIljDjJkQyGe5WTpuR5ZAv5hnnb825RG2XDRvhW1d4EBQRNiPiE2shsFOaNXeXJhrXxACm1d
	3GNPqNyQLlq77uWa3sShBCS3uuLGXd/E=
X-Gm-Gg: AZFdTZeNnlKaHeCGmCJxqKfCIjfpEOOBd+Hd8Xbf31m9Lv8k+Da18VQpMiMsjZo3QrU
	g0zT07+wyA6z9LWL4/up2NQmxh7EVr8dpWnMtHH+sqIBVqS8YTEunMPJqv3+FaXz0Y/lDOot2Cs
	dewod/xS6RHxc/19qPoZ83GqwY4A+P0Bd4Jw73/z1S8UMtk/XCwMzhNo8ApzhRRol6DxX7PonUG
	tLvFTq5zokAPmeUArLjKw1aEilzcUTlacg3NMm4p8qOq/O5yfhhtYR0HJP3o4kW3jb45gsJS+Z9
	A8x+2ELIJNb2bK9jZ3q6slvif3W0J+4i5E52NckocEVIp27Xj+vrRrmI0/kwWWBJjwjPqbRvkvi
	zWSGFJEcJvOQuuCQPUMTdVjbnFCLIbYsOmSnN3mBxRrUXN1WLoYAc+vw/SFixew7cg24B6lY1qh
	sshtqgJZQDO2eR8wQYBXA5rSYRdLaPPpLI1p/OYksIKfYzmoHOUqPbWeVeugywzhWI9Vlkg1MIw
	asgCw==
X-Received: by 2002:a05:690e:1915:b0:680:a818:5791 with SMTP id
 956f58d0204a3-680a81857e1mr808223d50.113.1797435380822; Wed, 16 Dec 2026
 07:36:20 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
 <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com> <TYCPR01MB120215FE27348986EDF7D8E4CA05E2@TYCPR01MB12021.jpnprd01.prod.outlook.com>
In-Reply-To: <TYCPR01MB120215FE27348986EDF7D8E4CA05E2@TYCPR01MB12021.jpnprd01.prod.outlook.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 16 Dec 2026 10:36:09 -0500
X-Gm-Features: Aa3M54rUJKaoy78TOWJRMO1VffPF9C1rchijykL4rUROCNzv9YqFPyMYzeCP00Y
Message-ID: <CABBYNZK9wN0PH7pA5Fb8wsE37HQX21jhbcOvK91sRC7dynVzqQ@mail.gmail.com>
Subject: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
To: liao ken <lparam@live.com>
Cc: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liao,

On Wed, Dec 16, 2026 at 9:59=E2=80=AFAM liao ken <lparam@live.com> wrote:
>
> Hi,
>
> Thanks for the reply. To clarify, the HCI_CONN_ENCRYPT check was only a
> quick local workaround to confirm the regression on my hardware without
> reopening unauthenticated access -- I wasn't suggesting that encrypted
> vs. unencrypted links should have different MTUsig limits upstream.
>
> If the main concern is latency buildup / amplification from packing many
> commands into a single BR/EDR signaling packet, it may be worth noting
> that what Huawei FreeBuds 3 sends is a *single* command (one L2CAP Echo
> Request with a 64-byte payload, 68 bytes total), not multiple nested
> commands.
>
> Since 48 octets is the minimum MTUsig in the spec rather than a strict
> maximum, would it make more sense to bound the number of commands
> processed per signaling packet in the l2cap_sig_channel() loop (and/or
> raise L2CAP_SIG_MTU above 48, e.g., to 128 or 672)? That would directly
> prevent multi-command amplification on both encrypted and unencrypted
> links without breaking devices that send a single >48-byte Echo Request.

I guess there is no error code to notify the remote end that it can
only combine a certain number of commands; that would definitely be
better, which is why we limited it by MTU. But I think it wouldn't be
interoperable with devices that have no idea the new error exists so
we would probably have similar problems with devices that nest
multiple commands.

Btw, I have no idea why someone would send an Echo command, or why
that would cause a disconnection if it's rejected for the valid reason
of an unsupported MTU. As far as I can remember, no profile uses Echo
commands; it's more of a low-level testing command that we don't even
allow userspace to send as a client.

> I'm happy to test any patch you prefer on the FreeBuds 3 here.

Or perhaps contact them saying Echo commands shall not be used in productio=
n?

> Thanks!
>
> ________________________________________
> =E5=8F=91=E4=BB=B6=E4=BA=BA: Luiz Augusto von Dentz <luiz.dentz@gmail.com=
>
> =E5=8F=91=E9=80=81=E6=97=B6=E9=97=B4: 2026=E5=B9=B412=E6=9C=8815=E6=97=A5=
 21:58
> =E6=94=B6=E4=BB=B6=E4=BA=BA: liao ken
> =E6=8A=84=E9=80=81: linux-bluetooth@vger.kernel.org; regressions@lists.li=
nux.dev
> =E4=B8=BB=E9=A2=98: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) c=
heck breaks Huawei FreeBuds 3
>
> Hi,
>
> On Sun, Dec 13, 2026 at 12:49=E2=80=AFAM liao ken <lparam@live.com> wrote=
:
> >
> > Hi,
> >
> > After upgrading to a kernel containing the commit:
> >
> >   Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
> >
> > my Huawei FreeBuds 3 headphones can no longer stay connected and audio
> > playback is completely broken (endless connect/disconnect loop).
> >
> > Environment:
> > - OS: Ubuntu 24.04.5 LTS, BlueZ 5.72, PipeWire 1.0.5
> > - Adapter: Intel AX201 Bluetooth (8087:0026, ibt-1040-4150.sfi v60-48.2=
3)
> > - Last known good kernel: Ubuntu 6.8.0-142-generic (also 6.8.0-144-gene=
ric)
> > - Broken kernels: Ubuntu 6.8.0-146-generic, Ubuntu HWE 7.0.0-44-generic=
 (7.0.14)
> >
> > Symptoms & HCI/L2CAP trace:
> > Right after ACL authentication and encryption succeed (Encryption Chang=
e [v1]),
> > the Huawei FreeBuds 3 sends an L2CAP Echo Request on CID 0x0001 with L2=
CAP
> > length 68 bytes (command payload 64 bytes):
> >
> >   1. FreeBuds 3 -> Host:
> >      L2CAP Signaling Channel (0x0001), Length: 68
> >      Echo Request (0x08), Identifier: 0x81, Command Length: 64
> >
> >   2. Host -> FreeBuds 3:
> >      L2CAP Signaling Channel (0x0001), Length: 8
> >      Command Reject (0x01), Identifier: 0x81
> >      Reason: Signaling MTU exceeded (0x0001), Maximum Signalling MTU: 4=
8
> >
> >   3. ~230 ms later:
> >      HCI Disconnect Complete (0x05)
> >      Reason: Remote User Terminated Connection (0x13)
>
> Device seems unable to process that the MTU is 48 even though we
> inform it when rejecting. This might be because it doesn't understand
> Reason 0x01 or something. We could raise the MTU to match 68 octets,
> but other devices might require even higher MTUs.
>
> > In bluetoothd logs, A2DP/AVCTP/HFP all fail with:
> >   profiles/audio/a2dp.c:connect_cb() HUP or ERR on socket: Connection r=
eset by peer (104)
> >   profiles/audio/avctp.c:avctp_connect_cb() HUP or ERR on socket: Conne=
ction reset by peer (104)
> >
> > Verification:
> > I rebuilt bluetooth.ko for 7.0.0-44-generic with the following one-line
> > workaround in net/bluetooth/l2cap_core.c (l2cap_sig_channel):
> >
> > -       if (skb->len > L2CAP_SIG_MTU) {
> > +       if (skb->len > L2CAP_SIG_MTU &&
> > +           !test_bit(HCI_CONN_ENCRYPT, &hcon->flags)) {
>
> Ok, so the reasoning for this change is that if the device is paired,
> we can trust it won't nest commands? Afaik, the original problem that
> the commit "Bluetooth: L2CAP: reject BR/EDR signaling packets over
> MTUsig" tried to fix was the latency buildup from processing multiple
> commands in a single command, which is allowed in BR/EDR. Therefore, a
> bigger MTU allows more commands to be nested. Is this suggesting
> different MTUs for encrypted versus unencrypted links?
>
> > With this change, FreeBuds 3 connects immediately and A2DP audio works
> > stably again, while unencrypted/unauthenticated oversized signaling
> > packets are still rejected.
> >
> > Would it make sense upstream to either restrict the 48-byte MTUsig chec=
k
> > to unencrypted links, or raise the accepted BR/EDR signaling MTU above
> > the 48-byte minimum so existing devices like Huawei FreeBuds 3 do not
> > regress?
> >
> > #regzbot introduced: Bluetooth: L2CAP: reject BR/EDR signaling packets =
over MTUsig
> >
> > Thanks!
>
>
>
> --
> Luiz Augusto von Dentz



--=20
Luiz Augusto von Dentz
