Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675242;
	b=KdJiu8uxZOaPp6EEicnYHUAhV0lDQrKEbaapltGBu8rQNsJitGeDspFoiv1qI4b39H8y
	 oH07UfICJjiEpCMI3984J7Pb/BDwWdFHiuM0mVedRRcUuDtoBpfZbt/XlMB/3TuHZx8Pb
	 fCvdOePKp/ucwpwT4Ee8JPsDVsM+SxduKmvWcql6GtnUKkEDG/q5eFkYArAHY/QslxAe7
	 S6sLe3q/6WZjOBiIvyMvs5MorFjBOQw/WvUi/TOsG9HLYwnSK8QYMitlYcWO0Wmwa5V3P
	 /V7cGR8PJBmAX+AXhThBjveo2zYwEd6+sAYATsdv0xkCzzNX1CQCEQXgJYJhAPcJukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
	b=Ui8bRdmN/MCT9WePiaoalXbgpYud+Fx9fTsfE8B4n5lrInLGpdGzxLKUmbPO+5yuM4aC
	 89s9lMqZBmpv4Gl/wK1V7gTBlxnatLDBeCfGz13QTM8tixzkxXtRu8Y2cRBsJMZx4eeIc
	 NkQMZNXD495Y7XyTGud3HQU6W3LVfA0dLGKZY+i+Vh6g6IVVGdWFK+5xzJsfEkmVWQF4z
	 E1sIY3HTG53xAYiuhOAxD9+VubEpnKHphWtBzbKNd03FJMTHCTOeqpMkfx/xh4gXwJK2S
	 5LZ0PAAIdNpZYetxXob3UpZxhLTyXUM9ENxgg6Ybs9ES1sYYCH0be6KmDDfDq4qYHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wed74xof;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32710606A331
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 10:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32710606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wed74xof
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1597086f8f.0
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 02:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675240; x=1798280040; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
        b=wed74xofdJ9dodKahlPE+7R3cK/zEk1WOeEoe3Vkr80vdaz+NMvDA3iyQQxwVzqfSK
         FYr1M4JGvzg8jqrETotYugPF/VYXVIUcv2kSx7QlQKmtfzX47HM200rLBH+x12BqQLMx
         29fyYy1UUEqPn2pJ9E749RVoz3HVu0Ys1B1PQ3pKf3H4SFuv0qJwQHGGiHSaO9YETM7l
         8BIPPEIdWJmoM8l2FUsVn7jwLEw5tv/G5HFyydDwemBxYlEMZXGya6oL5vIi/X+KTzb2
         69qyBvTWpu+koQUpsT8CDeSfFprXwW19ct/EsPdMeg6fNivtswZYvAt5jsF/G2/ODWrI
         ERxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675240; x=1798280040;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPYb+QnIkBtZutK6Vh109usT5iSFWcujayN9a0hy628=;
        b=wkalX/ylQPDjrmDzKg1cd9j7RcEWF4uGOBf4QJ2glWARXpIVkkRfjMWTAQHQM0UMlx
         4uIjRujAmwCjmaq3slSt2/yvMIIhFssWNf6xbxc/lHit3AJXPz/dSDpS8UcFhesPGY88
         vtJqZhO6eqC5azpfJ5CsgCwtsCZgxcQ+GePbtK3xqRCXutcYcohKfXvFYpNYupJ01lUa
         eepOynH0iOtpUdwb9LBw7h9JVt1iy8+tyYOcsbC21bENSRZHoqQZLDGqDdE+xdNM4XXl
         6fIe8tCxV3p9bVyldlgMRvQREpBFJkzfcGi9b/Mu0KT1oz1XIKoJkn9SEbqyRs6/Vb7V
         6enQ==
