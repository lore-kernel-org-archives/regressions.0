Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798196880;
	b=DNJhj/qwx7pbrcoQ7SWvTrF2S6mRHxIdsTShfUGI2RamH5L6KRfGTZeoTi2cYtsgAM3t
	 1KnlitKzS238q73GMqtSD3ME3dM09fwUODeVsOj6WhDoYEF8qISYGjmCl12Nf6q/YYYJa
	 e0F8MbaX7cGqg//HKwn3/vI2a6GT7BmCV2eQRghOIGcRtba0lI69isEaJSwZ38ACN8K3U
	 d+HM8/aqrx5Gt7uCqPfyq7J2nhLBRBtpJtVeFU8q4A3S0dvhLrlpKJGxPwJ68WOO2xphS
	 kduj7Gq6DcaFtK8N7iX3ZHymcggRxd4I4hTr+KbzskaOxTjrutcRUusWVt9GObnO0eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
	b=jLa4n2GXtsYPcqrtMJD+5Urx4R9RAtcf/aXvF6BvBAlvZQSaaLZH+TXzPluqMev1wsIw
	 J+5jivYssOrSnPHckQxaANjau8n2usw2m20wL7SUA9qb1UEcojXr49/r52WT0OLQKcdW/
	 m0ufuGXZ4HORNkvfJCNPbheznzu/QgG0eE6qrHtRPdiGBEefNhh/e/C2eQGemILvE0lDw
	 ZH0+SlU7cOMtMPE218ndeXwV6clBUVihAWtrBRb5vxm9kaSynlxrRYeKXfwCXkfX+BhxH
	 r2NxkKNLcJhlKZW7f8aplM+BRimID6CDWjXJPUnQnKnVbCN/N7iY/wROH5Bouw/Jg+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQogYe5O;
	arc=fail smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A8F606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 11:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQogYe5O
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8e3244f6cso32091177b3.1
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 03:07:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196879; cv=none;
        d=google.com; s=arc-20260327;
        b=FrpDDKdVm6ao9kbaurmynMwKNQWqZoYrs4yvJOz2+tRsz2v7t16uuieUrfanevrnwU
         5Q0NNRdC5IaZR1FhY3LYat3RrpYa0ljRgNQaN13Bb9dxHoClRiMqQCiZ4bFpI5jDAuJE
         Rz1wVMY0MdTO/lVSS1szu20zFF9G0d3l2di2C5rP8C92cGxxP7/japnUJhoplna/7Hnj
         IK8PM9dD8NVvhHsdhsongTqDkhGcLT/bD9R/aorvZIVHMGFPufzwyKf2ss/hmGhQEySf
         H1zvVISjasA+ubbAjIkpR6pFfvXmHX+Smxs+j8wA4V7OIJqBDcAwiyrSIYG3o5P87h1x
         lKxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        fh=dN6zYYkEXGvd6dxIE3N6yzl2epWlbZRRPX/WJuoQU54=;
        b=Z+rd/Ph81lDl+PG/QKdbSlJHA0RoQQqRCr+urSrJ1QUEz3mupiDvOgpgKcnjsPOSCX
         TBaV3ElWb00/YOo4bweJNwzBZ4h/CLcafAk4OIOzkXHEfVktuf8Gw3a9W4JuHGthqbwM
         HNa5v6W4hrXWh6ZWX2PRnvMwf3chxzwKocZNoaWK3a0XL9l8fzxdJBcyuthAAZAREuAg
         dp+h/iSw7byRsXTKV69kp090o22DTDgZ9KBDJhsXuOESQ/Enl5n/Pfm1Pf36QIT5irLd
         v0pNmq+pHWNVIBdAHCQkCd008OVAr9dmLj9fXAutzDbKQRAd9RtYLqkjRjhhQIIbb9j5
         wMwQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196879; x=1798801679; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        b=ZQogYe5OkTMfGtrEi72ikHPtbfBqGb53nfSZDXoJ+yVa+VEWmVI0m7D6j/YyUY1Qsh
         cVb8BUiCzmVZlF5YSzbxk9OyZavOF7ewrvONXqA8BPE7mdiHFm6w70c1dO1iupztbcca
         S8Q6GjLPYCDaTt6WY87VuMf9I6rLFTD6MudsDW0aKJO2wbwtaWjgvDc8YXn6YsNL6AJA
         QzIIuXc5SZhk6Yj63emRJ6gFuBPz1k0I4WAqBXVFXK49XrU9SIsmrF9nKc190ly+E4Hx
         6Wew/HjgDkNKJcyHMxtZJTTbZWm/CUffDhG2E8Kn4e7wpM8gLWfiv3goMNuZYYNLSDJE
         lofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196879; x=1798801679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        b=k4PNGBZo8+CEaBwHMG5mMs02AjU3y4qkhTjQO9Lf53WGAGO0vMdxopSaafcr+u480x
         h30LkKdw3oBnjXQk4L4eGqbHo8aIm4zkV3IMM2NHmf3C7NTYC7M86kQo5ZvONRzDlXVR
         /qZDmFfJjak/5hbNAXETJefBsHDLy1shDm/nVwTuHc6fZOEh4qIfusy3m0nPBSSekxkY
         JX11OQBWrgo428HG39Tz73v19HTg88paoHhBzmImkoU3Uj7S5Q/FIwK+hQp79/F1IVLn
         lEHDzXrJuNXojscFg5O7jthcsSL9tmwYZSQnMrEKyHgzJnom0s7Fo+VbO0DGS4PzNxQw
         vaMg==
