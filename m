Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833114;
	b=AP5WNcg2BftwuQ5M3idyaWsm2qVLDiaLo6AOpNKj1KOIDW0jxqEuXI2GPz8M0QiRKMJd
	 4c8E7i9ZxUaYAyDZHyQMBGXtLTUPZKV1vvXJBw05osudZwS1fyPTewWG55R2wjvfVjeB2
	 YjUj2gFfAU15SZVsHZSY7y0ibm1o6fs6WAS2pPubcR3qsQUi2VZj7nSQkR/B1to3y3Ax2
	 dNjvod80XaViDcR3PIkpsk6lT0Ycxvm7XJXHvo1pQ9qaJt1XHpL0NauESk7OHtbRVxWNe
	 N07jYXoDvvD/7fWRrSFYKqDESIIMTlitzlZgxg5REtIdpLA7nz8061kAYteBOWjWSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
	b=O/YFBeIRBvnUHSLYwMuHeyB7bedqHIiqOdE0kkY78yTafS7uJGVqpm/Gy0IdbgpYVjxd
	 EtVYYo9ZhrI0RriFb4Pwqdnqbr/ZkQSMHA9jxFCV692/sM6dQb3qlDjYclrqsIz4XEYsO
	 CfWjVURCyOr3DDvBTBXUigrpZwyl/fhq648r3/pTrLpoIZv1RESCTO2gydmF7IUQMsS+D
	 ewq7olDZZ7CJeKkhH6uY+VgsZQcFJxsJYWzUcRlv/gPidNOLacDAM11wcc9egmTwBV1bn
	 hhpR1PKnSzd8zc224eEyyG/qgjqPGauEtSCcSW1mwM9Fm3NxVEDLG3iiVy5yNRwsNhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDy1DhGu;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9893E606A31A
	for <regressions@lists.linux.dev>; Mon, 21 Dec 2026 06:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9893E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VDy1DhGu
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so4573033eec.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 22:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833113; x=1798437913; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=VDy1DhGuZrVxiHzojCNra1f+Hl3xMS60Ngw6nal4GFD79HNnq/6U+O3hi9P6D3ktGB
         6VAcb2kZ0ZkfgUPVXCfB9C3oIXDYLDJ3RWaRWelEDfYlLCjd2yvT7bvmcwFCbHuPi43m
         l5tdHj2w9ejPniow9D4wLB/OIup6mwwHF4qDwdHG73UeTv7q1gtLJUzTBhddasAQFVzE
         lYQwKMQrZrPmAij4I1nAf2nyvHAGrRBq/37xfvGSuMnHdDjNet9kInUVq2ypG8EUxMR0
         gA7eibpxAehWCZZwtHuyxxKgn0ZyLtGIBDno0NGeRbspNi3qanTVQlGgfoMEfiPVJHzu
         z7wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833113; x=1798437913;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=zlhC7TyaMCBpHqORlfbn/WYLDKlupkR6Njy5hZVoQcM87gy6zVfK+KL2AM2yH+KBYw
         MpqHwr2sv5AStoA2kr8/9FnzGDER7R26acXQEG17bUUnr5H5ujItSfABJ/MZfO9vwKtY
         8KkM9Y1abISzcalPL53Xl1RCNN2BwmzffUhuikUkoChyH1I3ic0A9WlGGrpxi5qj2H74
         HwjMAF1qfyTa0bxkUxTKsXjXIeydR+xATg9HYarieuivZ0cf47M5uAqaGsOXNhOPgOBV
         CLspxiyhcJF6AUo+KdpB0w3j+KpmUAix3JBob1FnDR0a9/rU1Qqfh8a26PsYC/TKNsci
         pcAA==
X-Forwarded-Encrypted: i=1; AL+hErFaRWMftH0rLogE8hzQiAGsb3/jcAZjs4BIV9XwUr7hceKeiv7aelLmPoK6oquEyIbS+43OtiqcsLvi/Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uES4UIsFgbay5aVCkPDY/AgOtDPFBnNzVQXYgk33WUzlT/Easz5
	iwq5WUh1T7CM5OVLdDiNo7/tPDu4hgwgA+uwYfVOM7cfgdyS92QErONvytblRA==
X-Gm-Gg: AZFdTZcjSOECY7vz+K2FPPbW2RpqBejqXUbw8s/loi6O860IO96zVDIagKCiYPbZqC6
	O9h3nZxaxkk7WDK8iOnIcFfzRcKDR356KA82ymYUHk5fiRozhSS/EifMjGJNka4NGcK1+x0HUMY
	Smjjj8eki6K2OvQPGa4uY0Ike3t1KWfahaPGXz6zOB8Oeq3OxblsvDjik6bA6hqJWcu5ybPA5vH
	VMPhKfeT1F0lHEUqmBh/7NK1B5WG3D258elxRUs5gG1P6rTf3ve7MoupYJ3jYcCQ8j+BxblD2J8
	5raPexQgkDSv9rNNHSNo83YyVGCcVxg86kKsBbG97QQBoLqzwT8erIDcR6HykaZEYIiYh6mvCpk
	z69qzzybeh4bWR+U2Q6WULFS2ezYLYFlgnIoLlyXwPAKo0gq5icr8RXrvv29Lg+Fqvg92EYiS98
	fOHbdcGF06TmRql0c3tLXD2VasQFGE7mqIk8DbevUn8AOeOMsI7eSVpNbEPow6FAL1F7+rzN3in
	ROq22595w+WTmWjdhSQZsn1E1MQy3xPrfDCf3V15jwxCZ4EEqDFlNmgZRBaQSZIIAHSS2ppRwjv
	AG98b/2f2F4ZzeggT8vqfZUERwsmohWJVsH70ozfhRMosNbGBpZdOKB9KBSV+9qMPeEeWclJ6f+
	IKb1ZD3TUK7DUxFE=
X-Received: by 2002:a05:7300:545:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38a9a3adfb8mr10244511eec.22.1797833112706;
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm21587021eec.25.2026.12.20.22.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Date: Sun, 20 Dec 2026 22:05:11 -0800
Message-ID: <324b70e749adbbe5ef17c000013d4c89@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Malte,

On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> On 7.3.7:
>
>      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
>      input: PS/2 Logitech Mouse
>
> On 7.3.8:
>
>      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, 
> buttons: 3/3
>      input: TPPS/2 JYT_NDT TrackPoint
>
> After an affected resume, the kernel repeatedly reports:
>
>      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost 
> synchronization, throwing 2 bytes away.
>      psmouse serio1: resync failed, issuing reconnect request
>
> Unbinding and rebinding the device restores full functionality:
>
>      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
>      sleep 1
>      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
...
> I'm happy to provide additional logs or perform targeted tests.

On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
reconnect handler, so every resume went through psmouse_reset() and
psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
which does not reset or disable the device before issuing TrackPoint
commands (and skips trackpoint_power_on_reset() on non-IBM variants).
That would also explain why resync-triggered reconnects stay stuck while
unbinding and rebinding recovers it.

Could you please capture a dmesg log with i8042.debug=1 across a failing
s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
can also toggle it at runtime via /sys/module/i8042/parameters/debug.

If you can build a test kernel, could you also give the patch below a
spin and let us know if resetting the device in trackpoint_reconnect()
fixes it?

Thanks.

diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
 	int error;
 	bool was_reset;
 
+	psmouse_reset(psmouse);
+
 	error = trackpoint_start_protocol(psmouse, NULL, NULL);
 	if (error)
 		return error;

-- 
Dmitry
