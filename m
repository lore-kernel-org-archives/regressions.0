Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798726626;
	b=U3+8qLF8RPWnFPhSRLz4PcFN584ixBai7rGcP+oX5lvsEcx1Yhlq3qmYtpp226jhnKUT
	 KJUp+y9SqVn4IYluzsPuBbctK3l1yu2W7+fMQgNoRlFBGEEbj/4iE9xJlSTRIf6JdCeBQ
	 w4fUvHLonPr8pi5GfKCE11b9SJuP6NOzVW8lQQh79SFkTj3nB3QwWBzX6T7IQIoN4OBDs
	 k62RmBceFd/4JpWFllAnFwNu9oUMYiW6jnscXUOlJQeiL7x1ce+opMfMgJQUDaTb2uU47
	 d+NYYsRGp6PLGCt3XFgLD8Cjc2ELIoc90CzBEhJ2+kSaZTPww8JXEL+NrJ5siLIHEBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
	b=fDNi8Ij38KlQOCI25odXUgBqD3YpE4FsOcX+kEnyxLnND1oBRRvfBivjSYtqOwjsTOUa
	 j8624nKgN8Ny2mo9k8pBpJCCHEJgVlllHA/XB+tbzFbaooLsENIh6S6BgicF944UB4sza
	 mY0PfVoOK7ndBvOTqblO8Azy9zzkrUdbVuu/YXX13ePzSm+HduXJdrm+XK08p9wT6EW1W
	 yKx42HwhP0ctvKHpTj/epdAa0VZKlaSwMusRkpE51UiXfYESiTGjQ4692VbgRxEJ5CtZb
	 /C0apDaZTj3ve+m7MMWyIYkfMmOBGnNC655+gJ7Ou3fYhyz2GgTzzezIxPHdItRvTzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSflgvmN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A26606A31F
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 14:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSflgvmN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f596345d15so41041735ad.1
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 06:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798726626; cv=none;
        d=google.com; s=arc-20260327;
        b=bZgovGoeag7TtF85TzknuW6dG/mECIOXhPFlCMwTMKSj0RnH96e9lrqvKo7Kn3jKBN
         dTZNULYk8j0gIQ/xy+8ZJLR5gbqOnV75i8N1XbWsxR398+eRitYvjb+a/cvjmyTcMYaW
         mViRgbbyQcEcqUnt7fcneuCvXGPgBzm7sPm6eYhVXg06iQMgAt/4EIotS6pip8q3nVcS
         b2HRCKO5eXX0x6lxLepq1e9DeEPoF153pQzJt9s/FL9rv/QlvPCsk2bE+8q8McYxnAqr
         PB88QQlLE9pz9XqcD5BMj+qVCIHN5uYPcnlhkiejKJgOQNG2SrevdJd8j7bv2+Bmh7Hm
         aSYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        fh=R5lBqgYxQMxBM6aut4I/RMnSlnPlsepcZXgoTLPdPlg=;
        b=eFQyJtkf3dPNHATwNKnrjVaAHu/BTS+eLlfueXAz7t1/3S+JHdo2Ca+Otx8FNxMRA9
         VsySfxzdxtW3EjHln75adFwk1DU4qBFjkxV5rkyYy4CGUbiykD1eKYhSgjYqmS69bzQ6
         H7oZgpSfRf0BWNIKbGatLdAD72Eitr2/YqBiXCwfgyedMsnAlob2zMOgult9K7g+39kS
         syeY2sUbcT4bnuIM5LP5sZRHV6wZdElg5bd67oBDFjQEdpUQdTd5FaN4UA3Vty2w5TW/
         JkXufgG30ni96KAJ+PKXxoELPqwoUrVgJJ74GwFYiZKmpam6aaGqkWpBemIujnqbXuEX
         lRcA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726626; x=1799331426; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=aSflgvmNzSQsYivIkAASYqYlcG8f4Or8YVTeB1hs2VJDuCFZSxI5PIwHpBOD39V91j
         vatEGXf3dB7KH8GL7jaadGSDDTSgL2ugi9RxJbc6MJNL9qFjvlNdV0E03jSCR+LLgtTF
         +PfE9oseOFnqom7EsV9OGTd3C/MCj5JJzP/6VxbQgbCw2dgyeyd4MrDrCl1cghRNilPc
         0Wo2LxXYnKzScbTH2HZ5N2YQU1/6lm8rX3tnuOdN3bvyjQUzuL9+ejbNxMTlZWt4VRFq
         m3IpGGk6N1vIWExxTBmR75hdstVh6joBMAEdtD1+87UAV8lCkbkyDpzUV0QugSSfAnHS
         pyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726626; x=1799331426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZpeX3pjc2Del6NkFFnccGCaDR8I2YyFMD1N2As3dbu0=;
        b=yGkqb5XI3UFjxc5gBVpU+wLRwleePyyCVxZL9dKv/02h4ZAWBPQAD5Bf45NbBOvblj
         5f4551Rh3bMfsXDbKBrGoI6Iba6CzCHjgrfTJcVpqZxR1S9lLZUoZaxwrywmAraUKt/g
         UDtvqIU5qOuNBxAh42MKJbnSVdUseNHFqySnMDbU3tWnHrQ11dGmep3LWCke3O5bEClA
         srMyTN9CrBaApi71HWnt7hhOPfqzUeNcN8s2Og8SK8l80k+X8UVHm4bI2TGZgGZDYsqP
         YNMGbviDEg6dvTxemIhBuXNgeOr76nGXusVP/oOxqRpl09m1NJ2QYF/cgEm1fI0jHvVi
         wNLg==
