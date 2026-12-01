Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158469;
	b=QVjK1nr4hoMHReDOCSwXKw9d29x0HnzjY4CNHc3YstUc4z9mv+L9aq3AexGjEhUL42IC
	 HZWRvCJTBF9jrX0c6A8hTGxgGi5NAmro7KvsdQFvL1mb+L97UbQpksxMoA7y1z4torwG6
	 QqojruFOhM8C+gxN984pJ3J0N+pG/BTO0V7UDfAWDnwCqk9MrGM1gK7CHfwPcSGxbYv13
	 8LZnsk5vAImxP4ulAO9nJXDArL0/CF26sjrThvmQupPdmiaBJWaax1Gng77ec+m7z3V1o
	 0+s3OZrPkupQV+iwsxGN9xRcgrXEiZLOSEU6OpgEiPHPmAmCtI+EJfvgl8DNBbWr9DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
	b=4CkYjSjJAmbygQHmC8O3D3Ffow2q1bdVsIlCn8/1BqbyrGuQTFJQeSRMi/PhkyeNzwXN
	 jv/PhmsnTImTbAaH58whOovFyHUyXpemUgURFc5D34vhVJrznu74scqTgu0+19tIhfKS0
	 RgrZyYT7Z+WIdGxi3SrxEtL9y1K3SYWMKf9C7welkauEfU4viIx0Xdx30fk1sRBdmEjWh
	 8Jyi8OfrzAm59MxMo7Y+SzADOhJlHkIIpbSJfCKm6wAhwBfwwLOiwsRGxkQuuUa17HQ6/
	 fr/rEshKAQgUZZDEu3lDo5vZjEYcNmRLYqNeRCozd0Hqj6cIc+72LqDQFCJuK1NcAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmvP1Ngk;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A572606A332
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 20:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A572606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmvP1Ngk
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso16636960a12.3
        for <regressions@lists.linux.dev>; Tue, 01 Dec 2026 12:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158467; x=1796763267; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
        b=dmvP1NgkHvQXb3d11QsddEjB1oLRnINbqyXWu5OtcHKtbf1JamIJj7bRo+Tw0JTF0C
         oLJCMbe4cGohoWDAh0Gfrt5P/M7SbdjV5lbq3r0yyfUG+kAbrAVlx/6MVtk/M8Qk1jtC
         3QPvxIBlzuHQrxwJdfXwFsXOgWzJ6k66vNgVcGj6vG50ksICM0zZcmaGvnANxU9EzKJU
         sMgFXuxjOOJVIvARYuTvpPEyamWL5aS8W2/+7PNtf0ZfEb8T5NCDN58d8uecxWP0+YPF
         6WSu+xnNR4Z+bg0uollBbUjbZUcG/QS42XzU4GyumxDjhS9ZaOw1LlJiCWV9ES7RNFku
         kVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158467; x=1796763267;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMX7r9VIxnWwppsAGigZTXG8THYToHGE+XMCGQNQCRU=;
        b=msIyNLqbLl076WdiF+OJrXLRap6hjfYjJ2B0N6vy2E1ue0frPrGKRepOD47U8y8RtF
         qigU6aDkvQ8mQWF6sLLMA3uM3OXLeT08ioWaQkgFTag59J/XpPzpTVttIiurV0bXzthq
         KOGvRynYXF0xDoCOw0eI7UjF3z44drNJPaBO7Wf1zCuuAhiOYHtV8goX+5/YYjLFGwy2
         yThi13/23rXF8VpPmzE3Dj5LPeSgYZnTHgqCdG4+tIWoaLzQzmXX4Fyo6OQ/1Wl1y6lb
         ApH25xnQ6LoimxQz4kei9AYy9YjivdAS5qRGh1EYby0NmcA/o0RGU8VO1Ik+6rrxB2Zx
         AeNA==
X-Forwarded-Encrypted: i=1; AL+hErEtaNqx/8JoDITRtT0Sh3NISHQDkRGdwSmOL3TEor67NyLS9L7jb5AVz6rqKjMZiFOlUaWRu9bdJ1uGrQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z//FTUNUALjBq6tHb1ohLGrDiBDkqlTxcAmJkfPPJxX8nKNGxMR
	r/jz8qRIqbyFLDx5Vb+onaGKbXcmce99cKi7vs4kQqXn1SAWKyTa3waN
X-Gm-Gg: AZFdTZfileK8gPNiyC9WyAzkHDCE8ebJxPfGOE20JU9VaWjPJ1FOj3baDvYHB4oqtul
	ilWKmwhh4LGCueAasd4+xf1tCNH539pCtsyECAB3k3dzRsoSahBzc0BzqhG7AWgiWFVQty1HCQq
	Bk8HsioqrHMKT/7jmSAawLajwONNVwZXWzY0BrI7G1cW6IwNQD0dQQT1qcuwTr7Tjan/gshgar7
	AowM6ec9Ey6qWQmLWw/SSX7RrWr/2Tj4DKIpq9OXWW+1M8M0Ln7Pqm1DIyMmIIJUzxzC76UZmVR
	blVh6VUuyyzDYM/U/cr0f5VLF9GUGWYgtEuS0f6itvk7D913sQQ6CBEKSyMk0Gi8vJtiK/j+FQM
	57NKl0iZ3CNVXlhcCe2XQdlsLt7Yj+6Jxe1O028ZvHAuCkIJrGYSnPtc/fWB4cV/CkoINFCYVDd
	mArzGH176DdOY6MPkG3uSyRnQKo7/G2T5kYKSP+KLrZHeKrpFxf2I4I8THvgdUOxW9QaiCy60Cd
	In0OSUC5mnH1fRPV42RKfu9qdfHHKglOJfLwttBzKBU8a+4jVeMlM9lK7jYjsVsO6bDhoMhzSti
	Zib8xs/rlEx/DcyhS1D4akwdLEcxeyE+NRDiHoerFX3xyHnqq9b058TkJKSBw7bo0lAwQZVe9Q=
	=
