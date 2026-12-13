Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151316;
	b=ibZApASBidxytfASj1MvR3/fix+/Plf0DSTSKWgxySTLQTInSIiYXtpLu7LiNiZzSfRM
	 dgGWF922eRK/OhR8lwUXcPlcsXYP4OlJo6DtIHT2gP9LffMUiSCq1hs6E8h0nnSnqPcL9
	 1URDw+dlWRS2Usv3shwunNTFg2Y2LcTlPHYpva0cd8UNs658Yh07C761dq/TZumqHR1/8
	 UJuxdD3HDpRcRcEPjtf4Tww7jRjcJ0cKomjbbA89353QHDMTcLOBPtGXkjrmOumImiLcS
	 Anec1cYSxs4a0nx5fmCbmoxeouetCqUO7sW4FI8oj3DNUEUbQd8VrWyc0M2nFyKYf0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151316;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=9jpBDeLC9kKwTHaNGbhd2Pl0f5HY8iuzVl8jRbqQgBI=;
	b=IBGAOhKKz74MBA+B2Ik7SeG2ViXkotdA27VaId7JV6oXN3k4GZ5e8JnqF3m9+RobeZQm
	 XA9PTninlaSkuTax15AHPoleQ0TLd7gTdeW3ladCV3F/97LvH1rZJua6yOUdUWhVL0tpd
	 W6v9Ily3pH40ZZMYejsD676W/BHEEZeHHR4A/LOx9fyGrG/F6EROIVL4stzW8ZQvTMv4k
	 Y18ZfZW74ug5ngJgtrxcaQpbO34PEHCaNv3RJQE5UMVqsUoGmKfaFRNT4TA9cF/ZfsF8R
	 GB/Fx/I2cB05cDFMUXsHT/Jy/v1bKX21+5PZqS9y2b8K5pqSxbCxrPFG8OsE/DkYMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rLdjr8bD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4diqz5uK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rLdjr8bD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4diqz5uK;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A83606A334
	for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 08:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A83606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rLdjr8bD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4diqz5uK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=rLdjr8bD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4diqz5uK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CF4FC22504;
	Sun, 13 Dec 2026 08:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797151313; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9jpBDeLC9kKwTHaNGbhd2Pl0f5HY8iuzVl8jRbqQgBI=;
	b=rLdjr8bD+RcPy8JHFQ1NszsrBAd95jEwOToMZk3NHhy2Tafhbx2f4rJ1ZzlHBzEYWeiUHr
	RHVlJ6VNur7L9TYWjCGNyXIGexlLMEZG7nkwNE5T4ML+5+hnrMM7rnpKuOB+QE9/2UHssw
	9p9fUliNGN/ViPdNdqwZS+XVIP/kdoA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797151313;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9jpBDeLC9kKwTHaNGbhd2Pl0f5HY8iuzVl8jRbqQgBI=;
	b=4diqz5uKfW3LNz5HkDnFuSI4n3vJ0EpNL9flqzzWk8yLth5QKAtW6qC9oMoHIaYX/4Lq/L
	wZDIi/Wul9KF30AA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797151313; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9jpBDeLC9kKwTHaNGbhd2Pl0f5HY8iuzVl8jRbqQgBI=;
	b=rLdjr8bD+RcPy8JHFQ1NszsrBAd95jEwOToMZk3NHhy2Tafhbx2f4rJ1ZzlHBzEYWeiUHr
	RHVlJ6VNur7L9TYWjCGNyXIGexlLMEZG7nkwNE5T4ML+5+hnrMM7rnpKuOB+QE9/2UHssw
	9p9fUliNGN/ViPdNdqwZS+XVIP/kdoA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797151313;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9jpBDeLC9kKwTHaNGbhd2Pl0f5HY8iuzVl8jRbqQgBI=;
	b=4diqz5uKfW3LNz5HkDnFuSI4n3vJ0EpNL9flqzzWk8yLth5QKAtW6qC9oMoHIaYX/4Lq/L
	wZDIi/Wul9KF30AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3AC1213326;
	Sun, 13 Dec 2026 08:41:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id FPHKA1FaHmumYgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 13 Dec 2026 08:41:53 +0000
