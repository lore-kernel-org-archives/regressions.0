Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994588;
	b=m6q0PcqpJ3lMzErb5BzpByy0KJIzRcsEg8mHqjVqoN9GVdj/5eDeRj655yJJqv3yRDQu
	 xdAi6cEfd2TiffdHpmY6Ur7HFNSZw6YP40SEtUgbuz/WOj83sj/vLxpN9jCXUhJret1DM
	 a/jCbf2crU65XyZYoZyOoSiIpB6bCMwlHtUwdUQu4sROwHPLEKkKHfFXgj6ubyKYqMAPP
	 q9L8UI1A8NbkDblQ+169tejtZQuix/UqkeNO0AgiA1nAGvhyRjA9yzuig2hC+aOpC+IzM
	 bR3Up5S2ScJRIEoF0p7WvMO2cYanAiRKMVM9UbSz9Fq9HdoedxPGbuKEr01WPHzQd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
	b=otfCUH5Ma/GfZTIwrGzHO/bjPXunqxBh9IGGYWBTc7zPfJBQMbUdgwLVfXjTK6BApn1E
	 vqpw+iGm4Q/G+BUijLj2XpRuvK1HBkva4V/ZUM5WVkD/djS1cYY5GWYxdPjcuUr+wzleh
	 VaNGNNASviVxoflBIrUrybXDUIHNlK1efssh8iSTUBmfRYlQruR/4ABfZ28prlEzDP6xg
	 7wzzSdkB8BBZv5RaE3McDllGg1CWuBQtEVN0+Fk+NF/mvi6nBu6ouKtGjGrjqtcpfFxFw
	 7fVEscyqfbWLrBo97rGfg2AuxhkXPEnpVNTGiW2EUGWs/6EpwSiWXiB+7NA3uaHGYVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoZqWPLm;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 95C03606A31A
	for <regressions@lists.linux.dev>; Wed, 23 Dec 2026 02:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NoZqWPLm
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso2640825eec.1
        for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 18:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994587; x=1798599387; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
        b=NoZqWPLmc8BNkp1+e38FsIPx+GcPPMAKOh9ZTaFxzcLtEEkoOrTMqGj277ZzD7QXnU
         sWI/F7ppnw3plaxnZuNJGBs1XdpP4X2tUL5wvquLt2eaohKlQhn7LSrZmd2oM2k4ULBS
         kwY46j5U7ui6XvfdmG075vHCGxy9rDPwm0ZSXqw/Git9yAhsvS7htIMN0A6/53GLYF4U
         5UE1GDCAeKGX6Pc/4wDZea/Jl2OJF/mV3Sm4wHbBofQwkLdo6l4Blnqaj1JjkQCtAgDY
         W42xA47GH59JbBxAu0zBnrROwa+5QHRg8Qgqc8a5aNVku74r7V0KiNBiunpLekLEUAXT
         iNNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994587; x=1798599387;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+LP1DzJF1/8LxoG2Ycn9t1siMG4Hj72hU7udVaZPnw=;
        b=C5WJ7daHzMQVNAQ3X0/8doLk1o5R2bGwf1fpJhBxBTyGgI13sN2bqNuEmCSI2cWdt8
         vqW71LBwux/eWdQDzcTQf7f0svAq4G3TyS8bn7lEBaYhhcHo0FAYCodzD/kKJVHit+vX
         I2nzWgB7Jt20Jvk1/w0deL8CsBFaqufMeL3Zk+qkNrMcwcmXqNNyyowbfNhzccSUqcP0
         zwBo5Nml1jS5K/GujId519HmSvpI5wCz/6E52wp2fn67TfX/7/r1i3475LxjcG/7YEe7
         PiW6CiTJ0W+U/0B4d8EWeoyK1MukZGmsZG2PXe/a1mRnX4xsSC9iJIvH5tgbCN+6fEZ/
         PECQ==
X-Forwarded-Encrypted: i=1; AL+hErGOaRaVpjml87mbaJNuDHJmBkt3YcqXwXuYkHyEkdJBJDMjn9Q4hgqFTeaMDPHfgRVPrjZLK0SBYQlvNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkDmhJOAjPRMExHmnwwyiU+1Wn0PRNwkGw6QJUvKgjswQ5X0lj
	5rESh2g2j8z/I213+Tt+2Jjcpcu565Z0c4xDYuch8gzHtwsOqmn6caY3
