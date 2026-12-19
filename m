Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717794;
	b=F+9qfO3n+FzssY9S4D16RolPHqNVJgl6gYV+lpuC1P8thNqv7+sBJu2vwje2v3Q+rqDB
	 85En712SLW/gT5AyH707Z1RGpdWkxT9i2DZRCUyYdqXpcNxzHPgtnglLHdX2AquqOeCSZ
	 cFKQ5usAu344YgE4dGSeJcAhe3vpgJpRp/KDgxwoima0n3oAPt57q8CntONvvxrfkBl1r
	 YF1I/yeDza3wpI7ejJV3iragQYLIMjUfgG2eyh/ycwUlvqh0XNN0diBvlDhkeLt+TP13F
	 /CulwjUgyi1fO0D8mHNsT67gsRoJw6rDw44LqexP00gEGhnQqvL/Qyu2Em+0x+Moy8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
	b=r9luAhkMuvnX953e3QMyf4J2la0kd7RQU1qPx/qAnNzbzc4pYb5ta9r0UYSglAxJ7PMR
	 NEeFsLd99zOUwziVcMJCYS2f87tjt13+67uNe5/OOgSvQm1cGbj+sTKQicVhYYDde2yjo
	 ZHjkE8QOFo2XFdU8Nlnu7Q4ACexiwCo1beeFeai8ni9/ho6VhaPQ1/Kc6FlBc5mNCBb8U
	 Oq99y601ieJ04QXx1BmvuIuqlp7FPswS7DvHa9k/oDQXQT92Ud4v3rRsFlAE5EDyo3eF7
	 8esV6snsn1yc+ApW0fD+Gs76XdM93rv/AJUQKE37J/49AeIYUis8WelcVrFa5XF+NIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uv7EIuhs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E784A606A334
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 22:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E784A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uv7EIuhs
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso17409465ad.2
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 14:03:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717793; cv=none;
        d=google.com; s=arc-20260327;
        b=T9FIRwKOwttEysAJ5UpSdOMa5aHzrwr7BH7+aP7g273VeldGHuPRisa8E/OLXEyH5P
         Xlh32w34GibubO+YR76SuB+LNiDaVhsfPBUCUZG4JM+YoQXomYFNjNMh2MlSjl0QOXN8
         n4pSSO6Fb8liO6nkJNXqH+x27LWnLXMaEzbV5oA4HkMw6Kk3V3mOSr5tbaCi+OMAE9Y1
         peb8sG/IWxec7ivC1/yWxIHNdJZbAnNcQ/4KIqCONLKP7Y/ITNxe1iil5WwGlonRrfNt
         SPBQGkunci5Kryz2XlT6vnDZ+9wZpxN5BP4T7RHWKskIfrDreUwbO2J1Zx/R5ztOm6uy
         ZNAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        fh=ox3IkzC3YpgeTLxFl6dC+V4J5Z+KMgiOchWUY/8ex3U=;
        b=eZqdAC5+by3HXp5HAbxq0cJn/KVUyVoNgOEkaCVJwfCGTs2o9Wm0YqoJo1rc6ve63o
         IiDBxdqtAYPKiko13OH1yYNe1vnZWRUhzXgoUSm2D8KLmFrf0KrCr+ZuQHEWaU9sEJbR
         O/J5yEJk29BC4wy5eicBqdccCoFa4jCHdUbQ/fXmfvR24P1nIZvqxhZ419NYJiWZJnNS
         3OIzujEuLNns7oHUUGfV/VSVXNXiUYeREZ6cvcbXdOkD4ziYCAjENXwBPjjaOFiC5GSz
         k79VrTvWeoS19lMLNrr70xe2dZgF88m5McrlyVj4hPFCRlctIlykwr/tQXlW37sVIUNO
         Pc1w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717793; x=1798322593; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        b=uv7EIuhs78q9AYtIlsjOLO/mZigbJLmrhSOFx5sYdeKxn0GyMaYdF7Q+kng89q80r9
         KBo1IjKI8DgLdqyEVxdmIRj+e0xM7/GJ4AiwFyX1ueGkHyfVuiu8s+WsjQMTexchSr2J
         F9I/h+whxJ/j+/LImZLYfEwU3glPii6inLmbrQfNOD5WvvW2kTFBHcWovFiwxNUSgBbj
         s60ZT01GgdVKq3nyPOA3dIm51MIBfKF0id24uHcJD3BcPxJzgTOCIoNDUycLft7Apj6y
         9mjstztiCObr3hVTOXeW/R/eNOtit5sGcsp24zRHXFUEsLGvQqPaS3UvoiE3T4p4phk9
         Awsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717793; x=1798322593;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I75yMuTBRqZBHGTHPKNHnMCloDQF6BUceYH+rHb3HHM=;
        b=MAV8kfyHQCLMIHj1dX8QFmBThWXhoR14P44JgTxjyc0xMyzy3cqoX77lKtFdog/j2h
         6xl86M5npJnNJFXhVkepPgSZoBDohQVcTNQtCvPO1y5gs9WYO7Hpz6jckr0aYFfH2uJr
         /mkxiZShhlrJkUteNGLZKU4tT2NEI6hT/C1LEolIADyDEbZdjveAyfHEpcga1BP/1FfY
         lECz6VmAdymALUEQYdj6wGreTytf281BhZJniFZcdpHAd+FzIBBY1Ov5W0oNn3D/ZoMh
         0Y+68AYwrtZOgqAxW6Xj8ed9vEGcZdmZpR3Vln1zGQrRNznVcc6fyXz2AIKFW/Kf1bzg
         j0Wg==
