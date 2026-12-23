Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798029810;
	b=g+qoMxf2fHiKEWUsGwZJh5wR0BrOD8ruWHqWOAjYdIlnX2VFb/+FjAPul8wMOpGoxwG6
	 gLbZPIUscK+Rjla2wlFOM4sXYo+HY+anuk4ISHT252bx+oWSrJrc5JkmX0ZIaq/Z1IZ7d
	 mEsReaEf6eGHd0wi4BG29cz7lc1P+TCtGNfm2uAYXElbk7/tuCsTLktjulxEzddMzt7RX
	 sj6bAmxtY0IbS24yJn0NHGl83ih66sijZu1f4s6eYdAb8UDoGw5LxsxFKLy9QkvVFOaKE
	 FoPnylm73TPkq7HYFWEY6XV9CpLbxBBppjMf2Htff3avBD5L/UYZ28+Geo5DG2fiJ6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
	b=t5uYu8zJY1jPilruFxAbmUh+X4kp9ISOWoa8ACgldJURtOVR5tiS5hYpYp6o6hJgq5mc
	 flaskLDZH94rV6PQfxxHC8pzNOTdzmHDhp28iQ9JImwCLeSfowO85cpn1fKLJ/GZUEouQ
	 sO9n4Y5uOLlE2VJnUkQlJivgyQmv15PYpMhdlhGqtlPx6u9KEa9K1I/ylp1fXUX/8P3Gx
	 z7DUoRXXXymyFXdVVAIIb7DqQnJCE0wj1P13zgB3Hog4o0gwuvdyR2qKqMsH+bBP7q+dr
	 lP0cdE3shVi6pzN44REgOVT8I21WIubpLdmsKgcRkvfh2h6wDP53GAJwkx7IekcmTKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTVIYp8J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3F8606A31A
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 12:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTVIYp8J
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso15802917b3.1
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 04:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798029809; cv=none;
        d=google.com; s=arc-20260327;
        b=llaioeN7Z3FoaznukTfX/kYNWoSHcMV/8+2yEqGxjUOOdCAK46qpwPu+ns1JZDS0I+
         SDDK0HQzjbvzSXhMnzB8Vg77Kc8MeFj0+BuZEKLmIr6/i2hThgJuQe1+xTRyFZ7gNXzQ
         Gm5VAllsYF9IJkdgaAdtbRbX2v1nTJCvs2O6GHUZpYQc6L1lKAvaP9TGU0QFWNwgyIX3
         3b1goIjEl7uN9GBAeH9aK9FlpRW0Dt9yyo/nFzzSuwBR/XD8rFTcsVLFDd4It5HWML4y
         CZY30hZhXtUXe5obAsd4GAlDjXn3x7HJXRCSkMjBFeNG0CJEpPIiiSsSPRLC+PzImQ0m
         Y8sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        fh=J77u+zTxI/LkyLsOEneo99qFNqZ6CVuqoQYQnD6uwVo=;
        b=UQHS4JZyOT2WdcbtdisLnvtg/SEgRTWGPo6VXdkf57BzMQOGxqn0mRoseIk5bVKwJD
         xT/ds1x/vTEGusWn4PbUHKm7V8zrUIi8EqwdeSX1dxlH7eVSHoL5baNMww9cbd4sF30C
         Sv1mpPGi8vAsccMJAu3FUzVeWbrkpQb92xk0eRmMx+8383lRZm2RgrDogKJXfAoi3XPk
         rPEtqC+6BXpFozmQAs7AaesVGpsuPRHc4QadI3+Rwsvz7B5htRcCFVoVfdSSpkHRvmyw
         TDe8tUeWSMIcCUmTJd05soFE3+XgE0WmmtFPDCnt2q1K2Z9VoulzPwL2yDllkcAb+GXh
         NrSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029809; x=1798634609; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        b=NTVIYp8JM6C+kaklDfEXYJPeYViOhxQbwxgpYrd5LaA8On+V0ocCiLDKrEidpjMk9y
         KBbvH3/1ArZRX84+vM16iLuxT0sLSVNGZjVv2ZWgkY4PNXZZc6u5BASNH7iv/MvR4P24
         nRDJAI7HCIwyhDEviSkZq74SWtxmL4BSrEoFDPxLt86hBlk2KDOUdlSZbxAJfQb7ETAt
         aGmWDDRqX/kN3uwyT4DEJoXKtDhLlGGBSfcg1ARYBSTxB4mF/69Ym+sV0GW2gGQYJ4s6
         CPMAmEEoQoTbl4YlPtixetaGYra8IqiMLXiscxRgiTrWIQMeLYLWsGgINwLHhz0Fjy6s
         d88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029809; x=1798634609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COCqYzHqC9AwLFsSGT49xijLXvu7X9hXF57BZ8hEC60=;
        b=Kfa7d0UwC5LC1GKDUOqLM/NvTf2QQBsXARDxzrDc/7EvBOtG2U3/2JdhFKRYWru8Lq
         03fp/E3/FAVfgawabIbLRIz8Wh7qsIB/G3ACJ4b5WB+p5gd+8LhaBHZFjrtvxW21xnVe
         nOVAmWnTLj7RzXskdVxoiUNXh/E0XqbjT7g96c93N4EkPJRUdGP8eXc9WIZ1Zuru7PYk
         tmk/5t44KPQ1UNbu6cwT/YJS55RIUzPoJTt93HGSXWvETTPfyKHphWZ8CA+nwDGLtejA
         XUIWhObaNolR6Y5YQ8BQp+JEVJGR7LlcgCwkSLOzKvBKXlYwVTAjjMtv47cI/W8QU4Us
         KN3A==
