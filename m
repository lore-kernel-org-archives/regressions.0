Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798284409;
	b=TiKzoN3MOO5CHwbzZzQR+rPLXhGjFfx+SzoIvBSAOjZ8MAORLZDzGZZKMC0DVUFac8vn
	 4gQWoC1vO2MdDpfGUS+XV6v1cbP2bqW3xpnhwSP/CS0SWpVST8BlXnFBXF4hKR/+Lo8cP
	 CRcEGNgmVkN91KbjqnLKmG1C7cxJiz9PlHO/MiG2aU7OuK6nSlMtWMV3fcdNrkPotQKSf
	 0Au1jzw1CWYhfjV8JHzex43EwiECWEnInWCU77AyDYXBytkHTtOwwhaaAkFODjagSLtop
	 u/T0yYdi015dnB+um3PB1IuEF05pYhUINz6VvAJo8Y+6QVMGB1Ww6G1bZyMw7ApbzcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
	b=EfxG397asQuQ1TfitFhx6ptSZByxM+WBA/XzfX/3X7PXaBU6NkZKpOZ58XLQ6XiAnQcb
	 W1pRW3JMA2W6B+qQ9e/zV4aKEHm7wh+hRCg9BJ2jsyQ82qZYaMhYgdgIxWo/CAA+iv9Qe
	 UpknG4RqkWti2sd7AguF8Tfc9VaGWQodeIwgu4eig+YuA0/sDlo9n8jqgjTK3eM+2b2sX
	 AsRCX7L/+scVSk0s+t7nTWSvIJ6jy10e5THWW+9Ek8lrn/E1LAk1kyMuBlXoRl/PJZF3a
	 0j0r9BgOqTSSxbAPf5hgqocN7FY1lkVlU3W9GKMpMDS75DvjGGHD1W0IxztWi1Jte1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzQ+18J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E98606A31A
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 11:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzQ+18J
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so3637417d50.0
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 03:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798284408; cv=none;
        d=google.com; s=arc-20260327;
        b=SQQkn09woz8bjQykssQmPKtqco+VsYtu1RKcnifQaoOrElyVZw8ml3kDrlYR7zjxnN
         h8UZ/LsBZ3bYxDXponCtTiKUO1RROFGwQ0bCGGhSB864sA2E3oYpLzvD7JB4VDiWB7Rw
         jOLgxfvgqsr7pd0xV6B3/t94j3EbD4X8BZ6esriba6Iq5EvWWhAKU5LRhJ6izs4Sh4/E
         LozFZriiSQbvYhQKaZzfIJN1kQPdZblybDgigaJ5o0bg6LyCDXiTqfSGBZzXPfdAyf5K
         FCVbi/9dGFtXsjP+Ojasp8LFW1wgAM/19emOikKbzCZ5Zb2BHZEY9nGKAT1LwxZoUT04
         /kSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        fh=Hh+HIDxFeUxBJ3lJyLzMyGEREXkNP0urILgO/CFMe3U=;
        b=iOPiyHLsp0Cc8WqUoRq0SMQJcfsHCzGLHXknc46WeGY1D+Tr/EZGuPmeq8NLX85mgr
         xHl/lZXWGD+hiVOepb4alzQOnuTxbwWGmeSC8LAISSZ3LlBQf/3wySdEQb9fVRT0hhAb
         y72rCSUwJxLKAPiBUy9p9NMKcKME+D51l9wlv/fhvcFHToZCk20/DjF1Mh4wx4l9eJEY
         EWQKTrj5tVqrqt0OGBtZ08m/Cp9RrDGRr310aYFWhZC5/6ok2rptIIKUBYU2q+h18VH4
         ZmBwd8pTahSPSJGaqjjDUAvKuhLvpcK5Dzski4Lg7TmWMlhd6ttApYuVzWsVj420cenW
         HYFA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284407; x=1798889207; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        b=zHzQ+18JjM63/vrA5lTDYGoLvhWoW7ezzK0yiPFzFaaWZPhTX5x2c74WLb4kgxf1JV
         GSXh1Z3kwqPAkmPnqkRyEGMHvZ+QuogCFejFTezVvAVEa8uekUy19F52UwLG0CoSIj51
         CXiaERF59pb+43fzz4VUcBqSgeZnufeIDe8uesxkJNfFTX3FBVmm8nqgZ8xbiTt4RyJq
         gikpuAPERwWAA5mPfZNdJyNjBFpdI4oOAyQNw2M+n2KLCK0zUmqN4ZNlWhXcv+yWKuhT
         Lv3O9PaicmGvoX3jz5CJ2ohaMYB3Y0/fkfJfD3LXax11gEXamZOo/bRsYDn+P5gV+Juh
         US3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284407; x=1798889207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feIfxKz1k6n96mDxSxlemJhGL3Ur2IU0nIKJpGpbS40=;
        b=kYpQD9DVr/f9AKet91+UFCWCR4wGlLMOPqTB0yytk920I/60jTV+VTqOu94MWTbwPi
         W0kZmVGlipLdwehIU7+1i+h5wbdDSyw3q2hsQ7wVA2Vva1SkWKni1m1s76wL9cJrwkeQ
         oCjMzYjhrFdCcQiXDNPX2GajUg7RYd/WJqONVb+593AzQzvRVmE9S25LJZxHin+mTxIw
         T6vhevcIldNFejvRZIPWegca0CFKFK4PNBb850853hLFdnTwtOhoWgEo6G+TBMjYJyLh
         igj+OH6zKWV0yDN/uUEeEHFrD2x/qyuVVjmvZCyd2slQXjvN3sHiL89bllkjqj7DqStz
         XksA==