X-Forwarded-Encrypted: i=1; AL+hErEq81CLE7MCCChQKZDDIkLr8/4THt/InAOtMMVVbdaLNPXRR7cCwbN2yg1uZ+j3OkpWjxw+ZXvs+9I90A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEqv+mqM+UfPwdOPhYbUfqwXZxrCkbQjQY2xooXa7id0jTQknHV
	llUviT26bXS2sT0lVFyNuFSPZ+5umkOE5eJlC3jvaAu9ac9eeYh4H2xLBaAfWeDA2DQncg7l5CE
	BnaltOB1g7Qirrs6zKtUZHkK9SzKMc5g=
X-Gm-Gg: AZFdTZe9PRRsEVLaF3iD4RB5GR23TV0NqulEwJIBIZY0YFesmnNAKPd5/D7eLTyqiPQ
	13N2fgSDobYx6JQPzqSaW05V21+ZFzCQ7TWf5pQRogaXfcEOXKHCXCohHoXHh0JxHLq8OVPWvgi
	4vmnz5i63jqOt/ymCCby5r8iBd+lBP26YBhWoEU9eMuRGcuXrmgX5d0Q7ick83aEfF7BTh+gfS3
	GctiP1HbBJ0X0Tb2kuO8tqfgBxSesUXkCeURZgPU1Tigar1LCYRb1355Ewks1KRmtVwnQqvday4
	SA85DmLzl7+NJO2EigHbocp676o0O4Q396SoAjN76flChQL0yW+lcX/fo/t+UwBb8DO0Ra38xJf
	nsbZz4hNxZv2SCcba1TW72u7Jf0kkEGyhuUuBpFts8Ap3IAvL4SRrExD4S0fQPbSQSg4hsLDpH7
	51n8QIBE/0YkN1Y8e+672N5tkVDAu/oIa0ygBmYfBRbEPheQNx
X-Received: by 2002:a05:690c:60c5:b0:8b8:f2cc:dc38 with SMTP id
 00721157ae682-8b919386decmr40125417b3.62.1798196879000; Fri, 25 Dec 2026
 03:07:59 -0800 (PST)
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
 <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com> <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
In-Reply-To: <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Fri, 25 Dec 2026 13:07:46 +0200
X-Gm-Features: Aa3M54pdWThHL2hhGknPX-lw7Bgrpx1SOtUqOvHr70q92wYz0-vs3JZ8Jhv29tw
Message-ID: <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Could you please give the patch at the bottom a spin?

It doesn't help here, and it looks like clearing the nosleep bit again
is what puts the pad in the bad state. Keeping doze_holdoff at 10
prevents that.

Your patch
----------
I applied it to 7.3.9 with nothing else changed, and stopped after two
loads because both were bad. The single taps were 3 seconds apart, as
before:

                                       bad loads   full taps
  your patch                           2 of 2      4 of 12
  nosleep cleared 0.5 s after setup    2 of 2      4 of 12
  nosleep cleared 3 s after setup      2 of 2      2 of 12

