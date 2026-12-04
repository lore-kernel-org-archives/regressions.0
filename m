Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417534;
	b=2lkiN0k8UhoJKX3FhqXPtWhLZpXLe+WmOV9SgB/2kiSo7+j0ggYR8g+Jj9BsXsZ1WKkZ
	 nOkg96mVjsJeSA4lgm2KC5N8JxHAAmHejZZGjRBXU4PJK+fEQiyvtBpy1qG7OFfJ0zKAL
	 4B3KwWLqWDjWUxIvcHS5GZq9l4jq8ybhEfr61fZ2V29KszMczpdamOLPnbuvXe4aYpIky
	 vXp4+sluoAhVjimr17rza6BgxO2AU1lRGYL6R6WHevkKvmfZY7SktX433iKL+y78lndMh
	 9slkWAfefDOSEXHBxdOq9JFV1jYO6cdL5/v0sZlJip3kgfOg5F4NKRAYsOWogx79mAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TTQ6FbjI6FybhZTzgHwNn94rcXiHz5a41NEuv4XKarg=;
	b=YNDnzS7G67dgL1uDGQdQrrrC7/IgkOnYNWOH1JLFJVbH6TkXbOJz9zsqOnHIO0H8VJGo
	 ZCJdGuK5qsVzm7qzwaiHjxqXIoj+BdTUCRdpSUyWpNTbiOkpuE9fyA+NzFjjpPRhXJVYm
	 MQBazRNfMZKzFXXlU2WENglXKbJPkDWCRgTcy/Uxk9K4MgXyji9OAB/pck1SWZbTXW4KY
	 KFKW6JIWD0UrcFNqkwyNIH4YkgQXlU+IhjmSsk755wCLAlEnOmaLLZtzd0FzOo341nxpw
	 cukktMwSlGFYBLZsz0pX9xrKn0PwX714P0ClPVUjfNUc0IMQjne32G4mdRbOTSecXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b="cFNfN/44";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F464606A330
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 20:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F464606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=cFNfN/44
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 39028240101
	for <regressions@lists.linux.dev>; Fri,  4 Dec 2026 21:52:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796417530;
	bh=TTQ6FbjI6FybhZTzgHwNn94rcXiHz5a41NEuv4XKarg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=cFNfN/44cIRH9ve/za28lzMt+gjLPy+ARronzQM6hnxAbdJiQNYV+yUBKJOAijOru
	 n0gTMpLE/JymyIlTAce+PZUO9M7WrScIiAMetaVXQkh9bXpN8J5v5r1j4n3CVZn5nu
	 Ml620CK/P3OZ2pBtXwSe7g907zzFaDMev809y665sXUg2/aF3gq9AYU58pD+sLW2lu
	 HlMDgB42ytYTgiD26yZK2tvayHMXU3iQuQNA8Z36+HEZdBRzpPryJMX76rn+V1gXEO
	 1DcB/TwYPta8rxYiA5ZWVVf5RvxWCecmoRAnnYrtnK/TVc0PNukGkTjp/YA6Pzr92Q
	 1MXDZmUJLnuaQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jh3Zx59KKz9rxG;
	Fri,  4 Dec 2026 21:52:09 +0100 (CET)
From: "lmxty" <lmxty@posteo.net>
To: regressions@lists.linux.dev
Cc: alsa-devel@alsa-project.org
Subject: Regression: USB audio crackling on DAC SMSL DO400 (snd-usb-audio) introduced in 6.18.66
Date: Fri, 04 Dec 2026 20:52:10 +0000
Message-ID: <e9af2fe0-1266-4afd-9736-ee4ee3204c0e@aerion>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

I am reporting a regression in USB audio playback with my SMSL DO400 DAC.
Good kernel: 6.18.65 Bad kernel: 6.18.66 (and later, including current 7.x)

Hardware: DAC: SMSL DO400 (USB Audio Class, XMOS-based)
Appears in ALSA/PipeWire as: alsa_output.usb-SMSL_SMSL_USB_AUDIO-00.analog-=
stereo
Connected via USB

Symptoms:
Audible crackling during normal playback on the SMSL DO400.
The problem appeared starting with kernel 6.18.66.
No errors or warnings in dmesg, journalctl, or pw-top.
Recording the monitor of the playback sink produces a clean file:
pw-record -P stream.capture.sink=3Dtrue --target alsa_output.usb-SMSL_SMSL_=
USB_AUDIO-00.analog-stereo test.wav
Playing the recorded file back has no crackling. This indicates the digital=
 stream leaving PipeWire/ALSA is clean and the issue occurs in the real-tim=
e USB isochronous / feedback path.

Additional notes:
Suspected related change in 6.18.66: ALSA: usb-audio: Drop capture packets =
with bogus actual_length (and possibly other recent implicit-feedback / pac=
ket handling changes). Many XMOS DACs rely on a feedback endpoint even for =
playback.
I am happy to provide more details (lsusb -v, /proc/asound/card*/stream*, p=
ure ALSA test results, different sample rates, etc.) or test patches.
Thank you.
Best regards,