X-Forwarded-Encrypted: i=1; AL+hErE7KgWOxeR2uNVE7oIe8K3uJMy9iZiHXNrOScCBZvKJO1vrgSVj4Zwu8HJQa743iSXr75sBgTpheu733A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFcBjlO2JmeVZ0FdCv/IXbVDwMRkXvjPjVqM+6mEkg2cikSCNZz
	8siKdMqPADaLaO+YsjwznqtvLnhbjmlpXAbJ0Jre+e+5KND0G8CzJ3GEi/QoknvRe8fBJOvMwVv
	9oODt4J4IyQ8yi8WCBItk8RXVl6mq954=
X-Gm-Gg: AZFdTZcQq7o15xwkLFJ7HV6cm0cPPEcgm9Hwioq0/8PbKs/8W8XZE1egjVwwV/uEfAj
	8ymgtagi5GPxvvYR9N88Y1HgZqUAQH7M/ifQ+4ZqRTv3L+RbmHSROo12Mewz2GP6aPFN+/roloW
	PFNf2efVh4LhhGhTqXmkznNFiuMLvf+iXgmwB8YQzOD5HOHPzZd3x++eB4GnqxkElth3q1Vxk2Y
	8J0wFTfQErTyBzgGWDeWXanBm3Fb69B/Ag88Lc07Aa+2xXH14PG9SAHlKF2poJhGCulbKeNSRA9
	Q9674kAwaFPZnOMBAPqXX9Vbq4i7VjQd0KhmnHkh+TM37b8hqqaNRS81u18gvcMC0n/jJhBs23U
	x/jJtdOjeYX+VEySmmIlSjHN7eFpFXIJXrlt+0M4R/PAkg5aMBZsQg27lEUrH457Ba3xfxwQfxp
	Q/0Vx76I80NIxBdC/ttBMSBXUoAXFOzhyJ6aDui1WtlBcZ5txF
X-Received: by 2002:a05:690e:11c3:b0:682:fd8:54a8 with SMTP id
 956f58d0204a3-6820fd85685mr3611307d50.32.1798284407544; Sat, 26 Dec 2026
 03:26:47 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
 <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
 <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
 <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com>
 <9e19c0580e8466a7b4a8130661c6e605@gmail.com> <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
 <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
In-Reply-To: <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Sat, 26 Dec 2026 13:26:36 +0200
X-Gm-Features: Aa3M54pn51UDIgXstW0Q0rAVRfCVNakuS9_8OHhRYqHrfdrRgN4FQ7C0a2nCw0M
Message-ID: <CA+zHp_a58ZhdUgnyyHBEWBUo=TmhN=wOf5+-pMGYwaba5nOUAQ@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Before adding a quirk, could you please try the 2-line patch below with
> your nosleep toggle test?