"Full" means more than a single frame. The last two rows are your patch
changed to keep nosleep set for longer, in case it was cleared too early
for the TrackPoint setup. That setup was fast on those four loads (about
0.16 s), but they were bad anyway.

Right after that I ran 12 loads without your patch, in random order: 4
with the defaults, 4 with doze_holdoff=3D10 and 4 with doze_holdoff=3D10 se=
t
back to 0 after setup. All 12 were good, so it wasn't just a bad day.

Setting and clearing nosleep on a good load
-------------------------------------------
To test this directly, I used the driver without your patch and only
loads that started out good. I tapped six times, then the script set
nosleep for 3 seconds and cleared it again, or did nothing, and I tapped
six more times. I didn't know which one it was:

                                       before      after
  nosleep set and cleared              6 of 6      0 of 6
                                       5 of 6      1 of 6
                                       6 of 6      0 of 6
  left alone                           6 of 6      6 of 6
                                       6 of 6      6 of 6
                                       6 of 6      6 of 6
  set and cleared, doze_holdoff=3D10     6 of 6      6 of 6
                                       6 of 6      6 of 6

Each line is one load, counting full taps. So a good load can turn bad
without a reload or a reset, and doze_holdoff=3D10 prevented it both
times.

That means the suggestion in my last mail, to keep the pad awake only
during setup with the nosleep bit, was wrong. What I had tested that way
was doze_holdoff: 10 during setup, then back to 0, which still works. In
my nosleep tests the bit stayed set the whole time I was tapping, so I
never saw what happens when it is cleared.

Your questions
--------------
> Also, on a bad load without the patch, does setting
> RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again

Yes, but only while it is set. On one load that was bad from the start,
without reloading, full taps were:

  as loaded          1 of 6
  nosleep set        6 of 6
  nosleep cleared    2 of 6

> do the F01 and F12 control registers read back the same as on a good
> load?

Yes. They were identical on two good loads and on that bad one, and also
on the loads that turned bad after clearing nosleep. The only gap is F12
ctrl19, where I read just the first 32 of its 67 bytes.

> does a suspend and resume cycle ever leave the pad in the bad state

I don't use suspend on this laptop, so I can't test that part.

What I would suggest
--------------------
Since setting nosleep makes a bad load work, the problem seems to be in
how the pad dozes. My guess is that it gets into the bad state when it
goes from awake to dozing with doze_holdoff=3D0. With the default settings
that would only go wrong on some loads, and clearing nosleep seems to
trigger it every time. I can't explain why normal dozing after each tap
doesn't do the same.

Setting doze_holdoff to 10 while the driver loads, and leaving it there,
has worked on every load so far: 20 of 20, including the two above where
nosleep was set and cleared. Would setting power_management.doze_holdoff
for this touchpad be acceptable? I'm happy to test a patch, or to send
one myself if you prefer.

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=95=D7=
=B3, 25 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-3:18 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Wed, Dec 23, 2026 at 03:52:30PM +0200, naor livne wrote:
> > So the same doze_holdoff=3D10 gives different results depending on when=
 it