X-Received: by 2002:a05:6402:c88e:20b0:6ba:eaf2:159e with SMTP id 4fb4d7f45d1cf-6baeb1fe111mr14364655a12.18.1796158467241;
        Tue, 01 Dec 2026 12:54:27 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm15685099a12.1.2026.12.01.12.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:54:25 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Sriman Achanta <srimanachanta@gmail.com>,
 Richard Thomas <dicion001@yahoo.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Bastien Nocera <hadess@hadess.net>, Christian Mayer <git@mayer-bgk.de>,
 "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>,
 "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
 Martin Oberleiter <martin.oberleiter@netixx.it>,
 Michal Pecio <michal.pecio@gmail.com>
Subject:
 Re: [REGRESSION] hid-steelseries-arctis: Arctis 7 (1038:12ad) floods "input
 irq status -75" and drops off USB
Date: Tue, 01 Dec 2026 21:54:24 +0100
Message-ID: <4NqFAxIBT6KxKCLoy1neBQ@gmail.com>
In-Reply-To: <1630927346.1412133.1796065950539@mail.yahoo.com>
References:
 <822491757.1403966.1796063993274.ref@mail.yahoo.com>
 <822491757.1403966.1796063993274@mail.yahoo.com>
 <1630927346.1412133.1796065950539@mail.yahoo.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi!

On Monday, 30 November 2026 20:12:30 Central European Standard Time Richard 
Thomas wrote:
> Erik, in case it helps you reproduce it: it happens reliably here.
> The receiver is on
> a root port of an Intel 700 Series xHCI (8086:7a60), not behind a hub.
> Other full-speed HID devices share the bus behind a separate hub.
> About 4 s after hid-steelseries-arctis binds, every interrupt IN
> transfer on EP 0x83 (wMaxPacketSize 32, bInterval 1) completes with
> -EOVERFLOW, about 1000 per second, until the port drops and the device
> re-enumerates. With the driver blacklisted there are no errors and no
> disconnects.

Unfortunately I haven't been able to reproduce it no matter how I try. Various 
combinations of USB ports have no effect.

However, I also could never reproduce that possibly related bug that both me 
and Martin's patch actually aims to fix (I had it reported by someone 
privately, who tested and confirmed my fix), where battery is incorrectly 
reported as 3%, so I guess it's possible that this bug is only triggered if 
you also suffer from that other bug?

And I think it's possible that that other bug is triggered by timing issues on 
different hardware. On some hardware, messages are sent quickly enough to 
trigger the bug, on some other not.

> 
> That fits both Michal's theory (overlong packets from the receiver
> until the port is disabled) and Martin's fix, which stops the
> back-to-back status requests and stops polling for battery while the
> headset is off.
> 
> I'm happy to test Martin's patch (or Erik's msleep variant) on Fedora's
> 7.3.6 and report back with Tested-by. As far as I can see, neither
> patch is in hid.git yet. Since this breaks the receiver completely for
> affected users on 7.3, could one of them be considered for
> for-7.4/upstream-fixes with Cc: stable?

Personally, I like Martin's approach to actually wait for a response much 
better than my own approach to just implement a sleep. Especially since he 
also never sends the second message if the device is not connected.

My 10ms sleep was inspired by what I found here:
https://github.com/loteran/Arctis-Sound-Manager/blob/
342194fb24873b343a4b38336aa14bffabfe6e09/src/arctis_sound_manager/devices/
arctis_7.yaml#L2-L3

That claims that Steelseries' own GG software (on Windows?) implements that 
10ms sleep, but I don't know how that was deduced.

So, Martin's approach is definitely better, but perhaps it would be good to 
*also* do the 10ms sleep, just to be safe? Perhaps the firmware clears buffers 
and won't trigger either of the bugs as long as it has time to reply properly, 
and just waiting for the reply is enough, but without insight into the firmware 
it's hard to say.
Maybe check how long the wait actually took?
Something like

	ktime_t start;
	s64 elapsed_ms;

	start = ktime_get();

	if (!wait_for_completion_timeout(&sd->connection_reply, 
msecs_to_jiffies(STEELSERIES_ARCTIS_7_REPLY_TIMEOUT_MS))) {
		hid_dbg(hdev, "No connection status reply, skipping 
battery request\n");
		return -ETIMEDOUT;
	}

	elapsed_ms = ktime_ms_delta(ktime_get(), start);
	if (elapsed_ms < 10)
		msleep(10 - elapsed_ms);

Maybe the chances of wait ever being below 10ms are slim, but since it seems 
to be a timing issue, you never know. And yes, msleep might actually sleep up 
to 20ms but I don't think that will be an issue here.

Regardless, I prefer Martin's solution as-is without the extra 10ms check over 
my solution as-is :).

Cheers,
Erik



