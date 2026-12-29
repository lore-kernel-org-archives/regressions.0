Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798579513;
	b=Vsn0KdG7YSwlmUgO103zPomGJirr6WjiC16qIRzs39iOves9xymnPk9FKYDdAQJKiRp0
	 uTQT8BH42ej8bWbFcLs1k37y4ZF935232y4dqQDkqi+atTBPmdr/joG9nLSQSTrRqoTzL
	 GNTP975MxFDxP78pfko9YvMDBLqL9rldg8WTU57d5AUbIeV/HlEHVaA+xCVSTdyXcVVMu
	 ReUJOdY6ZBUrAjHsNY12oY+9sTH18NHCSZdr568PS6FIl8ZjhtmSAQLMssyJIq/W9ZDnw
	 f0OtAa5NGwLL5pwXTPIF75e3IFI5rEjxikpPb/HWQnrCmT4ux/A0D85z4yBkucTmuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
	b=QKApyGG/m+4DQfZvNMJaYYNvgFaZKdz5HveKQ9CD4dA6qXIp7+rw1MU8LUkX949hw3OC
	 ruR/pm+vqVGAJ4cIidoGuXC5MRJYC5t3G3l/6TRwUPiVUzUdqp1dpmbgpHNbiWHwmYvjY
	 q+f4bmBzK4N07H46If61K298XTJkYbBIon1DRI/oBhKAitg5qnuS7yPOl2XtPdJcKOaRy
	 hbtBFehdVuoi8TId8scDJ0dzj64ni89seLw/2rPRsPoZY70hpuZv3Mcpkowiw1TFIs+3H
	 QNgeU6WkaJz/BbSbHS481u9hSj7aVd1Xx2GkELpQD77Djj16V0xxic/ld2KIhZCFceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+P61hod;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F61606A682
	for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F61606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+P61hod
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so47484855e9.0
        for <regressions@lists.linux.dev>; Tue, 29 Dec 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798579511; x=1799184311; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=C+P61hodBie/7n9GyZeWqzjsC+fay1Xn6SYeGWyreZfU1PqqCuFJvBCAZZl5/a4SWi
         05w7tj9xpsLmf5FVjRAeIxAx/AFohYSOuZMAWOhy4RRElFtGRDXHjr7F4vRsF3hcPTGl
         9HzDbHNSCFGcsreCqPL6oQoPTfWtLu5ytM4dDubtM0aErkf/c/cJaSvEHCR+Nc94J44q
         SR/cM3vjtnPALb2xPkEK2p4MAIKZ7rNw7llbTqXhTOOFNM5IDBq8RORNAv92YAtWtJCv
         cg9/k5Gi62k/ykCp0qpb/ska7sev8Dfe2gW9MHNWnCRW9RLdBXedJD/DwF6aZKTLJF5+
         X0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579511; x=1799184311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hhkbgApY2D8nFievO18B4uE/dTD2xYZ+RFcs9WbfKfM=;
        b=eyane0V/S0SM19DbFLluAVjW3b2ZrFd1oWgqap49RBfdZli9n8IS71yCoKKwITC5Ge
         Ld9tkASA9pV25OQqoLf/T2NDyFF8ymo987jreICZWuFDUayxOEQwToxbO87gzxWA035/
         zMk0wJHaS5eZo1IbT1qj7rtJpj5lHIgpgUEd0VjXzG9QOztNlUbtJFMqpJgpsW3p29tV
         i/lVrB8DxoVb1Zcw4v4QUXGIGCT/oYhAJ8ovt4qAduo6luj1CZfSnFrbBofqJtAspeRJ
         dYgJ7Q91CDgIxuzQJXDzdKOju69d9uDhHmZIuRzXsH7SUYzz0q5jABxv47e0yk7peYf2
         LbMg==
X-Forwarded-Encrypted: i=1; AL+hErGySqouG5xwJUN8rZJbKe3KA6MsOW975P4dnaXPNGRoFvmgQvwj+Qsmvv1X8oZartSEk0VrR+0b/rWnPg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsnSq+fkEmYwtdMV1gWMv7vSJ1k6PoT1DZxhYtvVcm48tjQMNz
	3MEKUCNvEIejsH6LpzYxar2XqMPP8oYrVgKpycienav4nA4vHF4zpkSgeChjLg==