X-Forwarded-Encrypted: i=1; AL+hErGQcz0aJC0WgHqe9nbmogPQtq8W+h8E5oU3Wj5zV3sUwOef4E8h3o3Tl0TXJAcndAhBMLPy+m5RbyxFtg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPFlEL8OVjclWrFFYPlaOounkL+NBL/rYUHd1Rdn0BQvsBnBQs
	sfPwbRPRiPh5Mt3Z1+3KdYlswrqM5lOPp4gf5/vTV0F3A4uGM3zuWZci
X-Gm-Gg: AZFdTZchhXDwwRET+xKk6urYcAXDFQRECnckTi2Dp9epqIpDAvyWTsMRdX65sR58r+F
	GEOw6Av8svaG/4faKzbAKRCVi57A8CHs4Wh3sjCa0tsLmBvez3omkmSkMkYMTBKCd0ts6DrLWtR
	KoyeujGTRzd6tbSvnHyPyQnOMq2EdLuHn624as5wYXnp3GNFnx7hj0pRaYqJrqULgJoDU0Z75Ti
	EIHmtu4GpIL46/Wumfqk45iAKyok8X8FwOGw70KZn+XTdphf8NRcsggk6rHPAedQpcaIg/47rx1
	BHxgDaPlp4NLgieTJ1AEZ01APwUpZiBL+g+qxTxyBOLUgzsZRzzF8iQosa+J4ddapPSUKJcFSdp
	m5IRWb/ksixeOJ/DHKGm2EIkVmv4JnjOVvW8s/S/18Bkzdr8OHXW/k9yTTIEnzhMdJ25UI9WCOj
	hXAYrBtdlUaMHlB4ZXXpeDv4Tk6yV8IJNNV9QXGxvleO8pKGRIVEB9d1wUilR785bzGz9NFWGio
	ah9SWrfJqp3TRlYsY+bzMOPMHkGKwl0KWL2udfIASgEnOQIiJMPMw+WOfE3udv5tWjCnF1RJCMW
	mCymRWhoD8SsoalgNaNEELpq+gDDdCTrElH5qkptEZM+u4Hl/xRMtrZXFx/qETxoJidN3MEYRsV
	aeCp5gaGu
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr17255975e9.32.1797675240454;
        Sat, 19 Dec 2026 02:14:00 -0800 (PST)
Received: from foxbook (bfi193.neoplus.adsl.tpnet.pl. [83.28.46.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm77562565e9.2.2026.12.19.02.13.59
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 02:14:00 -0800 (PST)
Date: Sat, 19 Dec 2026 11:14:08 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219111408.44d0eeeb.michal.pecio@gmail.com>
In-Reply-To: <ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
	<20261219092256.35e07fe7.michal.pecio@gmail.com>
	<ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 10:00:15 +0100 (CET), Christoph Krc wrote:
> No debug patch was applied. The USBLEGSUP values were read from the
> standard debugfs file (reg-ext-legsup:00), the trace was taken with
> the regular xhci-hcd tracepoints.

Oh, OK, I didn't realize that debugfs shows this register.

> I have not tested a revert, I couldn't get a self-built kernel to boot
> with Secure Boot. The evidence is from Fedora kernels only: 7.3.6
> works, 7.3.7 fails, and 555040535119 is the only xHCI change between
> them that applies to this hardware.

Makes sense. And we do have a confirmation on other AMD machine, plus
many other confirmed problems. This commit will be reverted.

> I'm happy to test a Fedora scratch build with the revert if someone
> can provide one.

Fedora suggested that they may revert it without waiting for upstream,
but I don't know if it happened or will happen, and when.

> Low-bandwidth modes on the bad kernel (7.3.9, 5 Gbps link, chipset xHCI):
> - YUYV 160x120, 640x480: OK
> - YUYV 1280x720: fails
> - MJPEG 160x120, 640x480: OK
> - MJPEG 1280x720, 1920x1080: fails
> On 7.3.6 all of these work, up to MJPEG 3840x2160.

Looks similar to the known bug in old chipsets, triggered by using
multiple bursts. Can you send 'lsusb -v' of this camera?

Regards,
Michal
