Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798250607;
	b=u/LIggLXNXtWBhNNAZjIoukRUmw4WIx1JqgytiWqyy1yCzHXosRxuvwceP3/7RKlXirf
	 CIGJlZsE6sMV8ekloCrYAvan1fpxTNsa82vLgYiQLUjKAjrpt4yNOLRpSARAL9poNp2Bm
	 owl4N3H+3IZZAxb41iA9xftf1J8u/+FRwGbDd6bezUDVWovJnwRrKR22WXhncfi5lsakA
	 BrB52TAQD7zBdD+oYjBJ3Pl5wvjgzy7K2K17tJiyl12dxlkAz2TT2AmxkcprK8lEWyqt7
	 Iv2H6UfIzuYHypLrBTTH5n940EkwRapz1AcJPXSmZBNEa1lWrxjYSddMia0vXm5UDqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798250607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
	b=CAWh2hJcZ/4zM9X1xJncq3h92Q74gHQVx6r3n72n54/6+dZzvIqIipXQRMm/9mvqKRRA
	 xk/+B0r+4QTTm7mk4FsU+Lsk1vN5AANx+XE3N9nUEYVsgjDOaS9f9p6hrloLOfy0aY5cy
	 VeINkLtBtBwKjCGpvwTwwB8hILnxJudRQkJVa0r8SQVyiWe9JH0ypNbbBMxPLaqidITxJ
	 RPvWPVCS2T+J282uyFXrVXK26BoJkZ6v6LjLFmoVC6X4wr5+ojFiYcAoo3b2EfSkaLmKG
	 L/WG8s3X34ikxmnYDtzvsgWXC90MWUSUn6oRgE6xigzTljVNY1oByXg2T+ViDDbIhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxPwJ+kK;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F3975606A31F
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 02:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3975606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxPwJ+kK
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4156534c88.0
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 18:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798250606; x=1798855406; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
        b=IxPwJ+kK5VtTuCF6u+I1dbd9jTp0clSCWXqe7kr2U+QPbV8yWXzd93b0D+pzKYcTZp
         9X7fPPug5KS2hH0xjFLmD/j9kRvBXHSBzeuVpshMiJ4S4+U/abUDNQSRvHkCFjiBpIX5
         G3Mtr2mkjgyE0y0eAlVZPDiVwxYYw03HZ9EHEH7YuqyGmvtLoOWsV1Ua5q1WqIRlue0K
         Sp7QFv0XJfQm5PxCrIGvAm6F/JOPIDamYIu3NKv63wa+3MWWupyeAOqwF73sw3mjWYDE
         WbmBZJt9jt75+qbV2hOrB09sJ+O98Pc1vNviRvwkIiqjoOD5Cvle8ggjcjoKrxopxQpm
         pjwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798250606; x=1798855406;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SOQ2V2VZiVF9WNvSFH8U+F2mN3nrN9hcCeSqsDKuPLE=;
        b=M7P0reSL2svpHGY7Q3Qap3P2Uo7653C0M4nWZPFU948KrJT3tP463OmxAa3YBkisgr
         C0ObTQzYkA+KJyJa+QqjmbzjdErnb3USr5LTABXQxY6ehCfE/1+WYXA/J0blkLmpjQFL
         vPeCPRG+ShjX8RmQIPxaZ2Vtfu0i5k7eOrqYcsxKIYf5MIIGO2VwHG86D4JezR8oDXLG
         GF4deBmBqqrWuJu54+SpA8FtOGNP5wJmkpP1rzwovaGG760W+2rC6LcMfWzJ4ywO9e5q
         sjpzHc29vHOvYbsrYz03GsNgDFJkX9JqGDDpOKVy3sKLj7s2kri2HydBS23AdpLdf4r+
         Ub4Q==
X-Forwarded-Encrypted: i=1; AL+hErG55iUS+GjfwO51PcWSlsnltyRQKkK5mzclk5GAsBoQ2XPwLjt8rwYFQda5UpIOYT5crOhrPlkjcst8rQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvQeB+7jHTV2DNX1hoXg0gtCmTvmRK9Dgr2sG4zkfJDRItK+CT
	WQsU4sbO0Sz1jXGd5v26+JeHF2p5IFGwNCZTjsTOZHIRz+Mh/mF2wuDGjxYh0Q==
