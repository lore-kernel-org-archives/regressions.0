Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635010;
	b=3XsYmNjhKRh8vwfIDi9OBIxiqJe5a6Mjk3icgwxXwzYEBBGjHtnT34zYkPVTGOFv0Xz/
	 slmxS9WlslxuQ0TCSgLA73cEVnANoNjJAwQSA16n3Jl184l9WFQGFg0cYAZTajAeuKA10
	 aQwKpiiSNB9DGPHL9we73mBOJ8sMnm+Is2dZaB+hJbA3sSc5u2XuotCjI4j37X0+0CsFK
	 Zm3xf0ZEqzBCL+S0wJgu8tf6oaiwKmB6mkYEPxWtceTpcIO1I/sbqHpymCrZWnRq9BSsF
	 i+pGQodBsmA6E+YY+knjB97RHml2Qo6ghEz9moXBJcXo60Aa7XufxrxTSxwgBjosJng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
	b=0izXD/A4FqF3pQ7tQ5PGVqh2Fx5UgCdyj4OifbK9/sCdlZwiR1DWtNOLO7Dirpd5JO3S
	 qeFA0EWCyygRaV0hx6znYFR+tJNroxlgeGhA5Takpt7kEFq669fcdVWDo4188UDu63cbO
	 8+1WYIPZ4R87XFOTEeIMyoxmbaDY7sRh8A2NqwzVy5TjdreFGdc/FFHO8AxCu7TW0zn9e
	 BlQ+EOA1/cFWIgbd47WcabTaLY8jKE177QWspbAjV4e+jxcWtyGVbz9Z5Nhyeajzz2Thy
	 D9hzmpzHYuF5fnwTNB/PQdWXCuiWM1L59ak2W41wRXsAIHH8BGb3yr8x8KrYuD7RC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WommhliE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BE3606A335
	for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 12:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BE3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WommhliE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6413897f8f.1
        for <regressions@lists.linux.dev>; Wed, 30 Dec 2026 04:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635008; x=1799239808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=WommhliEe0vWkS/GmruTs7ER2TAygUdSR9s5LmcC5bTDZT3imMNbYrerVthXWH/N8W
         jvMLIgfTp9ypkMFVIOHKW3qEesNyCnilny0kq1H77lWlGAywbpuLIesu+NcpqV2a+Ey6
         1/ZQBFq9bT76x9KN/ALLzLs8s5BWfLOsGNMSFDQmEWBji704ydkMEMHBQrfNatvhCM7Q
         wb/g+zE9ji3D5yzoVXjRiCNY9wZI9GJiN1SMQC5ZFezsZ+ruJ25f7F8rN5SDwBzOClAf
         OKjnp2dIAATjHgZzhOovgjddVyjy5KTjPxdlfrxreSTBd2k/epGIGlMZoZHeE6Rb6tyE
         er1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635008; x=1799239808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKF16rzKYK3QgEMLoHtWhtZ09vp8U+XVAOZuDdC9Mkg=;
        b=sofbgofgJwiocG2v1TnSYfewkIt9akRhuKFCWlBq2L7I8wWQcc73SXnvVcjUGUaY6i
         KYqOqYCsohrQrcYNrxA3QD2hO1uRSx35f9P9GlkJt/s5iHZF8JJbl9uUsZQrCS4VLSXw
         YSnCLDc0H7CkZf1H9qg3A0LJj0VZMsBnnSTxw1vU2PteVZ878UB0PYWtwGc2yeoMv93k
         zCHBHzyddT5y9s9DwCLsDqZ4C5A9Sp3EnsoAtpjnFD0vrRErA5vHtRaRoc2iZuzwDm/O
         c41xk/9MAk158sF+pXPN2UQX6xf5Sq2z06TFlKNR6E0HpKc4LrxWa3UqWvWkvTl3Tp2P
         /5jQ==
X-Forwarded-Encrypted: i=1; AL+hErEugCb5pbYYP1zPOu75K3V89IepZOHuTZPmCwtqfsrmDEXs3wiTWhdJxelSLdkeMQkfc6jHVaRBJCl5IA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFBe/87eA9Gbq5pHBRl/iF1TLhC410oNf6s5MJ6nO4HwDWGoQ/p
	GPFIKsmegZWQ0Z3zjNCCoxLBxk1mcl1DKYpPf/wcfuAer/n8BHlj7Ceb
