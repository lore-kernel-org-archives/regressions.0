Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796703154;
	b=iqndZo99WXYF6zPE+xtGP/+x8VCtNTWuDBmYhst+66QQse+kCa4TXqEvxhNfPkobKCdq
	 H3+b3x2rtu98bk6m3PaV5hFIGGFV5QiYkB3IPqo+ZpFs1cwPYfJRubE1/RLf9LE4t6iXe
	 nWqHvVYiJhVfrdOf/woxq7SaFlIokjZ2F3KKDHWPo3ZNT/bNpQqq2KocFxEbkmyNcmI4g
	 JhiEByX2a363+chvbPFtJQ5T2wC3GZvlC8u8v7YJzTUTZW3sa7+EzrLD6p+kj9805F9wW
	 i6v80/wksaGuU4U0P3n4pHkbhFU3Mc6fiT6T3SEpqKbWswzme+jVqTUFd9yk38+bvow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
	b=E1eiCmndqkxs+BLv5nUDU9nRhsZGV/CwIZMLmxpXcdlklPQtB90M9bwyTVZBtk130q5i
	 mibxNk/sbYsdnUfAWfnIPzZSliVT/oPyqKCc5uikx43XoD6TQsyqA11NoRfrJBeeYrf6L
	 Iky4YeUikHf04lTqpr0p5vcEN9WwMfsbcMr8HDV4U4dMSNnRqA5QQoGFOjmB9mKgonUto
	 lmr8bVpMwE2pxaoMo9H+yc6O6KUBr4IlsTr5DZ5BOB6mcXg4kOcxsKqrkDtEZDul20wJS
	 e5la72whmNO9dEDKczHB2SrMLBzRlIb/3+iDKqvs91aBtn4WQyVRCQJk9zYJTQuoh6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv53aOZq;
	arc=fail smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA9606A32F
	for <regressions@lists.linux.dev>; Tue,  8 Dec 2026 04:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jv53aOZq
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38747f42472so6514508eec.0
        for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 20:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703153; cv=none;
        d=google.com; s=arc-20260327;
        b=aoXpl58uVzkB4CBHNVPe6kvBBU5gBbNulPdLBTiTjPpjDv8i7qigLJkwgwDh+jfvQ9
         XWqrrtmhxey+O5GDL0kKRst4q1FUZVdQ5ATleRwqJPElvV2yHKq0fp0wxS+Yvi6WcUE6
         JkwWh290G1sPBJuMzF2Beg+Oct2zxT7/BA0uXNN9dA+ntG2llsIZdKfLffrChygec5EJ
         618YytpnWdc7ki4gzZD8393n0Gcvg2nltl2CH8m5u0yANRoEsJwZGEG7MrXLCBkasgb/
         TnB44GtqXG88xFuWBWqcyxK9eYpQK4K99U1+uuHcqy5E6nzzgRVkAdmRgaBAojrciVZY
         0Aaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        fh=i+T8a67XfGRj4DbNRNqn0X+DO0F1UgI5uyoi+Lx2ZI8=;
        b=jmWwHJsU+2Tv868KXudc5dSr4IebRZJ+segMOCnuHRLfBwkYP/1C9HmKUxHexvO5K+
         dLspdBuNBqGXQjTCuEtsRQ+kdqsW/U/dzwdN2xkd0zbV4hHRTpYdJ00jZdwfcd+VWk06
         uFc/VssPyvOgiIkMczIEQi/CBNEXMD3ChlDshLN3JWlU9L+b2qRaaoLqoyoEdxqb3da5
         wZAzw51T75D3tYiPdAGpAubFxFRHjg/Xkrdc6mbIWKmJXfRiVCjkLIS8AtVAWENwUsAd
         tRsukb0crd/imiEY0tbLOMMauj71l6IrBwVHjSU8ra6MjCHDPP2ABYW4D28179LHlOrq
         QA9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703153; x=1797307953; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=jv53aOZqch3I2gsP2wBklWw43BI0+KTGtjDzvXIuGs0fejb3osGQxVGPGOH/ZKYMjr
         m3qzJEMbsKrEop2ImDtp98es8J7m8CPwFA0AzSOPvW2aKyv7EMJrUCuq1zQQeqDnVD6I
         5ecLDvOXJ37cJ1QYCyaDzl7qDGV5Jqa+KWQZ1+9eaLDc69SkAz/1BBdQdRDR7KswwSoq
         fwIRGjBbmwTrzlNtLZBIAUtEZikVyGjCIbIVJiNF3itHbJUEH0zAZjvpTDy0K/Pc7DFv
         YQPAo8bFu57udJEQY7Fh7nFqD7lISvuA8jT8DL27RpkJ4Nf4dsbrD0agaFRNemORI27f
         z+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703153; x=1797307953;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=gHr4TftdUyQj6Q6kOOexSX6u/GBUYsuZkDPlzJH6/GOkUf0Noo4nilWFUXayVAzUkX
         sHtJ8NTYGQgcc0pPCnqGIEw6h53AidSxvmZmcyAPzwXdNyXZ0TwmVl3u5m9n24xBzUuP
         8pgoKf3aYK3iEdkyCyP8Nh03jxxZvYbkmpCST1F+L7GwBu+hD8TXkNI2bZV2exwwc2Yf
         y2qjwuFWGbrB8B5wOPqSeyMi0NyggZZRX4IfJ88LgMwwJRMTnscTeyK217R0f/oo12qb
         ZuEhzMOEpcfn0aJpPtQ8bZvaCfzNptbhzTT3SoNSciSzFauU0T5UUQsk6bhDREiYaB+j
         G7BA==