X-Forwarded-Encrypted: i=1; AL+hErE9H7J6PNkggjOvH4o2EipTdVrFJPTWspzsbtuK/IXptXCN/uuakML+uMuX7YfHygZo+J/nPKpMTzEIjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFhbKR3FdhXV8GVjHAPU/dk2bxJAPruzO+H4r5pjrimY+fC2P6A
	is7eQwlQZvmS/b925mJq06xad6rAkE13Ig1++twTa1T2jxaQwCnlQg+IrTFSmVy0RW8dr43YFQ8
	AuKogUBzerGUoSoUJFYqrhbrovsLfOxk=
X-Gm-Gg: AZFdTZdIOCCR6R9tt+PYxDwQidb5UZs1d0yqqn5BdEx6bSfoXq41yCZdHTCepEe8trB
	v8jANGYK+m4uPf6p42BfgVC6CQYaQryZDeqlHW/PJ8tiKvzYuF/8mFePd4uNq1TITZD+GASN8oi
	TQ7uTfcD5GidKvDssZEL9bdUZjQJBxg3vVZxx7ndBjxt8pE45n0Vv47FYKT+vGm3fognUXamw+S
	vv+h4boIaU7XXJfxDpSiam1YB8B71LQUbo5kqV5OWy7jtqhtlZIIQNWgd/8ns0T/bUOteb9jhhe
	uKmaDDcaSvK5p5shH2To0oZo/MtRXlRROho307vGvqhBjrIoW92B5mXdJXaHH8ca9GrGC+sIodl
	qXrET5tNNbb4o5jq4f2F/jOd54YuBNm99ib4t9bDzjOLfZYa0TwNqHC0IdET12xfR8o7j9baBXl
	g5tYPEQn2/XQ7ALLg=
X-Received: by 2002:a05:690c:a41b:10b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b9192edcacmr12904417b3.56.1798029808794; Wed, 23 Dec 2026
 04:43:28 -0800 (PST)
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
 <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
In-Reply-To: <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Wed, 23 Dec 2026 14:43:15 +0200
X-Gm-Features: Aa3M54rX_4xCjEQiLdQ0GTor5e8-e2WOoptPmqvSz1L85y7vdV3Vu6pMm0Z2kNI
Message-ID: <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 with
> the module you already built? That should tell us whether the
> firmware interprets this register differently or whether 3
> specifically misbehaves.

Short answer: the doze_interval value doesn't seem to be the cause, and
I need to correct my last mail. What does look like it helps is a
non-zero doze_holdoff, as you suggested trying next: 14 loads with
doze_holdoff=3D10, none of them bad. Setting the nosleep bit in F01 ctrl0
also avoids the problem.

The problem is intermittent per driver load. On a good load every quick
tap works. On a bad load most are lost, and many of those that arrive
are a single 12-19 ms frame. It stayed that way for the whole recording
each time. My earlier "6 fixes it" was probably just a good load.

doze_interval
-------------
Same module as before, a fresh load for each run, casual quick taps:

  doze_interval    good loads   bad loads
  1                2            0
  3 (default)      8            8
  6                1            2
  10               1            0
  20               see below

I ran 3 both with and without your override, but rmi_f01_config()
writes the value back on every load anyway, so I counted them together.
There are too few runs at 1 and 10 to say anything about them.

20 was bad in a different way on all three loads: short taps mostly did
nothing, and the pointer did not move unless I first held my finger
down for a moment. That would fit a 200 ms interval, so the register
does seem to work in 10 ms units.

nosleep and doze_holdoff
------------------------
I then added three test options to the module and compared them in a
blind series, without knowing which option was active. The first one
had 24 loads in random order, 15 seconds of steady tapping each:

  option                                      good   bad
  defaults                                    6      2
  reset_delay_ms =3D 500 instead of 30          6      2 (one borderline)
  RMI_F01_CTRL0_NOSLEEP_BIT set               8      0