It works. With your patch, taps keep working after nosleep is set and
cleared, and every normal load I tried was good too.

Nosleep toggle test
-------------------
Same test as last time, on 7.3.9: only loads that started out good, six
taps, then nosleep set for 3 seconds and cleared (or nothing), then six
more taps. The order was random and I didn't know which one it was. Each
line is one load, counting full taps:

                                          before      after
  your patch, nosleep set and cleared     6 of 6      6 of 6
                                          6 of 6      6 of 6
                                          6 of 6      6 of 6
  your patch, left alone                  6 of 6      6 of 6
  no patch, nosleep set and cleared       6 of 6      0 of 6

Without the patch, that makes 4 of 4 loads that went bad after the
toggle, counting the 3 from my last mail.

Normal loads
------------
The toggle test only uses loads that start out good, so I also loaded
the driver 8 times with your patch and nothing else changed, and tapped
six times on each. This one wasn't blind. All 8 were good, 48 of 48 full
taps. With the 4 loads above, that is 12 of 12 good from the start. In my
earlier series without a patch, 21 of 32 loads with the defaults were.

The slow TrackPoint setup (0.3 s or more) that I saw on bad loads didn't
show up either: it took about 0.16 s on all 12.

doze_holdoff reads back as 0 with and without your patch, so the
register itself doesn't show the difference. That fits your idea that
writing the 0 overwrites something internal to the firmware.

So this laptop doesn't need the doze_holdoff=3D10 quirk with your patch. I
haven't tested suspend and resume, as I don't use it.

If you submit this patch, please add:

Reported-by: Naor Livne <naorlivne@gmail.com>
Tested-by: Naor Livne <naorlivne@gmail.com>

No problem about the tests, I'm glad InterTouch can stay. If you change
the patch, I'm happy to test the final version.

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=A9=D7=91=D7=AA, 26 =D7=91=
=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-4:03 =D7=9E=D7=90=D7=AA =E2=80=AADmitr=
y Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Fri, Dec 25, 2026 at 01:07:46PM +0200, naor livne wrote:
> > Setting and clearing nosleep on a good load
> > -------------------------------------------
> > To test this directly, I used the driver without your patch and only
> > loads that started out good. I tapped six times, then the script set
> > nosleep for 3 seconds and cleared it again, or did nothing, and I tappe=
d
> > six more times. I didn't know which one it was:
> >
> >                                        before      after
> >   nosleep set and cleared              6 of 6      0 of 6
> >                                        5 of 6      1 of 6
> >                                        6 of 6      0 of 6
> >   left alone                           6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> >   set and cleared, doze_holdoff=3D10     6 of 6      6 of 6
> >                                        6 of 6      6 of 6
> ...
> > Setting doze_holdoff to 10 while the driver loads, and leaving it there=
,
> > has worked on every load so far: 20 of 20, including the two above wher=
e
> > nosleep was set and cleared. Would setting power_management.doze_holdof=
f
> > for this touchpad be acceptable? I'm happy to test a patch, or to send
> > one myself if you prefer.
>
> Sorry for making you run so many tests, I would really like to get
> InterTouch working instead of simply reverting the commit.
>
> Before adding a quirk, could you please try the 2-line patch below with
> your nosleep toggle test? Even when platform data does not override
> doze_holdoff, rmi_f01_config() still writes the 0 it read back to the
> doze_holdoff register during probe, which can overwrite
> firmware-internal holdoff state with 0. If skipping that write keeps
> taps working across the nosleep toggle, we can fix rmi_f01.c directly.
>
> If clearing nosleep still breaks it, then setting
> power_management.doze_holdoff =3D 10 for board_id 3471 (covering LEN205b,
> LEN2068, LEN2072, and LEN2073) looks like the right fix. Feel free to
> send a patch, or I can put one together depending on the result.
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
> --- a/drivers/input/rmi4/rmi_f01.c
> +++ b/drivers/input/rmi4/rmi_f01.c
> @@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
>                 }
>         }
>
> -       if (f01->properties.has_adjustable_doze_holdoff) {
> +       if (f01->properties.has_adjustable_doze_holdoff &&
> +           f01->device_control.doze_holdoff) {
>                 error =3D rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
>                                   f01->device_control.doze_holdoff);
>                 if (error) {