X-Gm-Gg: AZFdTZdJt9QXQPDdimjHldHfKduaQnl4RpBvH8Eh/tKroY0+PN/zQ8dUvKJXEVf0bUk
	2t8zXKUIiGwUQkOEhLfScecFAvcbkdJkOb1jSV8OH4LlfJgJf6we3MixJa6Jm5Zax6gtYpqcCZR
	tiBNiFDQU/HnnC7aawMn+yquCHJxqfUOeaC4jl3qzeeECXRSfox3JgsFzZzX+y+aJVFTJoUlzCG
	n+6iNISBqaJYBW0Ve0tK1XiW2RjcqqUg+4T3/rS3k2LsUtgQ4qLfCN+H/6lbTGedwhQKgy8oZb0
	HnW/kagKZ8aEU4pKa+jsdi1K95yhNKtKjkDw8aHDEqVomGZw9Q1Hb3t+DgGAVlYe+3gEeyJ1upx
	pNUT7J74c6zIDnqZv9miWBSr931yOtzoAaiOFT/iING9eRjKfIZNBpaNVi9RXe+E+PyaYGrmqVD
	kikzTHnSwJVS89KNh5wig2WmpQJWm8eY1fK73BvjrWhmlMNCdkoXavnX8Apv5GBcxbpAkK/RTv+
	ADwr+J58a1ROXWq8OO7RQzjk1JWM30wUP69wHF+wDhkZ5gXQXWybvefNnFaTvJ8ot+tLCMAx38L
	MlQTD8x8T1f9IXaDdnpMkAs7MA+0Lw+PAchZxJashNG1VkjMM1CYqRMepy2Z1w5x++4av6X6BBY
	rXsKNMGhT8Gtq2aip0qjNhTdEI0mltMk1h9WJPp/A
X-Received: by 2002:a5d:64c7:0:b0:4f1:625a:b64b with SMTP id ffacd0b85a97d-4f1625aba72mr25502480f8f.33.1798635008238;
        Wed, 30 Dec 2026 04:50:08 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm46290061f8f.39.2026.12.30.04.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:07 -0800 (PST)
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
Date: Wed, 30 Dec 2026 14:49:58 +0200
Message-ID: <20261230124958.676-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
References: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com> <20261229212501.383-1-tvlad744@gmail.com> <CANcvtg2jrFnQBCGcOohTH6XqowHmnjHwSy==qfLL=rriiDGt8A@mail.gmail.com>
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

Thanks for the logs and for publishing the tree.

I think the silence comes from the wcd9320 driver in your tree, which
does not recover from an underrun. My commit makes that visible, because
the underrun is now detected. I have only read the code and the logs, so
this needs a test on your side.

xrun_counter is 1 and trigger_time is 63.70s, while the last playback
hw_params in dmesg is at 62.8s. So there was one xrun shortly after the
start, and the stream was restarted with prepare and start only. After
that Q6ASM looks fine: the trace has a period interrupt every 10 ms and
no further xrun.

On that path I see two problems in wcd9320.c:

1. wcd9320_prepare() writes 0x03 to WCD9320_CDC_CLK_RX_B1_CTL. This
   clears bit 6, the clock of "RX7 MIX2" used by the speaker. DAPM still
   has that widget powered up, so it does not set the bit again. The
   earpiece uses RX1, which is bit 0 and stays set.

2. wcd9320_trigger() disables the SLIMbus ports on STOP
   (disable_ports_on_stop), but only hw_params enables them again.
   Mainline's wcd9335 leaves them enabled.

With the old pointer calculation the underrun was probably missed, so
the stream was never stopped. aplay probably did not have an underrun.

Could you test this on the same 7.3.11 tree, with q6asm unmodified?

- Remove the WCD9320_CDC_CLK_RX_B1_CTL write from wcd9320_prepare().
  DAPM already controls these bits.
- Before starting playback, run:

  echo 0 > /sys/module/snd_soc_wcd9320/parameters/disable_ports_on_stop

If the speaker then keeps playing through PipeWire with xrun_counter
at 1 or more, please repeat it with disable_ports_on_stop back at 1, to
see if the second problem matters too. If it does, the ports could be
disabled in hw_free instead of on STOP.

If it still goes silent, please send a snd_pcm trace and dmesg that
cover the start of playback until the sound stops. The attached trace
starts at 108s, after the xrun.

xrun_counter while the earpiece plays would be useful too.

Thanks,
Vladyslav
