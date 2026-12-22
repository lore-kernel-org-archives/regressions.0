Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977968;
	b=mtsGKajeHt0LymNsc7cbU39i+6YHpL87nZSpq+MPUZplEgZKvyXUxS4iyC092YZG7SjD
	 dpsVHo4xC00cgSbAoOcEt7hBVLwhM4TekRA/HliVDX9fWYwYFQVzmmDvZlWs+o7iRaIWO
	 sgf68+EqcLHJlf0zLpMCUXup4QUgAK9faACwEO1DzSgOMJsAQu+s4VdQGk18JCk4ucG1o
	 YzkBIaVdfDmoufg2VKCoDJ8rpVVaPb5g3ClY8M8LzVBG8+nkuXe/rrUDaL27KEbOkiqRE
	 tXfwXCfsEFdDBvL6gnoXejXXvJF8ZT3klzFNjqKT3RG80mUGMuKTV1pCaEPFHBR0n7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977968;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:X-Chocolate:
	 X-Operating-System:X-Uptime:User-Agent;
	bh=gnqqn1Ktr0Vr+inYJbjTgEY3O96gq95zTohGlIa49r8=;
	b=cFyXpFa+oOJABtg/cMcjO2CrkAwa8nxE7NU4zXlvkSJIXKyKTy9ko8RYc6+AYKXoISYY
	 HVAQ1GlZD4v3p9M4lBdhQ4rDzALeKM9Pij/LPSlMpSAatOVccHack9EF6z+guA1Ukb1DM
	 htUFxXRID1zeJ8jy0/FWGr8HbjW8eJtq4RmU/yD4GrPAxBvZAiimlAKrrev+crnFYJidD
	 m+0f6cBPxmOv6OQsvVl7emGc5D4UgUghK34SmFSiNB3oDWLODRm3RLfNkJKAlQesi+TZ2
	 FAVEDffLsFJ07mUL7vme1An42JpnbZi+rAVfM1XOFrcfyUK8GFDMniZMhSk2KmIrTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=DrEhBvAB;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3845606A31A
	for <regressions@lists.linux.dev>; Tue, 22 Dec 2026 22:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3845606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=DrEhBvAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=gnqqn1Ktr0Vr+inYJbjTgEY3O96gq95zTohGlIa49r8=; b=DrEhBvABrg2TNOQB
	QqY5F9NXxWZKrYXyW9xqteBPB9A4fhN568mVuFXswcnWpRoSFth/mBN+PFdJl8PCGlfOCEo88Mh0/
	UkSHtRVObfdpxfdPsRN0fSjLdt6qRqHaSqVjNx49ucchzhAUNiorMG0nEm5MJc+5GmCTyy4Lj7nk8
	rYXMupR88pjtiX2kuBtTgGhaiqX3+Nqt9P71pA15xP7YGv6dVAZ3tqu99+uwGFMchqjWgrIEDQAPE
	gxNWVmLnoSIYqsRaJkNbK14r7fJoQfP8oAhwJcL8OebT7Ayr3hnRZ2Ios7s6KJvkbQYyuHQ2CXFgO
	z5rdGTFJbaBCP+95og==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xg8CW-00000002Ono-1WM9;
	Tue, 22 Dec 2026 22:19:20 +0000
Date: Tue, 22 Dec 2026 22:19:20 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: regressions@lists.linux.dev, regressions@leemhuis.info
Cc: harry.wentland@amd.com
Subject: Regression with audio and lightdm-gtk-gre crash in head
Message-ID: <ayr3aPtaYJyujvp4@gallifrey>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 22:09:36 up 6 days,  5:54,  2 users,  load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

Hi,
  I've not bisected this yet, but somewhere between
  7.3.10-300.fc45.x86_64
and
  Linus' 21st december c912c0c963de8cfd561de2f7711a06eb3a623f6c on head
I'm seeing a pair of odd regressions, AMD GPU _may_ be a common point:

  a) I get no audio output through HDMI
  b) I get a crash in lightdm-gtk-gre - it won't start, but I can
manually start an X session with X&xterm and then run a full session.

  (Whether a is due to b I'm not sure).

09:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Lexa PRO [Radeon 540/540X/550/550X / RX 540X/550/550X] (rev c7)
on Ryzen 9 3950X, Fedora 45.

(Note this machine has run upstream kernels plenty before).
I'm using Fedora45's .config as my starting point.

The lightdm crash ends in :
#5  0x00007fbe2a29aa32 in g_assertion_message_error
    (domain=0x7fbe2a6722b4 "Gtk", file=0x7fbe2a682a2f "../gtk/gtkiconhelper.c", line=495, func=0x7fbe2a6db410 <__func__.4.lto_priv.88> "ensure_surface_for_gicon", expr=<optimized out>, error=0x562214a9b060, error_domain=0, error_code=0)
    at ../glib/gtestutils.c:3648
#6  0x00007fbe2aaa8f89 in ensure_surface_for_gicon (self=self@entry=0x562214c69740 [GtkIconHelper], style=0x562214c8f070 [GtkCssStaticStyle], dir=dir@entry=GTK_TEXT_DIR_LTR, scale=scale@entry=1, gicon=gicon@entry=0x562214c8e9c0)
    at ../gtk/gtkiconhelper.c:495
#7  0x00007fbe2aaa9346 in gtk_icon_helper_load_surface (self=self@entry=0x562214c69740 [GtkIconHelper], scale=1) at ../gtk/gtkiconhelper.c:567

For alsa differences on the working one I see:
---------------------------------------------------------------------------
Node 0x02 [Audio Output] wcaps 0x221: Stereo Digital Stripe
  Converter: stream=0, channel=0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
Node 0x03 [Pin Complex] wcaps 0x400381: Stereo Digital
  Pincap 0x00000094: OUT Detect HDMI
  Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
    Conn = Digital, Color = Unknown
    DefAssociation = 0xf, Sequence = 0x0
  Pin-ctls: 0x40: OUT
  Unsolicited: tag=00, enabled=0
  Connection: 1
     0x02
Node 0x04 [Audio Output] wcaps 0x221: Stereo Digital Stripe
  Converter: stream=0, channel=0
  Digital: Enabled
  Digital category: 0x0
  IEC Coding Type: 0x0
Node 0x05 [Pin Complex] wcaps 0x400381: Stereo Digital
  Pincap 0x00000094: OUT Detect HDMI
  Pin Default 0x185600f0: [Jack] Digital Out at Int HDMI
    Conn = Digital, Color = Unknown
    DefAssociation = 0xf, Sequence = 0x0
  Pin-ctls: 0x40: OUT
  Unsolicited: tag=00, enabled=0
  Connection: 1
     0x04
Node 0x06 [Audio Output] wcaps 0x221: Stereo Digital Stripe
  Device: name="HDMI 2", type="HDMI", device=8
  Converter: stream=1, channel=0
  Digital: Enabled GenLevel
  Digital category: 0x2

---------------------------------------------------------------------------

but the broken one has both 'Digital:' without the enabled.
Also on the broken one it's showing 'Subdevices: 1/1' on the monitor I feed
audio to, but 0/1 on the working kernel.

Shrug.
I'll bisect.

Dave

-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