So a longer wait after the reset doesn't help.

The second one had 12 loads, with six single taps 3 seconds apart, so
the pad had time to doze between taps:

  option                                      good   bad
  defaults                                    3      1
  doze_holdoff =3D 10                           4      0
  RMI_F01_CTRL0_NOSLEEP_BIT set               4      0

On the good loads every tap was detected. On the bad one only 1 of 6
was, as a single frame.

I then ran 10 more loads with doze_holdoff=3D10 only, with the same paused
taps (not blind, since it was the only option). All 10 were good, with
every tap detected.

Summary of all the runs above ("defaults" includes the 16 runs at
doze_interval=3D3 from the first table):

  doze_holdoff =3D 10     14 of 14 loads good
  nosleep               12 of 12 loads good
  defaults              17 of 28 loads good

TrackPoint timing
-----------------
Bad loads go together with a slow TrackPoint probe behind F03. This is
the time in dmesg from "serio: RMI4 PS/2 pass-through port" to "input:
TPPS/2 Elan TrackPoint", for all of today's recorded loads except the
ones at doze_interval=3D20:

  0.14-0.24 s     48 good, 0 bad
  0.35-0.78 s     5 good, 15 bad

I also have the timing for 28 more loads where I didn't tap. Together
with the series above, that gives:

  defaults or reset_delay_ms =3D 500    13 of 39 loads slow (over 0.3 s)
  nosleep                             0 of 21 loads slow
  doze_holdoff =3D 10                   0 of 14 loads slow

The slow probe looks like a symptom, not the cause: I also tried five
loads where psmouse never bound to the pass-through port, and one of
them was still bad. Many slow loads take about 0.2 s longer, so maybe a
reply gets lost and runs into the 200 ms PS/2 timeout, but I haven't
verified that.

Normal boots with the stock module show the same split: of 16 boots in
RMI4 mode between Dec 15 and 20, 7 took about 0.16 s and 9 took
0.27-0.43 s.

It also explains my last mail. The bad run at 3 was a slow load and the
good run at 6 was a fast one. The runs where I tapped deliberately and
lost nothing were fast loads too, so they don't show that firmer taps
are safe. Longer presses do seem less likely to be missed, though: on
bad loads, holding my finger down longer often did register (150 ms and
up in the recordings). My guess is that the pad then has more time to
wake up and notice the finger.

My guess is that on some loads the firmware's sleep handling ends up in
a bad state and the pad wakes too late. I don't know why it only
happens on some loads.

nosleep only avoids the problem: if the pad never dozes, it can't wake
too late. doze_holdoff=3D10 should still let it doze after a second
without touches, and taps after a 3 second pause were still detected.
So setting power_management.doze_holdoff for this touchpad looks like
the better option to me. I only tried the value 10 (1 second), and I
haven't measured battery use for either.

PS/2 mode has been consistently good: no missed taps in daily use since
I switched to it on Dec 20. For now I'm staying on it
(psmouse.synaptics_intertouch=3D0).

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=93=D7=
=B3, 23 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-4:56 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Tue, Dec 22, 2026 at 02:37:26AM +0200, naor livne wrote:
> > F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):
> >
> >   rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=3D0x80 adj_doze=3D1
> > adj_holdoff=3D1 doze_interval=3D3 wakeup_threshold=3D25 doze_holdoff=3D=
0
> >
> > and with the override:
> >
> >   rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=3D6
> >
> > Short answer: doze_interval=3D6 looks like it fixes it, but only one ru=
n
> > compares it directly with the default, so treat this as a strong
> > indication, not proof.
> ...
> > The direction of the fix surprised me. If doze_interval is in units of
> > 10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
> > 60 ms instead of every 30 ms while dozing. I'd have expected a longer
> > interval to miss more short taps, not fewer. Maybe the firmware reads
> > this register differently or I misunderstood something, but I can't
> > tell from here.
>
> Thanks for running the test and capturing the defaults. Both
> doze_interval=3D3 and doze_holdoff=3D0 match what was reported on LEN2073=
.
>
> I double-checked rmi_f01.c and it matches the RMI4 F01 register layout
> and units, with doze_interval in 10 ms units followed by
> wakeup_threshold and doze_holdoff in 100 ms units. That rules out a
> driver offset bug and points to a TM3471 firmware quirk, especially
> since doze_interval=3D6 gave PS/2-like 57-91 ms taps.
>
> Could you please try doze_interval=3D1 and doze_interval=3D10 or 20 with =
the
> module you already built? That should tell us whether the firmware
> interprets this register differently or whether 3 specifically
> misbehaves. If those are inconclusive, we can test a non-zero
> doze_holdoff next since it defaults to 0.
>
> Thanks.
>
> --
> Dmitry
