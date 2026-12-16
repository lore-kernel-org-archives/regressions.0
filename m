Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382665;
	b=pAgWKSpv2lJTjRjJ/QesseNQQmSdYngcKQWvReyCGyLG+T3Ursno2ciPhwXlOqrvLRH+
	 uQarKdDeooKnOd1aAJ7lJO5Ha9KGL/SVJoQftBC9EkNVAJXj+M0qb75lPZS5ROA1KCjJE
	 sjDQ+5PhxD66eTKSC0dgcI0UBQ2FSqBuR4pEXk0Eqa5a1zK4HPJxjegma5Abrv0OEt1aF
	 dFm5uFurOhHctVKnnPIANVgKPUw9lo6MS8TbSgZlNEIgxZNDc9PGIsEvSQf0XLvewpWW6
	 bNiGlHGEIiCnS7ITC7HSYeS6qUdWkkuPMz8Nh9pNWylQKHMKR+SUMBLNUxHwZQcKQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
	b=IFnIPpUdZjMZnpBm2OHw+GKJBPus5dROyCrQ+yLHpy61MJ3ufGQvfyqxD0vg+MYK4FKN
	 8+IT7sZm3D0fuUcBcjXhI6PLEu0+hu0lwwcR1P0pJ/dm1WdEX0im45r1BuHLcfUp/J+lg
	 lOp2bkRi9qV6jDKSEoflOz7caTASe1hyxJIbDO5f+LDhGAXQ18S46KOWeWVmc6Fc8Wdsy
	 d9kl8MghAonqls22+pkSM3ME8q6tLL93yuLs1UWo83VPP+OKG+i1CTMi6k7A8kLv97Vfp
	 l0nmY4nurlylyfE/LSNEJBEEx9Y+UJ5WCpvV9o+AT/F09CnsY8nwIEVqOceC9U/YzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1Tfp0d8;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE62C606A31D
	for <regressions@lists.linux.dev>; Wed, 16 Dec 2026 00:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE62C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1Tfp0d8
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4f5bf835dso10387095ad.1
        for <regressions@lists.linux.dev>; Tue, 15 Dec 2026 16:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382664; x=1797987464; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=a1Tfp0d8Yp06ZVoSCsrvFV3U2aZaeVcnSrA/x6WAAd2chfwXfOY/LNA1cOQcW4n+tA
         25GnGt1uBMfmfG0VLwJVkA6ScSPHtEs5XxslSyKOwoqNB+gRglaiKZvMDS93Q+rIAbl+
         +virMG0FAdyO6aLTnDH7bsNAeSlGNVfLjKYhnkb9s6o0dja39pkueyBo94VYuxdOKZ9D
         WFdmCfrpd5PCT5Aen3hkue3aSvmnJULQYO7QEyIMTmru06ylryRhsn1YUZ2egLDWW0qE
         +Pf0Sj0CwDCAo0yJ2eA+LlMwwFAqYaTEocvazXDVYSr2oNdlM8JkiNgkNCITbC30qRSv
         8FHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382664; x=1797987464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=L9VSBCT8ONkQqbnGP9Q0tlAvsBmOf7bIFHGsCnNNpD1Jmr6tqmxllGnHd1U/zUN2W+
         uoPANWA8lhJKpPwZdh8H+gn7YpqKWldihsyPtj1rvECbWVGSNCQMIp7mcyC5g6bYllEj
         EH4Kwc23FhdwZy3+6TLjBt/MbIiOVGZbFhnSQ/7W32cW/4z9OXWOSNBVDgHMj9IizBTM
         nqJS2ISNbfNaLANm9kjV/CAJNQICIhsJqy9vL729hy6MOSAxbwBvgO++L/MC8RWv7p+I
         yjwMb6wkyTue64o+4VaeCdeiKfasZJBkY/Tu9ouQFcyFd61qvEpD9HIHe49OLt6JO33P
         oFXw==
X-Forwarded-Encrypted: i=1; AL+hErHV+W2M8rNxRTIZtUDPiSTg2HFxPSLa8aouxpaLh5Q83Nz1E329INkVbGOOg3knnPUk0/zkfXzVc0MnIQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH4S9vHnqT/gkd6dZAFznUDe4r4XiynoyyrGnOQeoEfnzct3Ylk
	gj9Xee0SCv9Z8NxUt+URm4uPzKQSc+ntr6w+R2n1zG3NUc1LKhONr6ff
X-Gm-Gg: AZFdTZdBcJKYkhvaKttx8qUuFRYYp+Igrmf3D+Pb4FPVE0n1H76IT7cM0DoSqIE+e1A
	h7KOneXQ75PeTnRjjgrQ27tEA4eclL/FeGcY8VkpgVBhbG9/4APGHuRQatCxXq6jVH9riM5rc6E
	QKwk1j3lMQwGFvi1p7Hjs/s6aEkShsybfkI5Qwe/hD0G9QO0PK9Um9n1hnhIio/On0G0CatMprM
	ZNcHpKBbfXDRXrJ4rxOtvzfiZRhjxYC37AmnFdjrlfD+fsfYpKjKTlqUkcrlflDGloEZqYcDzNZ
	XLGOWYFwB0u8xwDbphMyohJNRErsYwBK+V/sRjN2LnLlzLdnAWvnfKAsiIJJuQf7WKiuNv2MaS/
	I6Md7UDZAQjky0UUdib45Yn9HQ/lFU8lSBjN4WMBZy9DafcwwJtWv/n43BxyoTO0AAzO9NsPNzp
	xrZsG0IuzST8RoRZGp6taVSa6/XQ8kpnfMm9Kunn/bEHF6KLWpQuofWjNQw8rlRJLdICcKQNcvd
	3HYT94+YFegpfnK9sB4duXOea/y4bTtGTWTuoObzM3/rgaFGXIAo9wc6yynlbQCGqz49wVAShcM
	w9g6/+9B7mZ2/JpTOo0Xj4MQuPQhNRpIr7QzmMVc
X-Received: by 2002:a17:902:d490:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f51f2d2961mr8084355ad.54.1797382663935;
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
Received: from fedora ([203.211.104.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm26673365ad.45.2026.12.15.16.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
From: Adam Reeve <adreeve@gmail.com>
To: zijun.hu@oss.qualcomm.com
Cc: kessmeier@t-online.de,
	kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com,
	luiz.von.dentz@intel.com,
	marcel@holtmann.org,
	marton@martontoth.dev,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	thomas.zeitlhofer+lkml@ze-it.at,
	zijun_hu@icloud.com
Subject: Re: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
Date: Wed, 16 Dec 2026 13:57:17 +1300
Message-ID: <20261216005717.114512-1-adreeve@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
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

Hi Zijun,

On Sun, 13 Dec 2026, Zijun Hu wrote:
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b

Could you please also set BTUSB_BROKEN_HCI_TU_SIZE for 8087:0a2a
(Intel Wireless 7265)? I see the same regression with this controller.

My headphones are Sony WH-1000XM5, and I have the same firmware as
Marton's 8087:0aa7:

  hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-22.50.19.14.f.bseq

With kernel 7.3.6 the controller accepts the Enhanced Setup Synchronous
Connection request with Input and Output Transport Unit Size set to 1.
With kernels 7.3.7 and 7.3.8 I see an "Invalid HCI Command Parameters"
error.

There are more details, including btmon traces, in this bug report:
https://bugzilla.redhat.com/show_bug.cgi?id=2596766

Thanks,
Adam Reeve