X-Gm-Gg: AZFdTZdjkYve7HI/+g0PKSAsA1emS1DZd73St1aftuPKVdmdG/U3v1FKh5MCix6i3Ra
	WLbc9bZA/KvNtR9df+TevCNq8rA6YwFCIF5HN+7jxNC+lMljfKraBxz8xQ+u3+lHTW86+C1ChDJ
	lfYYdtBheuRkuCfp0x5ixy0aIE2jKitEKSmFoczd++6M/HJi6Jo8TKwnWS+9fAsVxuR+tzaQd3M
	Knxh6qkb/3mA+x/FZrHpvX1oDUTW3redN0Rpaklbs7OxxqSldkn18/goN2iyEZkWPCGSfLYn6dI
	bHhY6vVSr5vlpSS9NpNasB93cP+P0AXw50VSCrPBr7hfDn0ZJLys2Kg/1V+5o7G14TYsmEWUjU5
	KJbgctSjaIIaDXdW4bqxxmAn1smRmSJ7oKdJSxKYyTCJdrLl8iJEfCQPOP60dLUu/QZKN/py8WD
	XJqy/7i9ysCX0UdqWL6IKRFdeKjHCiKJgsbO4m7eDjuJNr1oNWy8tiFecIk5aeDXNjOAO74KFeJ
	KZFbeLASoEqAmJTVAwMLcIt2rzzvoh3yUwAf/i9z/327Ed/I89XcTsaX7ZLmdVGs5zjzjwjzJwT
	6OOKyISMRzQHIS47y779FxiSb0ZyKUPK4ZXHwhBDNaSBO0lwq7N/OYzZKri6ZPlOHtmnYPhz343
	HCQGaVYKR8GVRZ7A=
X-Received: by 2002:a05:7300:80d6:b0:387:474a:c46c with SMTP id 5a478bee46e88-38b1834725fmr5386280eec.12.1797994586568;
        Tue, 22 Dec 2026 18:56:26 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm40300256eec.13.2026.12.22.18.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:56:25 -0800 (PST)
Date: Tue, 22 Dec 2026 18:56:25 -0800
Message-ID: <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: naor livne <naorlivne@gmail.com>
Cc: lovekeshsolanki00@gmail.com,
	István Bosznai <istvan@bosznai.hu>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b, TM3471-010) misses short taps over RMI4/SMBus
In-Reply-To: <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com> <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 02:37:26AM +0200, naor livne wrote:
> F01 defaults on the T490 (LEN205b, TM3471-010, fw id 2867793):
>
>   rmi4_f01 rmi4-00.fn01: F01 defaults: ctrl0=0x80 adj_doze=1
> adj_holdoff=1 doze_interval=3 wakeup_threshold=25 doze_holdoff=0
>
> and with the override:
>
>   rmi4_f01 rmi4-00.fn01: Overrode F01 doze_interval=6
>
> Short answer: doze_interval=6 looks like it fixes it, but only one run
> compares it directly with the default, so treat this as a strong
> indication, not proof.
...
> The direction of the fix surprised me. If doze_interval is in units of
> 10 ms, as rmi_f01.c says, 6 means the pad checks for a finger every
> 60 ms instead of every 30 ms while dozing. I'd have expected a longer
> interval to miss more short taps, not fewer. Maybe the firmware reads
> this register differently or I misunderstood something, but I can't
> tell from here.

Thanks for running the test and capturing the defaults. Both
doze_interval=3 and doze_holdoff=0 match what was reported on LEN2073.

I double-checked rmi_f01.c and it matches the RMI4 F01 register layout
and units, with doze_interval in 10 ms units followed by
wakeup_threshold and doze_holdoff in 100 ms units. That rules out a
driver offset bug and points to a TM3471 firmware quirk, especially
since doze_interval=6 gave PS/2-like 57-91 ms taps.

Could you please try doze_interval=1 and doze_interval=10 or 20 with the
module you already built? That should tell us whether the firmware
interprets this register differently or whether 3 specifically
misbehaves. If those are inconclusive, we can test a non-zero
doze_holdoff next since it defaults to 0.

Thanks.

-- 
Dmitry
