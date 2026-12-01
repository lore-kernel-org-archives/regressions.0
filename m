Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120664;
	b=FCanFWc1zXPvS41/YIgeO2k6fFjMvQB/AXtLAfoNz7+TmsehsvRMhF4J8mt/sbc07pXi
	 ZbiNn/PNuZkWrNkpuP3gp+DDQHrJRT2HZ545FXoXIqTgjNvJWOZI1hYhAjiW9oRQFNL2Z
	 E4kxbpyS9AC2dhGm2iAC5FgGRYVdWRqjgwMe+atUMhRGj92+9cDgAQXL4tG+Z+ZTm3W+v
	 kILYi1F3ISTtU5ZI2GZyoCweUsmqFNgyWqbO7dn6HEgWiMX0NBnnC7M6Yw2X93QLq0Bgg
	 QOXRJTdM1GUYKroQIK0jfzAkp/5+I6fDc6Jk6nnYZ/ehMIUgNEoZ2FBDy6Y9A1QbySQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120664;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=4j3tjePphYBcjYKD4ISwVaJDVLlGd75vdoQZ+JBROl8l4a9eaIC6kGnuairnDQJ3KawW
	 tsM7oJaY/Bn2n8R41UktokDmKVvOxVLLZKY7GG8os75rvJhliXZJA+Dxnchk/mszALkcv
	 uzeGYAqnLKnB8eRSihslGPioSEGRwv33HG0t7EVh3pfx85BmnDRRcYgE/AeFt1kdByf7v
	 EhL1Q4uWozKnVJaB+T9TYna6Ugz064RSK94dHBAXRMUx+kdeiisTLY2oHJJIlSbpgu+Ch
	 KC77Qk3odUau+zje//ob3JgbieuyHjPnyZOiIxs47fM6O+cuLxVxPFUuGjXX6AMKW4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vA23+/gG";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vA23+/gG";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E664606A330
	for <regressions@lists.linux.dev>; Tue,  1 Dec 2026 10:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E664606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vA23+/gG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vA23+/gG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 626D322304;
	Tue,  1 Dec 2026 10:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=UA6msm+ZCqMExn27SI/YAjzN+5tSPEEpms6E58UvpKwq99fuC6LGT/PrM7CXw6zKT2o/VF
	3kZ+YsBJ2Ff0WLv6VrbPnWWnlCAmtP2AXZxXV8X7i3AAXtoznNS7bOLHG0GyS6FHslw0xi
	gZg4Tm4KfQa9U4qFhZKSIpcQK4ce8Rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=vA23+/gGQNWQP51H/ReUKospNyC/PbBOvQLOA/2ADlYTR1jRWji4NH8wIiEoGKmIzj39GT
	qc/g5ybSV7X8zzBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=UA6msm+ZCqMExn27SI/YAjzN+5tSPEEpms6E58UvpKwq99fuC6LGT/PrM7CXw6zKT2o/VF
	3kZ+YsBJ2Ff0WLv6VrbPnWWnlCAmtP2AXZxXV8X7i3AAXtoznNS7bOLHG0GyS6FHslw0xi
	gZg4Tm4KfQa9U4qFhZKSIpcQK4ce8Rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=vA23+/gGQNWQP51H/ReUKospNyC/PbBOvQLOA/2ADlYTR1jRWji4NH8wIiEoGKmIzj39GT
	qc/g5ybSV7X8zzBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1F14D134E9;
	Tue,  1 Dec 2026 10:24:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wybCOlWgDmtjSgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 10:24:22 +0000
Date: Tue, 01 Dec 2026 11:24:21 +0100
Message-ID: <87mrqpz4bu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: michal.pecio@gmail.com,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org,
	regressions@lists.linux.dev,
	regressions@leemhuis.info,
	oneukum@suse.com,
	tiwai@suse.com,
	perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB audio probe on Fedora 7.3.4
In-Reply-To: <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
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
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,lists.linux.dev,leemhuis.info,suse.com,perex.cz];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 28 Nov 2026 13:37:17 +0100,
Flavio Giacchetti wrote:
> 
> Hi Michal,
> 
> I checked the historical kernel logs for both questions. The same X3
> (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> interface 1 on these Fedora kernels:
> 
>   7.2.15-200.fc44: 4 boots
>   7.3.3-200.fc44: 10 boots
>   7.3.3-300.fc45: 6 boots
> 
> I found no disconnect or re-enumeration of the X3 in those boot logs,
> and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> high-speed comparison. I have not yet reproduced the failure on an
> upstream build or identified the first bad commit.
> 
> In the meantime, would you and the ALSA maintainers consider a quirk in
> snd-usb-audio limited to 041e:3264? The setting I have been using is:
> 
>   options snd_usb_audio
> quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;

If that improves the situation, then why not.
Could you work on a patch and submit for upstreaming?


Takashi