X-Forwarded-Encrypted: i=1; AL+hErGa3gHAxrVmqJXobLKdKfxXsm6A9TYyVYg7BN4IRSJhxQLsFuxrT09o401GRrOzDbp/rTHaplSIrV+aiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEC7jWczOu59spyUg5Jqo/EcFEbJkRPGb3Rp5dvFo5ISINOgK3U
	DXG3lTh6TSyOa+8DlJSYHSBqfCIGDFDjXassgCHsmo64oDye5HwDfbmIrcG4vKak3R+MP6F4bdo
	bkc9fDMyDiIoxg1keL/kYm40UBacEJh8=
X-Gm-Gg: AZFdTZf8rxV0l1YEqRJ8Ad6iuL56s2NTL84UWvoPu0TAarbSo3faXmN7pZRIK4Lm6qf
	R1eOqa1PdZ0A7+glhOzLc6j9/91xCA1QF64g4e/AlFThXUiAoE+4Yx9IAxN1nDAKF6rZn/9jfV8
	gKF8RvHtpxEH/032CgDCtAsUxbY8w+aKylu2UzRiI74xQ3KEwH0ErXWCbOBOFIPbuEaO/Kf5Wxj
	TxLeiVrKkqTAKKYMJwRgJ5uHkmHCxr0+mJh5TDJhcWYrywEKtxBccnWM9wAQcwhOat6hqX0VRo9
	ZrQwN7esKozeHxdGbncqSSdOo2K7rkhUyJsp+Nq2pPMMfbsvXo6Xrkt4Mbrmc25rZ3vK3Mrb0q8
	WHy5bSxsL07OrAtsjSpnLGYkpwGiIC0drx259qeONvIZPrVP1AEqHjlQTHEq5uyVIDfx2g+aOtV
	PqBBs8wfzZVKnSzB4gzmKEZWJpokPzrRwjyk5jAKQooqFXX/tnMnUTk+sIvbJi7u8uNpZ+qXtnh
	tHCQfvlgjSz5oY+p9lYOw==
X-Received: by 2002:a17:902:e5c5:b0:2f1:ac49:7e28 with SMTP id
 d9443c01a7336-2f590da9fe8mr22126395ad.43.1797717793229; Sat, 19 Dec 2026
 14:03:13 -0800 (PST)
Received: from 472345462502 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 14:03:12 -0800
From: weibeu <deepakrajko14@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:03:12 -0800
X-Gm-Features: Aa3M54rKyFD5svgswUweFpOcu4f17zEJ7btMO2RfOUXSU9xXaLzCevUViaCmNvE
Message-ID: <CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com>
Subject: [REGRESSION] KVM: VMX: EPT misconfig during vectoring loops
To: kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Ivan Orlov <iorlov@amazon.com>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

A guest can make one vCPU's `KVM_RUN` spin without returning to userspace.

At mainline a7074f67f842, `handle_ept_misconfig()` is at
arch/x86/kvm/vmx/vmx.c:6009-6027; its check is at vmx.c:1784-1805.

Map the guest IDT page to a GPA without a KVM memslot. Read it once and
complete the MMIO exit, so KVM installs an MMIO SPTE. Load IDTR from
that page and execute UD2. For nested VMX, map the L2 IDT through EPT12
to an L1 GPA without a memslot and clear the VMCS12 exception bitmap.

On v6.18.54, a signal ended both tests after two seconds. A nested
trace counted 43,795,744 `handle_ept_misconfig()` calls in 600 seconds
(about 73,000/s), with no progress or kernel diagnostic.

The IDT gate read leaves valid IDT-vectoring information on the exit.
`vmx_check_emulate_instruction()` returns `X86EMUL_UNHANDLEABLE_VECTORING`.
`handle_ept_misconfig()` treats that nonzero result as handled and
returns 1. KVM re-enters with the event pending and takes the same exit.
The EPT violation path instead reports `KVM_INTERNAL_ERROR_DELIVERY_EV`
through `x86_emulate_instruction()` (x86.c:6394-6396).

Commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), first released in v6.14, moved the
vectoring check and exempted EPT misconfig from the dispatcher exit.

Reproduced on a7074f67f842e58e67310f62c9c6cf7f575798ec (x86_64
 defconfig, KVM and kvm-intel built in, in a KVM guest on an Intel Xeon
 Gold 5222): two selftests, one nested and one not nested, each with the
 IDT in an MMIO page that was read once, stop on a 2 s watchdog because
 KVM_RUN does not return; no kernel log line. With
 `handle_ept_misconfig()` changed to report KVM_INTERNAL_ERROR_DELIVERY_EV
 when `vmx_check_emulate_instruction()` returns
 X86EMUL_UNHANDLEABLE_VECTORING, both pass (exit reason, suberror,
 ndata 5, data[3] equal to the IDT gate GPA). Same result on v6.18.54.

`handle_ept_misconfig()` could report `KVM_INTERNAL_ERROR_DELIVERY_EV`
for the vectoring rejection, as the EPT violation path does. Nested
and non-nested selftests are available on request.

Please carry this credit into the fix:
Reported-by: weibeu <deepakrajko14@gmail.com>
https://github.com/weibeu

weibeu
https://github.com/weibeu
