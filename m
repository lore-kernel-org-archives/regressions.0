Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243582;
	b=MxUZ4ZkimzwIeam1a6vowsFw5kG/c3kLXlF2VFog+OksPTt6056THhKc/12vPgveylxR
	 htUfd9gDDN4cFvFmLN1nirF5RqalSgG0E8KKBZ5KILHDQ8Xv2ysfdEKZwZluFWiII9b0w
	 LhInZdBwqq+dZBEjEgieAWJBbH5w+zAdNp7kPQCeo6FO3Lu00y8Q16ebJX8QaaEmNp0y6
	 BgWdSNHS0J+B5x19VicUV5ACR2zVeQmNGGlGXYdp3/O3pmcY6IGby8XymUhcYo1eclQ5x
	 jqBHklsE3/rdqSkc0NKJaxIkkFzE2efwy4l3bEYQpqQxrkRCI8y36jW3kDnWLdFpEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243582;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=1gTIKHmg0eGWyBxn0l9oNCUxl4AvLiRd6FhmKBCN/c8=;
	b=gZu5s5YwK9Xqi1i5MVt0Cz45p6jIuRLFWlKXzCOMz93OQmTZYHLS5qZNFk5vpnLoyzY5
	 79o9jB5h7grfwaZocmmH12hgc01kZUsuTSOqVDcILHPQPKwy89mduFqCELPQQ3aOtPSOq
	 /D4ti+r8Hr7M0HVcsrNys+kiwEh5vWHCzb6jExYs/0RHYnPdGGZ4QrFjhvmacxp8LtjrB
	 SzyDTkwSnCB8X1cb57BcV8jsMhR1b8gWK2GzGp+JPNos9gy+JQw4jVU9luKtGeiQiqiRd
	 0g8R7p3f4qaJqBK7CAqDQBNe80iMTs2qVgPcyn/unit909cGkqQWPPUkDdRTHU2qK+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0Ayi60N2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="V/P5So8W";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0Ayi60N2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="V/P5So8W";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E0C606A31D
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 10:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0Ayi60N2;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V/P5So8W;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0Ayi60N2;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=V/P5So8W
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1360922772;
	Mon, 14 Dec 2026 10:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243580; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1gTIKHmg0eGWyBxn0l9oNCUxl4AvLiRd6FhmKBCN/c8=;
	b=0Ayi60N2X2eWQmjZhvJ0k0NNVZo4ZG6Gc8kUG/KZgsLZ8X0ztR4chU24vXKbax0x3aEelL
	n4jrflSj51sSqOlRZbsGqDoA0rl4IGfQ5WKq59VIxOfS+rT2rXVzOjg2qBKg1KsXgQhRuc
	uXcZORdsjowGaptjNPSyd7x3ENLchNw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243580;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1gTIKHmg0eGWyBxn0l9oNCUxl4AvLiRd6FhmKBCN/c8=;
	b=V/P5So8WHQwnxDpD9Ctl5oe7zHuCfM8HlGsb3H20FqSFQ5iu4FEIjyGZJz4EqFozSkRsA6
	v4xqy6Y6kdE/PbBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243580; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1gTIKHmg0eGWyBxn0l9oNCUxl4AvLiRd6FhmKBCN/c8=;
	b=0Ayi60N2X2eWQmjZhvJ0k0NNVZo4ZG6Gc8kUG/KZgsLZ8X0ztR4chU24vXKbax0x3aEelL
	n4jrflSj51sSqOlRZbsGqDoA0rl4IGfQ5WKq59VIxOfS+rT2rXVzOjg2qBKg1KsXgQhRuc
	uXcZORdsjowGaptjNPSyd7x3ENLchNw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243580;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1gTIKHmg0eGWyBxn0l9oNCUxl4AvLiRd6FhmKBCN/c8=;
	b=V/P5So8WHQwnxDpD9Ctl5oe7zHuCfM8HlGsb3H20FqSFQ5iu4FEIjyGZJz4EqFozSkRsA6
	v4xqy6Y6kdE/PbBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A29601344F;
	Mon, 14 Dec 2026 10:19:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 4ZR/ILvCH2sZIwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:19:39 +0000
Date: Mon, 14 Dec 2026 11:19:39 +0100
Message-ID: <87ld5s5flw.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Shao Kaixin <shaokaixin2002@126.com>
Cc: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Zhang Heng <zhangheng@kylinos.cn>,
	Branislav Klocok <branislav.klocok@orava.sk>,
	Jeremy Bryan Smith <helamonster@gmail.com>
Subject: Re: [PATCH v2] ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1 Carbon Gen 6
In-Reply-To: <20261213154915.17804-1-shaokaixin2002@126.com>
References: <20261213154915.17804-1-shaokaixin2002@126.com>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[126.com];
	FREEMAIL_ENVRCPT(0.00)[126.com,gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,vger.kernel.org,lists.linux.dev,kylinos.cn,orava.sk,gmail.com];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sun, 13 Dec 2026 16:49:15 +0100,
Shao Kaixin wrote:
> 
> Headphones on the ThinkPad X1 Carbon Gen 6 (ALC285, 17aa:225c) hiss
> while a playback stream is active, even with digital silence.
> 
> Commit 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to
> Headphone on ThinkPad X1 Carbon 6th") added a PCI quirk that preempts
> the Lenovo pin quirk that writes coefficient 0x36. Commit 715cab5c2b0a
> ("ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th") chained
> the entry to ThinkPad ACPI for the LEDs, still skipping that write.
> 
> Chaining through ALC285_FIXUP_LENOVO_PC_BEEP_IN_NOISE instead would also
> run alc285_fixup_invalidate_dacs(), forcing speaker and headphone onto
> shared DAC 0x02. With alc285_lenovo_dac_rename() renaming that shared
> control to "Headphone Playback Volume", it dropped to its minimum on
> unplug on this machine and left the internal speakers silent.
> 
> Set bit 14 and clear bit 13 of coefficient 0x36 at codec initialization.
> These match the bits used temporarily in alc285_hp_init() and the
> corresponding bits of the pin fixup's 0x57d7, while preserving the other
> bits and separate speaker and headphone DACs.
> 
> Across two independent boots on this machine, this masked update kept
> headphone playback quiet before and after S3, and internal speakers
> worked after unplugging the headphones.
> 
> Fixes: 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to Headphone on ThinkPad X1 Carbon 6th")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Kaixin <shaokaixin2002@126.com>

Applied to for-next branch.  Thanks.


Takashi