> > is set:
> >
> >   set at load and kept at 10       84 of 84 (14 loads, in my last mail)
> >   set at load, then back to 0      90 of 90 (15 loads)
> >   set later, on a bad load         7 of 12 (2 loads)
> >
> > So my guess is that the pad sometimes dozes at a bad moment while it is
> > being set up, and then stays in a bad state until the next load. If
> > that's right, keeping it awake only during setup (the probe and maybe a
> > few seconds after it, as in this test) might be enough, for example wit=
h
> > the nosleep bit. The firmware's own doze settings could stay as they ar=
e
> > afterwards. I haven't tested nosleep that way.
>
> Thanks for running those tests, that makes sense.
>
> Could you please give the patch at the bottom a spin? It keeps
> RMI_F01_CTRL0_NOSLEEP_BIT set across rmi_f01_probe() and function
> configuration (both on initial probe and resume/reset), then restores
> the normal ctrl0 value right after rmi_driver_process_config_requests()
> finishes. If keeping the pad awake strictly during RMI4 setup avoids the
> bad loads, we can fix this in the core without touching runtime power
> settings or adding per-device quirks.
>
> Also, on a bad load without the patch, does setting
> RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again, and do the
> F01 and F12 control registers read back the same as on a good load? And
> after a good load, does a suspend and resume cycle ever leave the pad in
> the bad state, since rmi_smb_resume() runs rmi_reset() and
> rmi_f01_config() again?
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/rmi4/rmi_driver.c b/drivers/input/rmi4/rmi_dri=
ver.c
> --- a/drivers/input/rmi4/rmi_driver.c
> +++ b/drivers/input/rmi4/rmi_driver.c
> @@ -115,14 +115,20 @@ static int rmi_driver_process_config_requests(struc=
t rmi_device *rmi_dev)
>  {
>         struct rmi_driver_data *data =3D dev_get_drvdata(&rmi_dev->dev);
>         struct rmi_function *entry;
> -       int retval;
> +       int retval =3D 0;
> +
> +       if (data->f01_container && data->f01_container->dev.driver)
> +               rmi_f01_set_nosleep(data->f01_container, true);
>
>         list_for_each_entry(entry, &data->function_list, node) {
>                 retval =3D configure_one_function(entry);
>                 if (retval < 0)
> -                       return retval;
> +                       break;
>         }
>
> -       return 0;
> +       if (data->f01_container && data->f01_container->dev.driver)
> +               rmi_f01_set_nosleep(data->f01_container, false);
> +
> +       return retval;
>  }
>
>  static int rmi_process_interrupt_requests(struct rmi_device *rmi_dev)
> diff --git a/drivers/input/rmi4/rmi_driver.h b/drivers/input/rmi4/rmi_dri=
ver.h
> --- a/drivers/input/rmi4/rmi_driver.h
> +++ b/drivers/input/rmi4/rmi_driver.h
> @@ -100,6 +100,7 @@ int rmi_initial_reset(struct rmi_device *rmi_dev, voi=
d *ctx,
>                       const struct pdt_entry *pdt);
>
>  const char *rmi_f01_get_product_ID(struct rmi_function *fn);
> +int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep);
>
>  #ifdef CONFIG_RMI4_F03
>  int rmi_f03_overwrite_button(struct rmi_function *fn, unsigned int butto=
n,
> diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
> --- a/drivers/input/rmi4/rmi_f01.c
> +++ b/drivers/input/rmi4/rmi_f01.c
> @@ -259,6 +259,23 @@ const char *rmi_f01_get_product_ID(struct rmi_functi=
on *fn)
>         return f01->properties.product_id;
>  }
>
> +int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep)
> +{
> +       struct f01_data *f01 =3D dev_get_drvdata(&fn->dev);
> +       u8 ctrl0 =3D f01->device_control.ctrl0;
> +       int error;
> +
> +       if (nosleep)
> +               ctrl0 |=3D RMI_F01_CTRL0_NOSLEEP_BIT;
> +
> +       error =3D rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0)=
;
> +       if (error)
> +               dev_warn(&fn->dev, "Failed to update nosleep (%d): %d\n",
> +                        nosleep, error);
> +
> +       return error;
> +}
> +
>  static ssize_t rmi_driver_manufacturer_id_show(struct device *dev,
>                                                struct device_attribute *d=
attr,
>                                                char *buf)
> @@ -441,7 +458,7 @@ static int rmi_f01_probe(struct rmi_function *fn)
>         f01->device_control.ctrl0 |=3D RMI_F01_CTRL0_CONFIGURED_BIT;
>
>         error =3D rmi_write(rmi_dev, fn->fd.control_base_addr,
> -                         f01->device_control.ctrl0);
> +                         f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLE=
EP_BIT);
>         if (error) {
>                 dev_err(&fn->dev, "Failed to write F01 control: %d\n", er=
ror);
>                 return error;
> @@ -587,7 +604,7 @@ static int rmi_f01_config(struct rmi_function *fn)
>         int error;
>
>         error =3D rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
> -                         f01->device_control.ctrl0);
> +                         f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLE=
EP_BIT);
>         if (error) {
>                 dev_err(&fn->dev,
>                         "Failed to write device_control register: %d\n", =
error);
