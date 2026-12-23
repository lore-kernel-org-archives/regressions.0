Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030597;
	b=EhzgSEvB6gGYN9tXEUWiOm1a6AwmnFlL3/JLBgx+VF0TxghPRUuw4pIxf3IyeUj5rn4F
	 nA62ntAny73W3bIt4ScFXBsvDWrRK1rrAOXYIAuiNPPfxL5VS60kSM743efzDLVIKTJk+
	 v1X3oXqGjsBV2yfRDxqiRfh/zn2+iSp8jzFVQbsKctaLNtfLCMMOObzur/9gFuTIECQx4
	 2iz7ULqf7Fz9IGecNVDtfXnZekXBdFTQlATywadKE62HyDSgij8zIg1WMsDUno4/BWHUs
	 bykk4anS9UuWkgEoQ61goXR8001bysU2bxnqvQYmoPnWTX92dJ6ytDW2YfkPA9c4Gcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
	b=FOCOChm8R6KuxQsuPocQCyeG09cACp+aPUMNwtdF4DNAeo6vpUeF6hESq6E1UJtqbtPc
	 erICAKBSWBzQLpyzHTSUM7zUeUt88C0k+sfKqoD9wpA3NI7mjPJeoMJPcsC8gXBjEiFaL
	 u2KG6sdDWcTHaGQhsWDALGJvEDzArP113RlKecHIbEJOJzKsFzBq5LdCGtV2XWvWRygsK
	 F51+35jHMbdNQnCy8Pvw9johZ5y38/OQ5BdFrghqOOJGyHBImYFih9jBCbWsZ4Cex3nHF
	 zJdmk2GdBMQjjP7qmsdPxkYnBAkdfigjN82Bg50tfDJ9KDcDEZZizgd66e7dqw104cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOSPcLvS;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F321606A31F
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 12:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F321606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOSPcLvS
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b961so2972173c88.0
        for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 04:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030596; x=1798635396; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=oOSPcLvS1tX8hkHbqTzhQU9af8S5Y5b0mcuxhO4ztvEVGZ1AvBANF/myXJrYvmYjRd
         nkf6xds8JuWLlf7eqGZxCjkLGAleFbkz+IST7JcdMvgR1qnvZPXBzxUJIQvqq7Kb5/pJ
         nbELTOaH4kYPrqxDYT2XnJiBtk+RCcfwgfIhJfWBHmxO8C/WfGR/XlbhrlWbtXc7R/OU
         bpJ+rQcBAAjDIcheKbA+bNIZxlcY6/kZ+eSG46gMpRJI+pBptuNqHH0DPmMPk4T+QkIc
         X7L22wAA/stSUKTS6ROngG5HIheYaPjWHiPS8O2dC34JN0hGmjy04q0/RO/KK5NrUPJS
         h2CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030596; x=1798635396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=etTydcF5OpC/jgNQxp/YmvLoQptj7IflLkz06G7/wUWg83EB3OGjho23rj4bGYtSbz
         w2tTJEttmDLHTlTdu2HhId/Ai0IcLEZ1vq0jzJ7+VhIrNp6xTH8WDr7eF4Uojn8yKum0
         9LDfqrMs+Vme5MLxkepgd155NUVIxBAIQCuXzuEpr0qTXSmYOe+jn+xUqEMFwZnSQYUC
         15KUswF5BDnJF3hZXv5SY4GZqCduC+D2SpFdbiMNf8fW2z9YML1xiuS0KRn1zIcXiur8
         sMh0TbvQKb9yBjYujkJ6J6fa9koWvQgTFha8q4F1Zblaf/K/mvDMGA0Bv/kDdTIWLBnC
         LF8A==
