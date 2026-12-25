Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195630;
	b=bYuUaC83UClYkZPzNyi5CymfyPAZZWev8dI9mH18elUADoz4Nz5y0hbxFabaUkXWbyro
	 6GAU8jzmdmOpfMh4Ua+4q62/bydx2UmMARZu4BDrfOU6bokjtKitWklfYBa7C31AmNXzO
	 cdJwGSrAYRo9DSS6JHKDEau3TYxCYSR12AEXAPB3ZLUB+YS0krchE9zy1Gp26P6pIZ8sn
	 ErKBRV6HovaC/GFzlPdb2Hlvc5uY2zq112Se2uMpccp0rT05jfWJoih34fV1/DiKytAYl
	 5Cd28xhPybb7F896b5HPUmvLZC3B9mn8QjtbeCFX/+2Rj7WZteUCzSP5g9rjGANfULg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
	b=KgB2DgLCU7hQ1UrdokduIxW7nLyavOrScQItM2nMkNqIucEZhCEVJP+Ts7k6waXSz1xM
	 Im1JQvkJN8mWaJb0cjBOJSp5uB7/oqjnLwIQd5ClKUm51SQqEdYPCGeTHrwrmjZe/oLKD
	 +4XJhf7Ic40vHmv/qQeIuj3AV19+qMxqyMDmXLSqI7g16reMlfFNEIUVBe3uv4hEz+Oaq
	 xv2LIL527JReetv5SDNnp+yxbY55Uh6mthUplpqJSDxEoyFqh+fVI63eTMlrNtPLGyFHp
	 Ha6N3sxbao677WmeumD7swosL8ahsE2OaVkabm50ARNocsPaGO+1kiE3InkezTJ/7tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F5y/bX1t";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42250606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 10:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42250606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5y/bX1t
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3c344338b16so29284081fa.0
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 02:47:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195628; cv=none;
        d=google.com; s=arc-20260327;
        b=rP/NuzyOiCfi7jHJ4OJd1bWysHzzyxkl8NxmY/8gCOFEDGz6QXhoHJ9IRPhw/xPWsg
         QOj1hpcB+bNsoN1/q9kb2GfJtv+LbJcUvhO1xu7sLWgxbplVcE+1pIaUCyJR3HMR731q
         Zpr1B89qQApkMhSzhPOLCetFcr4aMMYbC6unMtuzkmaJTRZ54g33Uojt52q+NWYo5YCh
         HpBrBtpmoIjtxLTD/sT8t40ZY2U2q9pKsLUaoKA4/8YWkeuaj/L11OUNv9XLM2Q8va0I
         /bc+0PS54jFao13g4VTtMMRQHGiFxHtTevz6IzCwT0UQgrgjOIltPY8eprbQuPQ8lXRH
         rvhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        fh=jdgTG9zlhJDZ5WZUnkfsuZfYZJzAfa/Hn/q7t1CccSI=;
        b=jA3i/KbwRxnndhr3xqo5goTXV4n8dpQq8oSGDa5+TKs4njoNCHTpxoTAiGu5RNMNg5
         poOigyx3CYR1rQ/NQ+MsZyNi+fcCaIHg8+np/hj6YNnNT64Infm5CQhw0YwO0x6eY+dT
         /lishv9+9Eg4ofOhhgeyZO5VcuTwKYA3hyMmiPc6Omw44g7AlUQDtQQm3yDpaGIwvvUf
         WAIw96EJTOGFxwQU6QFkBiWl3TqK3Cl14J4wy5PlGaUucDWd+PVnERWgNUz5Ec9Zz9AJ
         zKy0ABevRlMmwH3dYk8K2wyeNRV9fjqJYDoV3rJQAVRGycUhh7OuuS4/f+DotbtKwdhN
         uiCQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195628; x=1798800428; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=F5y/bX1tcTJckMqKhMTkq5aLRheKwBvbmOJyyW1lESDK0hxlmvupm0Aw//qfpaA/zQ
         fIsQon1M00A0vHxlSlN5ZaMrESDAjCjjKgHwY014W5iURSiQQy9eVasICATx4sGHzezn
         YpJc7+yILWk2nb4818C66zkExKJWWvQZNVae4HtF10VApeMHk3wEBNFQMb3FKvkVpisw
         tnTaA2G1QqmA7orwZG2OUFu1qJDyNtEvz1QzP7wKgbwYthChvJkxF0X2906ScvRxDVse
         Ii1MJkdPtBU7IQj4Ot51wVWN+WIeRUkx6auS9pA5jOSChz9C8ga5pzjueSXVtf0wTra+
         DefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195628; x=1798800428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zZzNqlSFQekWuImyhOPpgL2XrK3Ifr5WsLzvN13UsI=;
        b=vRrmoA/295+RJVXlJbEDKXyqtfx1oqKSDgbOvZhXh9Wwxby8S4KLeiaFHK7dHT43Db
         WHBeh6NcWLU1cr0lSKbGRvBiHo/p8rE0BhTosntLP8TKblOf+UA+d4qNYQLrxGCVYQXh
         DVZ7YW9/8Qe6oXg/Yhe+99f9x3u+JDu/BFJYDiiEgTbZ5lVFEnhl+bZxqIoXUD0xnWt4
         /rYhU/iNuOypxqfwHuAI04Tfmtg6gszglTSlJ/NAbCWm+ye5V0VKJnwUPX0b1A2Mma+S
         mcT5Id+z6Y0Kxuno5K6wUjheM6VvHVNtI9tRjF2LsdgHVV+cK/RHfta6Q6Qc6wQ4oZq8
         locA==