X-Gm-Gg: AZFdTZdLvDRqK2pHdEQ2Pd5DcxxqJGw1xA3S7qwXPw9ytb5cHXES6hNV+aBXbWQA/Rh
	XAjo8yzAl5dgt8CHcd7wASW7i4J1x8qPCNfJdSqfJD/7F4TCFdmrNSapLCWQ8YxM3pq2FbSnP0g
	SSn22kvKmkacO+ffFxHKTC624taMtaa7g7mjoe87lUS9A9nQdriB9J8It88oTELcTlhphDJQksf
	5354Y/7AyY3p2GFKKSgo8a9yiHTwd13cL8HXa+cT0rKBfyhF/ToKMxb9A+uCgkwJrWAjbrsnSHj
	d67ja2SKfQEh3ZdMN06pyTSIcCLLgIJ9ITZuOh2gvATga5nnIUKbAgCEh3elOUNEvuhXx0tcQfu
	27l4Pity+POtTQYlhxc+vVIqKsyRl4V3bvWOdRok95Bei7krhU3GiKcIdgCHrDgbfhk24XC3iFt
	pKGq27YJOV3+HYntRBMBkEXECuVTHNWHZuNo0IAc+2X+0WMmnPUiDDqCt9BIS1inoHfEqMHnyX2
	IimvXnUxy1c9NH5UjwrspzTotPsWsxmF91RlQjtoEFqaxl3uVDDubVr11aBXP2ATpUf/xLS5VBB
	E0SIkvT5LJu2K8klIHFWbtlW3t6xKvZoGTOYCQZ/3koKdifnJeQqyCKynfNwJ4Vg18zybQG8Wzd
	dcw6P9dFD0+lO+cLTNu0=
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr411899145e9.13.1798579511264;
        Tue, 29 Dec 2026 13:25:11 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm810063555e9.5.2026.12.29.13.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:25:10 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: sfsarfe@gmail.com
Cc: srini@kernel.org,
	broonie@kernel.org,
	linux-sound@vger.kernel.org,
	srinivas.kandagatla@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
Date: Tue, 29 Dec 2026 23:25:01 +0200
Message-ID: <20261229212501.383-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the report and for testing the changes one by one. That
commit is mine. I have no Q6ASM hardware, so it was only compile-tested,
and I can't reproduce this here.

> - New hardware pointer calculation only: playback stalls.

I may have an explanation for this case. Before the commit, the position
stopped one frame short of the queued data, so the buffer never looked
empty after an underrun. Now it does, and userspace can recover by
preparing the stream again. Without the queue_ptr reset, queue_ptr stays
ahead of the new appl_ptr. Both are unsigned, so this in q6asm_dai_ack()

	avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;

underflows, and the quotient becomes a large positive int on 32-bit. The
driver then keeps queuing writes until the SMD channel is full and
qcom_smd returns -EAGAIN (-11 in your log). The ALSA core then restores
the old appl_ptr, but queue_ptr is not rolled back, so the following
writes can fail the same way.

That does not explain what starts the stall on unmodified 7.3.11, where
prepare resets queue_ptr. Could you please send, from that kernel:

- Whether it prints the -11 error too, or only goes silent.
- The full dmesg from the start of playback.
- hw_params, sw_params and status from /proc/asound/card*/pcm*p/sub*/,
  with status read a few times after the sound stops.
- If CONFIG_SND_PCM_XRUN_DEBUG is enabled, a trace of the snd_pcm events
  (/sys/kernel/tracing/events/snd_pcm) from the start of playback until
  it stalls.
- Whether plain aplay on the hw device, without a sound server, stalls
  too.

If the -11 error is there, it would also help to print appl_ptr,
queue_ptr, avail_periods and i next to the "Error queuing playback
buffer" message in q6asm_dai_ack().

A link to your kernel source would be useful as well.

Thanks,
Vladyslav
