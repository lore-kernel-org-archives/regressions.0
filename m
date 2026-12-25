Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204290;
	b=Gk5TOJhJ5GiN5bihec8bTcZhWGtPqd8gRzp2vZ0pugXO+evBLG4jf25Q45mbe/eplhOj
	 KZljUbF8IVR+fBnAkGen2L/Ly5+xtlu47njSIlkyay3T2uBXlfAwVctEpD2PcRlrBWo5z
	 PTBSTLZKCqTySGh3aFa1vdZgbOeFvXexm1DfJ/fiCW6EVgL3Gp54MsZepLrz0YAQjxRiO
	 32Nirso06K0fKNdiEzgGDrXEacNVB8wXauO0Q5QR/ZHMMV5emGKQPESbySs1dFMp/MpOy
	 5jeGfNVOlnAzKj5DW5t+j9W7jf5Ek7sb9EAS5hbwdUJ/mqdKIxD0zdCcKfJZWcrjq/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
	b=t3Mb4WrtUUE/dEKFSxK50YOqXlWYWsvMBVmU5YblAU+bZWhadpVs7CAx/28yFtXpXHY2
	 CNr40hFn95HQIzNsnyj9jiSjC8IpIIAohU/gYzMZr9XYSupcNgDmtOE+zKOPQfm9BgUXs
	 zWNZalUvG/tsPTD18OBhjuAYwLob5+14YtPigktx9gH6n6XYz/o9o/8WqR62Dwa63TnNy
	 9/W4rLb7w+W5TOLIAHnmPBaA0vLt+0URvpLBqMVnlto0PTphcTDd+NKzdEh144qRs+0Eu
	 VEQBSAu94okvUXRWtzrUORXsyz/4KkWmoJSZzgcptuQpWaq8xttGomD3glc2dQPL7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBP7VwWf;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C8F606A320
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 13:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C8F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBP7VwWf
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5259456eec.0
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 05:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798204289; x=1798809089; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=kBP7VwWfN/si05biSbsJJ1U982f+f6rSuUfhL8pgWO23bNxFPDFtlQWMzolAI5bRfj
         HTLFRfz+3PbJcl5h/CYHJhxgTF8MAcKYQreknkvkfRI1mI2BY2Wjk0cBvEK+bW2pqyMU
         KzClMwHT1T2dObbHbYmlV7rMVKZKdBUXHmnrK+2eibz8XSrEFGENDlK5Qa5vb4apYfNa
         UtJ/s1qL1aufe1BiVWmkmgwduPeaivHuQOEJnET7JQJcLy0XijOuqtXge06ZgC8to9iu
         AReQa7lnJNb8/Vzdyhr8+mItrYUq08hq1tRn/tbmXwny1NrlDU8WMUUTiULj796r+D1d
         0oPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204289; x=1798809089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=ygC33WCHZxIlgU4j3yaJJc+lnKQr3MhgPVeQbVSvGuNIwbIz1vJPRly/nZuSuR2JBu
         8dxWPr22JTJuyvTwpTugnfFPqowdfUmJgrWFvNRqvHAeiGDGmidjiwQwbUzxApdl8PF9
         AdFPbFPbOnwVFUWbC3AQV82s7PzCyMaPRSdV7qp7ZU5hLIgePNpy+ryVlKc/OhTi/wvY
         YEHvcEopt5dBk4Qkrm0oWB4OutoPXF3zz5Mb8Zvxxj/k7bQ4gwlyT7eqyYoJsREwPHx1
         I87gTX1XKME9axbTNDFFREqrf6Z9cJiSNvQ2ksotawc0BzbbeIU6PdilfiPqr8FW+eDV
         uwig==
X-Forwarded-Encrypted: i=1; AL+hErEJOkG3+T9Sy/eRWmkdthF/RSnlwxpKvUOOrhQmcv7YY8Jt8G2J1mLoYRznj3WnbhAZxKgh91/JNde0LA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKuzEaco641Qm1UBvXrJQIrgbsY/SA1ZFYIIo2O/LQEsiuoYIz
	xrvQqJOsDJOPWalQ0bcHlmFi4g6Fq1DjDk59/xsKbjiDOuPYlOdaM7BF