X-Forwarded-Encrypted: i=1; AL+hErGuLSD5lQidiP/ohKDe7AVwYiHmzmYq5Rw5q6eXwjnBinDzBsqiJLpYnURNXl8FqWTr0djYjmuoqwgPhw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHeC1cf4aj/Gzj4JUmS7Fybb1R/WKYbsmxKxnS8LJS/aqCIj3aK
	kN0vXi535yrHfNBvVwVZB0QCJWtMOGaW4APhfu6XM35WaXERfOKMLMdlx6CsI850uF8LQJxKGuU
	6C7hBK4P4fx/51am1tDQvBeH97VqJ5hI=
X-Gm-Gg: AZFdTZeG57gJ7z68obDqf/pOhf9bjpQQAEmkbjSgh3QaQ9a+Yg3+1zjYH+OWYvyRVAD
	iZaj1KoVIkZ7FPRFz158cTUHQ+Z3nSGW8suebhX+Xi9GdSrLKcMUT7LfjnDzgL4l8t7CI8FK/8M
	oLMgcaqJeCoKKR8KMmUjHO1u8gJ18HmhxuWQ4Xse/Kvt6VyD7Azb90a4B+KtfDlZkV0Zd/PSBNw
	0f890l6hfQk2FxZSYz0j0F8o14VS8Iph6sq2D4ldVCWxc1/QQA+LtsYdnLS2S+1U77nBckAm6/i
	bvXIDEW2IH/UXg53GPv5MTlOk7s6a5zsLmTqEu1YkDJNkKLtcj8vLUt6lBmW5nXrFKNUo2A6gMn
	FWGusXr9ZOTMpe8o8/BQW4CI4X0hYmM21RpkVq5hlzHU+1aCYWCg3RucQNM9X/2CUW28I2HJQ4p
	28gZcZC4gJHw2Av1AKvzkLEfRnERJ9yWUGi4sl1ZpcSv1sMxlxDjxvKaNOAQY3aPFU0QyTrNIEy
	nxw
X-Received: by 2002:a17:903:2306:b0:2f4:9a77:25ca with SMTP id
 d9443c01a7336-2f772372be4mr254961805ad.56.1798726625538; Thu, 31 Dec 2026
 06:17:05 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Date: Thu, 31 Dec 2026 14:16:29 +0000
X-Gm-Features: Aa3M54o_ho7j80EewswsVSleqtXB6Zpbc9zMSsPjyvJfmYItLcjvS8v5ssQvQCI
Message-ID: <CAHuv4WST5ydoC3HGjjxZi5fsmeA58r=M_Oxq7pujygDJ_0V4QA@mail.gmail.com>
Subject: [REGRESSION] firmware: arm_ffa: Tear down driver during shutdown: hang
To: sudeep.holla@kernel.org
Cc: jenswi@kernel.org, sumit.garg@kernel.org, 
	linux-arm-kernel@lists.infradead.org, op-tee@lists.trustedfirmware.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

Resending in plain text, the lists rejected the first one as HTML.

On arm64 with OP-TEE over FF-A, "reboot -f" hangs while tee-supplicant is
running. It started with commit 3bb3e80faf21 ("firmware: arm_ffa: Tear down
driver during shutdown"), first released in v7.3.

The shutdown callback now runs ffa_remove(), which unregisters the OP-TEE
devices. tee_device_unregister() waits, without a timeout, until every open
file of the device is closed. "reboot -f" doesn't stop processes first, so
tee-supplicant still has /dev/teepriv0 open. Trimmed trace:

  INFO: task reboot:155 blocked for more than 102 seconds.
   tee_device_unregister+0x4c/0x90
   optee_remove_common+0x78/0xf8
   optee_ffa_remove+0x8c/0xd0
   [...]
   ffa_remove+0x40/0xc8
   platform_shutdown+0x4c/0x68
   device_shutdown+0x210/0x388

Results with "reboot -f" (f69035c81d74 is mainline in the 7.5 merge
window):

  v7.2, tee-supplicant running:                       reboots
  v7.3, tee-supplicant running:                       hangs
  f69035c81d74, tee-supplicant running:               hangs
  f69035c81d74, tee-supplicant stopped first:         reboots
  with 3bb3e80faf21 reverted, tee-supplicant running: reboots

A client holding /dev/tee0 open hangs it too, and so do "poweroff -f" and a
kexec through the bare reboot syscall. A normal reboot through busybox init
works. If tee-supplicant is killed during the hang, the reboot goes on.

Do the kexec reports behind that commit need the partition devices removed,
or only the notifications and the RX/TX mapping released? If only the
latter, shutdown could leave the FF-A drivers bound and never reach the
wait. I haven't tried it. I can test a patch.

Setup: QEMU virt (TCG), arm64 defconfig trimmed to QEMU virt plus FF-A,
KASAN, lockdep and other debug options, gcc 13.3.0, OP-TEE 4.11
(b124438b5205) as S-EL1 SPMC, buildroot with busybox init. I can send the
.config and the full logs. Not tested on hardware or with systemd.

#regzbot introduced: 3bb3e80faf21

Thanks,
Jo=C3=A3o