Date: Sun, 13 Dec 2026 09:41:52 +0100
Message-ID: <87zeu9vagf.wl-tiwai@suse.de>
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
Subject: Re: [PATCH] ALSA: hda/realtek: Fix headphone hiss on ThinkPad X1 Carbon Gen 6
In-Reply-To: <20261212224021.55341-1-shaokaixin2002@126.com>
References: <20261212224021.55341-1-shaokaixin2002@126.com>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[126.com];
	FREEMAIL_CC(0.00)[suse.de,perex.cz,vger.kernel.org,lists.linux.dev,kylinos.cn,orava.sk,gmail.com];
	FREEMAIL_ENVRCPT(0.00)[126.com,gmail.com];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	TO_DN_SOME(0.00)[]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Sat, 12 Dec 2026 23:40:21 +0100,
Shao Kaixin wrote:
> 
> Headphones on the ThinkPad X1 Carbon Gen 6 (ALC285, 17aa:225c) hiss
> while a playback stream is active, even with digital silence.
> 
> Commit 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to
> Headphone on ThinkPad X1 Carbon 6th") added a PCI quirk that preempts
> the Lenovo pin quirk writing coefficient 0x36. Commit 715cab5c2b0a
> ("ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th") chained
> the entry to ThinkPad ACPI for the LEDs, still skipping that write.
> 
> Chaining through ALC285_FIXUP_LENOVO_PC_BEEP_IN_NOISE instead would also
> run alc285_fixup_invalidate_dacs(), forcing speaker and headphone onto
> shared DAC 0x02. Because alc285_lenovo_dac_rename() renames that shared
> control to "Headphone Playback Volume", userspace zeroes it on unplug
> and leaves the internal speakers silent.
> 
> Set bit 14 and clear bit 13 of coefficient 0x36 at codec initialization.
> These match the bits used temporarily in alc285_hp_init() and the
> corresponding bits of the pin fixup's 0x57d7, while preserving the other
> bits and separate speaker and headphone DACs.
> 
> On two boots with this change, headphone playback was quiet before and
> after S3, internal speakers worked on unplug, and mute LEDs tracked
> state. AI tooling was used only for build and test automation.
> 
> Fixes: 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to Headphone on ThinkPad X1 Carbon 6th")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shao Kaixin <shaokaixin2002@126.com>
> ---
> Testing & tooling notes (for reviewers; placed below '---' so git am
> omits them from permanent commit history):
> 
> Hardware test summary on ThinkPad X1 Carbon Gen 6 (20KHCTO1WW, ALC285
> 0x10ec0285, PCI SSID 17aa:225c) on mainline c7e6e95444f8 with distro HDA
> early-patching isolated, power_save=1, 45s digital-zero WAV at 20% volume
> (Master -41.25 dB, DAC amp 0x20):
> - Unmodified upstream (2 boots): steady audible hiss on headphones
>   (confirmed pre- and post-S3 on boot 1; pre-S3 on boot 2).
> - Full historical chain 0xad -> 0xa4 (1 boot): headphones quiet, but
>   internal speakers were silenced on unplug because shared DAC 0x02 was
>   renamed to "Headphone Playback Volume" and zeroed by PipeWire ACP.
> - Exclude DAC 0x03 alone (1 boot): headphone hiss persisted and internal
>   speakers were silenced on unplug.
> - Full-word write 0x36 <- 0x57d7 without hiding DAC 0x03 (1 boot): quiet
>   pre- and post-S3, speakers worked.
> - This patch (2 independent boots): quiet pre- and post-S3 across all
>   four 45s intervals, separate Speaker (0x02) and Headphone (0x03)
>   volumes preserved across jack cycles and PipeWire restarts, F1/F4 LEDs
>   functional. Hardware COEF 0x36 readback and hardware PC beep stimulus
>   were not separately instrumented on the tested pure builds.
> 
> Tooling disclosure (per Documentation/process/generated-content.rst):
> The driver code was written by the author and evaluated by human
> listening tests across independent hardware boots and S3 cycles. AI
> tooling assisted only with reproducible module build/test automation and
> pre-submission changelog review.
> 
>  sound/hda/codecs/realtek/alc269.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
> index 522efd599..af221c31e 100644
> --- a/sound/hda/codecs/realtek/alc269.c
> +++ b/sound/hda/codecs/realtek/alc269.c
> @@ -2743,6 +2743,9 @@ static void alc282_fixup_asus_tx300(struct hda_codec *codec,
>  static void alc285_lenovo_dac_rename(struct hda_codec *codec,
>  				     const struct hda_fixup *fix, int action)
>  {
> +	if (action == HDA_FIXUP_ACT_INIT && codec->core.vendor_id == 0x10ec0285)
> +		alc_update_coef_idx(codec, 0x36, 3 << 13, 1 << 14);
> +

I guess the vendor_id check can be dropped.
This quirk is specific to alc285 (and only for this lenovo model), as
it name stands.


thanks,

Takashi