X-Gm-Gg: AZFdTZfH4hRQfnNAcDM51K5A3mMyZcty1tnX3l8E/Z/CFpcgNcDD9WhBNlIbqf840Xu
	QhFD5rMfpLpsu9VZpFIenHNsAHsDw5h74Kejfxd92thXfmkIzvfmcTelPyW9avOgchGWw73NFkO
	ymFjCzM1iyf6SQEgQRhHKiHLbR8quN9bxymYV3MxCfRFkIHN6mN4i1+78QVAYxHXS43m3wJTdjN
	ttlVy5AzIdASBknA5eyO9dBVboWIBbf3AxtLhhbcpHQFZSepywI/1F1Fdsd5jWCQQpKbryJXCH1
	TF1IJe7Yf+znWavtyESHbbQuI4kumouA2DSaGJUwaTsvsS4xY3O8rGbMNozjWew2/4RomcB6xvb
	8KB5TQQ+JyGJ0231lPJelgu8tvt+rnPPuatEPd/3g8Sx2FefBOjuQu+DPBmGz27cg0bsqHxhRPV
	ZHCnPm7LrFXrqdUhunkkCJk3O6jJ+GuANBA0TtrDhEcqKF8zM1a2jN5fF0J8v/MC+YZSoAskiyf
	Ud7eSS8Jss431KIYu4Q+aE88j24MeyMPTm01ww3l5p7yeuBkMJ1ptkx2yDRnSvAV+15gZzeV3Wk
	vEFIrHZ2/yZcMwZMxcNtLHzrn9xVXFUPRHzs9EgHV8/PcxNd
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr18209182eec.1.1798204288933;
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm63460056eec.26.2026.12.25.05.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Date: Fri, 25 Dec 2026 21:11:25 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ay5qSc_ue4fGx0rF@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
 <ayvCnJqhvauuU9Jm@sapienza>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayvCnJqhvauuU9Jm@sapienza>

On Wed, Dec 23, 2026 at 08:54:52PM +0800, Yao Yuan wrote:
> On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> > Hi Malte,
> >
> > On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > > On 7.3.7:
> > >
> > >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> > >      input: PS/2 Logitech Mouse
> > >
> > > On 7.3.8:
> > >
> > >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > > buttons: 3/3
> > >      input: TPPS/2 JYT_NDT TrackPoint
> > >
> > > After an affected resume, the kernel repeatedly reports:
> > >
> > >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > > synchronization, throwing 2 bytes away.
> > >      psmouse serio1: resync failed, issuing reconnect request
> > >
> > > Unbinding and rebinding the device restores full functionality:
> > >
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> > >      sleep 1
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> > ...
> > > I'm happy to provide additional logs or perform targeted tests.
> >
> > On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> > reconnect handler, so every resume went through psmouse_reset() and
> > psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> > which does not reset or disable the device before issuing TrackPoint
> > commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> > That would also explain why resync-triggered reconnects stay stuck while
> > unbinding and rebinding recovers it.
> >
> > Could you please capture a dmesg log with i8042.debug=1 across a failing
> > s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> > can also toggle it at runtime via /sys/module/i8042/parameters/debug.
> >
> > If you can build a test kernel, could you also give the patch below a
> > spin and let us know if resetting the device in trackpoint_reconnect()
> > fixes it?
>
> Sorry for late reply.
>
> In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
> I can find below log
>
>
> [12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
>
> in total 220 s2idle:
>
> dmesg | grep -i s2idle | wc
>     220    1542   11854
>
> about ~1% rate in total 220 s2idle.
>
> Let me also apply your below patch to have a try, but due to the low rate I need
> more time to stabilize the result.

After 5000 s2idle testing:
idle 5 seconds -> s2idle -> wakeup after 10 seconds -> goto idle 5 seconds

I got one time

psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

w/ below psmouse_reset(psmouse) patch applied

>
> >
> > Thanks.
> >
> > diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> > --- a/drivers/input/mouse/trackpoint.c
> > +++ b/drivers/input/mouse/trackpoint.c
> > @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
> >  	int error;
> >  	bool was_reset;
> >
> > +	psmouse_reset(psmouse);
> > +
> >  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
> >  	if (error)
> >  		return error;
> >
> > --
> > Dmitry
