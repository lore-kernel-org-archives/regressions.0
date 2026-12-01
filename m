Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130059;
	b=IPOcQlTWwcjbove3xH2QaLMtiObqyRtvmgwhFU4k+Vz5X/1SK+LQ12PphRgb+YglWeOv
	 SeYCkh5O2MbbOC//QcGkxeIcth49coyZYl/AvZZ66GgfY0Y1IvI50VUEtMQZ4g8WEX6Fk
	 ZPrLPhnFvwCJixKKzXKL9fpdYzyv6cfA9VisycV68+XgHesJpYsyxS1CRdgHXHkwZz3Rx
	 OYcZu/OMa8RddKZZI0XXNi4F0ppPw0novDBXkuz6ncjuYnPglJqBOt4DK5WHrJ8w0z9/K
	 lGB8pa1nYcCMld1P8370l6xEKeH28PPBxuo8X6VuX+3MknCsCSn/D1qQG+ug+GdGKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130059;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=1dWuUIX0Z2URcXqY2h5fC6ycobxWFlL8y7LaT0Sbjws=;
	b=BZmxE6k+LAraKyTxHjd1+k4b9LwWhq+SnnerwDA7IE3/eevz6bqy75/dCZ5yPItZvyFG
	 seDyNH5iJglU3na0e6r3B/73nNLjswhba02GBdtM1q8oi1Ih7vCCLLgwqzr3WU2LVMZBC
	 FWa5eBExDgpwA+MWthHSK7U+ADjwjNQHXO+f+B25YE6100GAPX/+hYxK+l3C/hTKmbajk
	 +5jFPrRn6ezObxSrdb8j7oj0OhRIc5qGellrsBKcOQSG8pH2lqfMnT/ZoqRnlhFojfMTd
	 2WZorwqKV/+zVnZtSLMZoGk8LmgLgKZ+LjrYL8ZfEIcutFMZbwhXRpbEiPtxvJcBTbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNH+8yXD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FrFCEDsF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Zeg0jezb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YqOB0Rs6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8950A606A31A
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 13:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8950A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=zNH+8yXD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FrFCEDsF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Zeg0jezb;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YqOB0Rs6
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6CE991F835;
	Tue,  1 Dec 2026 13:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796130056; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1dWuUIX0Z2URcXqY2h5fC6ycobxWFlL8y7LaT0Sbjws=;
	b=zNH+8yXDzylXJG/+OvXl34GugCCqSP/HhL5Gb1znxQClWeIdMLh5SvMUO2C3xFZlL2B9fh
	i7emjDXuYMABukU8zUKXQiDWyWV8+rkf7wtyIMmKmuKrftxbgfToZHXddmkkNRW6uvFFag
	3q+6J3lTXifMjDVHn8zAs6p/QbOt0rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796130056;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1dWuUIX0Z2URcXqY2h5fC6ycobxWFlL8y7LaT0Sbjws=;
	b=FrFCEDsFwuG/Cw/6sIIstC4qquyyr8slAPyaKw9QkQRQz/7DbZMrhJsaqMEmwAZZl7R0Im
	Xvr/UMwMbz0r9gCg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796130055; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1dWuUIX0Z2URcXqY2h5fC6ycobxWFlL8y7LaT0Sbjws=;
	b=Zeg0jezbTeK8Bjs2X3s9hai0XEvaeQojyPYd9vhH7Cd5WMvQaZxNDUVB3J1v6LN1t/FuGW
	TwZZdNpYjMVq9RtnSN2Ju2xJ1DqXBZTnsF2mVh1AmHaAzz6WBsDJkBqLYduD3i+BLmD8ju
	uXAiWbr9fIHBi/SpFQQtC1gGMxJAQDU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796130055;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1dWuUIX0Z2URcXqY2h5fC6ycobxWFlL8y7LaT0Sbjws=;
	b=YqOB0Rs6/JcGrk38KpuuQT5oYpkdII+AE/4SAE6oMTcBH/araopR4sbGWq6J71IBMFzona
	K3BP3VDOcuE5REBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2C55F133F6;
	Tue,  1 Dec 2026 13:00:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VQsyAgfFDmtGcQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 13:00:55 +0000
Date: Tue, 01 Dec 2026 14:00:54 +0100
Message-ID: <87fqwhyx2x.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Flavio Giacchetti <flv.giacchetti@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org,
	regressions@lists.linux.dev,
	regressions@leemhuis.info,
	oneukum@suse.com,
	tiwai@suse.com,
	perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB audio probe on Fedora 7.3.4
In-Reply-To: <20261201133002.3ca8e13a.michal.pecio@gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
	<20261201133002.3ca8e13a.michal.pecio@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_SEVEN(0.00)[10];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,gmail.com,vger.kernel.org,lists.linux.dev,leemhuis.info,suse.com,perex.cz];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80

On Tue, 01 Dec 2026 13:30:02 +0100,
Michal Pecio wrote:
> 
> On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> > On Sat, 28 Nov 2026 13:37:17 +0100,
> > Flavio Giacchetti wrote:
> > > 
> > > Hi Michal,
> > > 
> > > I checked the historical kernel logs for both questions. The same X3
> > > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > > interface 1 on these Fedora kernels:
> > > 
> > >   7.2.15-200.fc44: 4 boots
> > >   7.3.3-200.fc44: 10 boots
> > >   7.3.3-300.fc45: 6 boots
> > > 
> > > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > > high-speed comparison. I have not yet reproduced the failure on an
> > > upstream build or identified the first bad commit.
> > > 
> > > In the meantime, would you and the ALSA maintainers consider a quirk in
> > > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > > 
> > >   options snd_usb_audio
> > > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;  
> > 
> > If that improves the situation, then why not.
> 
> Because it was apparently never necessary, until an unknown and most
> likely unrelated change caused some problems nobody understands.
> Unless 22247f502468 is somehow responsible, this bug is practically
> guranteed not to be a your problem:
> 
> git log --oneline v7.3.3..v7.3.4 sound/usb/
> 2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
> 22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
> 43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
> b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
> 60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
> 658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200

Aha, I thought Flavio's suggestion was something that isn't directly
related with the regression but an improvement in general for that
device, but if it's about the recent regression, it's a different
story, of course.


Takashi