X-Gm-Gg: AZFdTZdNPpIKPXzHmu5lSzOAIwLDWPJRN5yBVmJYmO93Y2+TkiFYk4PG/RWBmRsIbt7
	nvHy7gJ1S8nuYxijPDVP8SasRUv7O/TCwc5+cHyqFctXDJ0GaHaYs9DZjsolPF8J8zME5ArmKdy
	OvSfDLQllEjCcdMp8KL7s+CbMmLSyg7VCKegrCu3HWusFq7s0BEUXtRI64p6EUHdr9Ev2bK/DUe
	M1les0icCJSarYJ1sfSLrDnI7CIB+BspwAKJzgUJztBw13zVV06RH1eKgBssN+sy6J4CeRUHm2Q
	gTGv3lhp7zXWqMnnAbARB7LHygQGP+rzwuc+6sXaZBMXkcW9mIxS4Jb5kGZjKOb1LgQ806J/mxl
	Wj2Yi/LBOYeRdmlC05Rgqpxmrseb+0cbsHkGX/7nxW0cvDCzhRQ4sLeTnZA+7ceqSK5QfIedlmO
	5ez8IzE7k7nR8hEeYU/zlDohTrckq2kyAFmppLv9CQ45hDjiXTtNkvnJ/f7VxUMIVFhWPnDZMu+
	T0Yfl6SwY8s50zel61ITwbHCcPP11Tm+3TJMpfNcwQH/n17XMsmfCvvr7BRs3RfDZJXC2ep20Vq
	HsslVcq3DE1Fr//G5LxbZhVO/AjHbDB7o+pdL/yjocn33W33tG13xJIyt4+eMAUZ443vrGkI1Cd
	+Pf5FrK2iwr9iAyWx2joZiOFr4RAgkfyr5Hs=
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr12024175c88.16.1798250605925;
        Fri, 25 Dec 2026 18:03:25 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm62853681c88.6.2026.12.25.18.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:03:25 -0800 (PST)
Date: Fri, 25 Dec 2026 18:03:24 -0800
Message-ID: <0e35a9d7aecdae580d4469d5334eb059@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com> <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com> <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com> <9e19c0580e8466a7b4a8130661c6e605@gmail.com> <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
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

On Fri, Dec 25, 2026 at 01:07:46PM +0200, naor livne wrote:
> Setting and clearing nosleep on a good load
> -------------------------------------------
> To test this directly, I used the driver without your patch and only
> loads that started out good. I tapped six times, then the script set
> nosleep for 3 seconds and cleared it again, or did nothing, and I tapped
> six more times. I didn't know which one it was:
>
>                                        before      after
>   nosleep set and cleared              6 of 6      0 of 6
>                                        5 of 6      1 of 6
>                                        6 of 6      0 of 6
>   left alone                           6 of 6      6 of 6
>                                        6 of 6      6 of 6
>                                        6 of 6      6 of 6
>   set and cleared, doze_holdoff=10     6 of 6      6 of 6
>                                        6 of 6      6 of 6
...
> Setting doze_holdoff to 10 while the driver loads, and leaving it there,
> has worked on every load so far: 20 of 20, including the two above where
> nosleep was set and cleared. Would setting power_management.doze_holdoff
> for this touchpad be acceptable? I'm happy to test a patch, or to send
> one myself if you prefer.

Sorry for making you run so many tests, I would really like to get
InterTouch working instead of simply reverting the commit.

Before adding a quirk, could you please try the 2-line patch below with
your nosleep toggle test? Even when platform data does not override
doze_holdoff, rmi_f01_config() still writes the 0 it read back to the
doze_holdoff register during probe, which can overwrite
firmware-internal holdoff state with 0. If skipping that write keeps
taps working across the nosleep toggle, we can fix rmi_f01.c directly.

If clearing nosleep still breaks it, then setting
power_management.doze_holdoff = 10 for board_id 3471 (covering LEN205b,
LEN2068, LEN2072, and LEN2073) looks like the right fix. Feel free to
send a patch, or I can put one together depending on the result.

Thanks.

-- 
Dmitry

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