X-Forwarded-Encrypted: i=1; AL+hErEcoTuMihDVyMgO2Ka0WOlLIP8eZPfNYz4ss8AlYvEsjFq/c+D8Ht8cFGmROf3SWeNUmKlNGxrABjvRVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuNWVDJYbF+MmQYDxojiGuOEO6mNgnLAuQmhjA+4g4hHsArlvV
	JuTaF2Ag5SMEC48QRingZhN9e1zW6HnyAREub2SWjCoY0CW5Ds/Daofh
X-Gm-Gg: AZFdTZeSggmi7E3sa2ZxvxMlQCt9ehgSnd4Z0Fkgs4KPYzX+Y4ydIETtK+ea8jc9OyX
	2MKRYoVMJ4xLWw0bT1xk/5BFx6SmBbq9vx31z9nXfi+8tbiNH6/j5DU620Z9Xo8W9I8zDznsKxQ
	5uzo/a5PdmBhG6mTPxOHF4mkzQ6VkIxuYVyeyX14Et5hso62yO2FC0QdCJ2CdHEK9C9Q/lL8AOp
	U5Xd/uHkNtOKsq4H5eDb2eitKFh+pYX2AZg/148m0+6rdr9yP4VOY+V7w7134sSG5G4pg9Ohe/B
	/lInH+DU4s6xo4zz1LZj6PYst69wa8e739gO6GYaIJpZuRGnyGJ1/AfjdL9pzwfcJZHawFNYBHY
	gDGDKWrmOxbZ+1FQKUWSuquMxbbvh6cz9yO8GjOYfJDbWKuvM40UcaXj8XcJw2wz4bVujgkNpPk
	kmm8uylc5xg9F87No9e7bPYkaJroVS2rxBpC6lQz+zDgouSX1Qpl83s5BJaAY/+5g4/tCy8afPM
	GA0GcQEvfmORwmr5uhuj5kLGc+T+OHePqrDs0vpkTmiRiDOSEKwalvMp/dKPA/bAAOA0nEf725V
	Y/pk50QHmhcCNzok8cz/kLUd5o4p68Dp5PFtS4h04FHXBgREKJVx9ZFq9a89/TjnLZeEqQ==
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr5214840c88.10.1798030596413;
        Wed, 23 Dec 2026 04:56:36 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm41666818c88.7.2026.12.23.04.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:56:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:54:52 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ayvCnJqhvauuU9Jm@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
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
In-Reply-To: <324b70e749adbbe5ef17c000013d4c89@gmail.com>

On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> Hi Malte,
>
> On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > On 7.3.7:
> >
> >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> >      input: PS/2 Logitech Mouse
> >
> > On 7.3.8:
> >
> >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > buttons: 3/3
> >      input: TPPS/2 JYT_NDT TrackPoint
> >
> > After an affected resume, the kernel repeatedly reports:
> >
> >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > synchronization, throwing 2 bytes away.
> >      psmouse serio1: resync failed, issuing reconnect request
> >
> > Unbinding and rebinding the device restores full functionality:
> >
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> >      sleep 1
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> ...
> > I'm happy to provide additional logs or perform targeted tests.
>
> On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> reconnect handler, so every resume went through psmouse_reset() and
> psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> which does not reset or disable the device before issuing TrackPoint
> commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> That would also explain why resync-triggered reconnects stay stuck while
> unbinding and rebinding recovers it.
>
> Could you please capture a dmesg log with i8042.debug=1 across a failing
> s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> can also toggle it at runtime via /sys/module/i8042/parameters/debug.
>
> If you can build a test kernel, could you also give the patch below a
> spin and let us know if resetting the device in trackpoint_reconnect()
> fixes it?

Sorry for late reply.

In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
I can find below log


[12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

in total 220 s2idle:

dmesg | grep -i s2idle | wc
    220    1542   11854

about ~1% rate in total 220 s2idle.

Let me also apply your below patch to have a try, but due to the low rate I need
more time to stabilize the result.

>
> Thanks.
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
>  	int error;
>  	bool was_reset;
>
> +	psmouse_reset(psmouse);
> +
>  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
>  	if (error)
>  		return error;
>
> --
> Dmitry