X-Forwarded-Encrypted: i=1; AL+hErHfpL7nB6XzkVN3CfPi2H+NGwQkdaJfOqYykeq07P3v5oZycslweZoZsja3pGBfni/rPgeuxIdNvUrIwg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF2wFMh0viWLW7qO3wddej7zC0mQNcrlmZ5AlTYIFP5+g1LZH/y
	o0LMgShI/2iTkBSCkg76rjAQD9jHpv9rAR8Dup4cbLE3noxtB9hzoqpLaf6nZJiApBxzdthIn2T
	Gc8onbqEWEYt0RDs4Xx7QXVOLEN8Bh+0=
X-Gm-Gg: AZFdTZcId2B0Q5YnnFUOyQXzPZx1RcrLYWsf3BdJ0Z/V7dhflRzcDbRnI9iTuLyWASf
	kA99rxSFyLSNjuQlNFJNGUNM8w1fK8gGz9tn/JeoTTqhK6aXNOtVlnv0A24XJGNwdVaFWIQ5rAD
	H+jL9R2ohNfS/TD+8GdbCNiaMR4qa5XgvTUFfH8R2Lh8VOnTHm3i5nBFklao3h2AIb5lCtepgG/
	7c+qrcdkEAbU3avWuMDmZMM6gA839zZ3wt2MzDOA2xmnB11tOXFx5LjBNhbi+MLAX2g8kI17ie2
	nKneByjoWucqDQbaz0raWKiJmJoHzK4T5mB05C19ozKzbL2XXdunKh34R+6wWehMBwvL/3I1UYU
	LMMVLQ6sPth289bLERmxl/9Pf0j5HxO0SZYHg1UvX6NzMhL7ISmH5M8dLfqo77mhTW/Cs2Ldojl
	jYXydE3CGLQmCH5nxYB5HQu7xGvEJx0sFy4CgBMhFzdi866HuWNRdMl/UIWRzsGEAFtt5Q3+xX/
	ObKzU5IWTaL
X-Received: by 2002:a05:651c:1504:b0:3c6:aac7:6712 with SMTP id
 38308e7fff4ca-3c6aac77071mr2392031fa.9.1798195627950; Fri, 25 Dec 2026
 02:47:07 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
 <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
In-Reply-To: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Fri, 25 Dec 2026 19:46:30 +0900
X-Gm-Features: Aa3M54p37trOfY7jlqCkuuYKxlTRxnYlyHl2j_Ece_YchpFv1p0jyRLNK6UjcZQ
Message-ID: <CABxCQKu2+3MD04exiPN9PHWTKnfW_F4-CbXR+N1Ah9m7Qm2QHA@mail.gmail.com>
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	Yuan Yao <yaoyuan0329os@gmail.com>, yaoyuan@linux.alibaba.com, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?

No, they don't. The TrackPoint firmware team confirmed that JYT_NDT
supports neither press-to-select nor the 0xe2 0x2c read. They expect the
device to reply 0xfe to it, and 0xfc if the byte is sent again. The
firmware is not
shared with the other vendors, so limiting the change to JYT_NDT looks righ=
t.