X-Forwarded-Encrypted: i=1; AL+hErFx6C3CT75tLzk5hAGHSHLfVujbQ9R09PMTi64uS8QvHDyqmegqaBKIXKhUY7nubM0D5jTzr1tTqels8w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEsFZEcubkMWDy/7X59CrVITezGj+iHzo3cSRFacqg/SK4FhsAa
	bLfyq+LXDYrSe9zlPtaPLb+IFnKAcLWmhf/fWKRSpzK44y0KSoIms2whJUWO7qJNIgqI/DIEWJL
	eKpC8QNKDNUn8BpeaBnvAZpLIcc+vbL8=
X-Gm-Gg: AZFdTZdMEzeOA4/KaHdsJlVvTd7hzHncfclao31Q5l2tywlPh96l1bnop4qW+bUmEh+
	oq/zm7VHcFQPmUyq/Sva8Y+1nQQlKxnHNLxDU+W+N9YTGXmo57Gm/MPNsTeUGLtCSL9jgN1IU88
	ghtEqoDfwP3CCHqWbgTxNV5/1AYl4uRulv1gzI0Ibo7jZDNY7x9qvY//lSbJhQmanlJaAUNtBcZ
	4Z3PwCh0LzMS3BUSvvALhEt5XbVK0vxvM+TZZmaq85Xxoaa0hq/kHUP46732lIJufcyx5gtOvmu
	zDLzz7nvnbIxRAARYsfuWNaholGGtBEhwfSfQmZwB8fXMyfrD82oAeJfGmG/oaviVO/z86xFxWo
	j1ga1gkAYIr+RW65ucL+50QehYRSXvXph6H2q7ynWOnLDxd3Nt+iXTdrKdV2orrAYnMS9RA==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38752139e71mr10865524eec.6.1796703153308; Mon, 07 Dec 2026
 20:12:33 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: R H <rhaag71@gmail.com>
Date: Mon, 7 Dec 2026 23:12:21 -0500
X-Gm-Features: Aa3M54o80eAOwf3QDzi2wGTnRcH6UPCuhnmzb_deh_Qcf8TE51yIZoj8FOu-VXY
Message-ID: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: christian.poetzsch@kernkonzept.com
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I can confirm similar symptoms on a Lenovo ThinkPad T470p running LMDE
(Debian 13 base).

Hardware:

Model: ThinkPad T470p (20J7S0LY00)
BIOS: R0FET61W (1.41)
BIOS date: 2023-10-10
USB controller: Intel 100 Series/C230 Series USB 3.0 xHCI
PCI address: 00:14.0
PCI ID: 8086:a12f (rev 31)
Subsystem: 17aa:505d
Driver: xhci_hcd
Kernel module: xhci_pci

Kernel versions:

Working: 6.12.118+deb13-amd64 (6.12.118-1)
Affected: 6.12.121+deb13-amd64 (6.12.121-1)

Observed behavior on 6.12.121:

External USB devices fail to enumerate.
Connected USB drives show no indication of receiving power.
No kernel messages are generated when inserting USB devices, as
observed with dmesg -w.
Both USB 2.0 and USB 3.0 root hubs remain visible in lsusb.
Internal USB devices remain visible:

Validity fingerprint reader (138a:0097)
Intel Bluetooth interface (8087:0a2b)
Integrated camera (04f2:b5c0)

Rebooting into 6.12.118 restores normal external USB functionality.

Both kernels are distribution-provided Debian builds.

I have not independently bisected the regression, examined the ACPI
power resource state, or established whether connecting external power
triggers the failure on this model. However, the symptoms appear
consistent with the reported regression.

I am available to collect additional diagnostics and test proposed
fixes on the T470p if that would be helpful.

Thank you for your work.

Rob
DIM8 Labs