I see exactly that on a ThinkPad X1 2-in-1 Gen 11 (JYT_NDT, firmware
0xa1, 7.4.0+ without your patch):

  2c -> i8042 (parameter)
  fe <- i8042 (interrupt, 1, 12)
  2c -> i8042 (parameter)
  fc <- i8042 (interrupt, 1, 12)

It was the same in 100 s2idle cycles and 200 serio reconnects. Every comman=
d
got a reply within 5 ms. There were no lost ACKs, no "Failed to enable mous=
e"
and no lost synchronization, so I could not reproduce Malte's failure here.

Malte's system reports the same firmware ID, but replies 0xfa to 0x2c
and then sends no data, so the read times out after 500 ms. I have asked
the firmware team why, and also whether a reset is required after
s2idle. Until they answer, I can't say if dropping the read is enough,
or if psmouse_reset() is needed as well.

The __psmouse_reconnect() change looks right to me. I have one question
about psmouse_connect(), which also ignores the return value of
psmouse_activate(). If the reconnect fails, serio probes the port again
and we end up there. If the ACK for 0xf4 is lost at that point too, the
port stays bound in PSMOUSE_CMD_MODE and there is no further retry.

Do you think this should be handled as well, for example by retrying the
enable command once or twice? It could also be a separate patch, as it
is not specific to this TrackPoint.

Regards,

Vishnu

On Fri, Dec 25, 2026 at 2:34=E2=80=AFPM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Hi Malte,
>
> On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> > Hi,
> >
> > I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default wit=
h
> > i8042 debugging enabled.
> >
> > The attached log includes four s2idle cycles. After the third resume, i=
t
> > reports:
> >
> >    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/seri=
o1
> >
> > The preceding f4 command has no acknowledgement in that sequence. After
> > another suspend/resume, the TrackPoint worked again without
> > unbinding/rebinding.
> >
> > I haven=E2=80=99t tested the proposed patch yet. This capture is from 7=
.3.9
> > rather than the requested 7.3.8; would it be useful for investigating
> > the same regression? I had difficulties downgrading my systems kernel
> > version, so I would prefer keeping to my current version, if possible.
>
> Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.
>
> The i8042 trace was very helpful. On all four resumes, reading
> press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
> never returns a data byte, hitting the 500 ms timeout every time. Right
> after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
> 0xf4.
>
> On top of that, __psmouse_reconnect() currently ignores
> psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
> with timeout resync disabled, so the truncated 2-byte packet on the
> first touch after cycle 3 shifts all subsequent packets off by one byte.
>
> Vishnu, do you happen to know if JYT_NDT TrackPoints support
> press-to-select at all?
>
> Malte, could you please give the test patch at the bottom a spin on
> 7.3.9? It drops press-to-select on JYT_NDT and makes
> __psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
> without psmouse_reset() first to see if stopping the 0xe2 0x2c command
> is enough to eliminate the dropped ACKs. If it still fails, please
> capture i8042.debug=3D1 again.
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psm=
ouse-base.c
> --- a/drivers/input/mouse/psmouse-base.c
> +++ b/drivers/input/mouse/psmouse-base.c
> @@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio=
, bool fast_reconnect)
>          * PS/2 devices having SMBus companions should stay disabled
>          * on PS/2 side, in order to have SMBus part operable.
>          */
> -       if (!psmouse->protocol->smbus_companion)
> -               psmouse_activate(psmouse);
> +       if (!psmouse->protocol->smbus_companion && psmouse_activate(psmou=
se)) {
> +               psmouse_set_state(psmouse, PSMOUSE_IGNORE);
> +               goto out;
> +       }
>
>         rc =3D 0;
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/track=
point.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmou=
se *psmouse,
>
>         return tp->variant_id =3D=3D TP_VARIANT_IBM ||
>                 attr =3D=3D &psmouse_attr_sensitivity.dattr.attr ||
> -               attr =3D=3D &psmouse_attr_press_to_select.dattr.attr;
> +               (tp->variant_id !=3D TP_VARIANT_JYT_NDT &&
> +                attr =3D=3D &psmouse_attr_press_to_select.dattr.attr);
>  }
>
>  static umode_t trackpoint_is_attr_visible(struct kobject *kobj,



--=20

Regards,

      Vishnu Sankar
