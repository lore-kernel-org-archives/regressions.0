Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336906;
	b=e9ntHmCv3AzufNQtcyhSbF+eLs6YtIhHVHDSuHJnZFty6itRsYr65jHmgQN7JkEY57Tf
	 u3eRdKGPVTVgoHtipPpIxOJ/5uo/xgJOrckqggMQLmc2oYcR4Gb40FYd/HOOTUiG3+9cf
	 C6MWguH0lX/hDgjwbjmYnGow09Go6o1S1nkxxt+X61tdJpoW3+yVprzN19FmDzlZpMrmY
	 jyzxOZDM8YbKswz7gt4a1Ur6ObZ6uhYtHKQ9EGHF34otl5TbWHcr6pIgZSaQN1ESfXUDT
	 FhongVfk76/9XD92mX754n2/b0jXqioTvCYch6m5bY2c+0veiKoggng4GL8zDXErO2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
	b=kdi7OcCyW+Xa6tl3wQRigMd2hW8n34+YVqgCZaK+3iL2PziD5XS8il6Se/Sgz/SFgnBV
	 RBYdQEAoV1h7kOBQbaBCx4p+ulaukUYtRnP+3/0ZTWJhiiyKpNefILoivbVeMVK1HrwEc
	 AVGiqj7pc7Y6wPqmk2WJu1i6PDqlHH5womOQQt44GA4eIHyIzknc0U7XA4JvHP0zwipEt
	 d72mxgH4/lv87y9SM+0eUdqMhAaMved8lUwSNvji2m7g9UM5BtHEwGa83ZtvmgQ554ehs
	 7Sv2jqc+2h8aMpZYVK56rSpLYACKHlKXAxYKXPfi4OWwAynWz0joC63m7KwW/UxgRJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tq3OXY8g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9EF606A32C
	for <regressions@lists.linux.dev>; Thu,  3 Dec 2026 22:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9EF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tq3OXY8g
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67583c777abso395888d50.1
        for <regressions@lists.linux.dev>; Thu, 03 Dec 2026 14:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336905; cv=none;
        d=google.com; s=arc-20260327;
        b=BS5rtVC9a/KWgvaAz2f2vP4A5jrebbon/501XSMoiIWI+0EuXs8sxVhLk8N+xdPJHq
         Layuy5oxSxvFBsLRLFaz1Qak/wJSpXES3DawDElOmUbGxp+PhA+RJ6hLvOb+QEyUWMQ0
         EzWtBhG1QPRE7Ypmk7tYEiYCnCxziWhVx7JNXBwwK04MjhN7gSM/7yeD8SyS5RTedfe5
         WrNViAJ7bwuSi2DVwD2dJszN76Gswc/htZHIu5RQ62dplegn+2ajhhgXHXfjsVtLbiT9
         Id+mRQYt29l5H54qzkAZPSmqin/Ek7mzX4vVSvw/hoxzEumUbd8cNM/j8IMWWL23s9eC
         zWBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        fh=+0Wvot+xbAb1J5xcsjf5JFQ6XwaZVJh0h7PzL3wn7RM=;
        b=W4eAnJW4pQsySnOfFf+RPfPyKKIQzSwp4K5x0HEdyTsiOjkYMirJ2XDb90Itov+VeJ
         ObYnya6ZSSQWSIqfOPY1lDGGRMI5nc8cNOdFYu37nWIgK1xpjfr2r0byw3TmUEuaOdo/
         Js+HBLkJ5V+ZRc9hZZrF4ykRkcm23dPDKMjE4W/WvTk7DC8imT+xnmz80fOAGdYkSAcK
         J9Do+8LXnAAOoUo9VN4oZM7ELcLtk0guf/LAu7A1VzzhuOOfr3eXrNjqA77Uur9qXXbC
         ssdZlXiG4M5cpcidhSBXF5Kbh3x8a1c1yoEMiinHaO49YTWiQaVoCazBW6CmX9N8E5Fz
         vRLg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336905; x=1796941705; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        b=tq3OXY8gjmAL1aM21wHfvUJkrXqyiUs9AGwLGFyedvrLSfn/QopG1CJ9irbOKkkswO
         PXBzyGHGVPsBq4NZS/nyBda+YQHCDsnHWrNMOJevnMzLvmhKj7ezFsFb+NFV3TKj2qf+
         Mm7ySufqYri+1Ym5przm4SNeSjr6JXmUkOERZ+oKXcl2xJ1EIiwQPGQdgbVFDe2SbJfI
         X6K4WhHlH6OlfC2osMBwBvFQjCQ3Sq8Tp4sdIWrH1j502owTob/FiNr91LhrZDfqLOqW
         wDvGCRgbLdLJKrIuhfr1z+Jo3cOiRBxm+I/XAtoduk4fhI4/QposwGkG2GM/59Pwh3eR
         dyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336905; x=1796941705;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bgg4aLuAQhN9FXDEUz0uOiFQypCKihBcVp+/PLiXPfs=;
        b=dCJJujl6S4bxGtCgdr40UgJ3NmiGzTTBKuLHhx+uG5yEYnaA8DzqcyWDKlRKWBuDvl
         aQMIwvMZ2Qb4P2mvK667ALWaMOS8d7Lrvgq9gEcOBudikRPXRjwOwHrGY5VyPtvAzwqS
         qW8Tm/b8A4oMCj/x9fCN5Rc7PglxZfVnOMhRHAbFbsPIXXsXYltKGLWxdi7w4DRZB0Tj
         IpbAhaiYmYT37zWHvaRBBH9rMULpRPfG+NhYV8T04Hj0AFntKK9kZIotL6/2mqz0FLDF
         K8ur/7JmJK1PcJXelLKKkfCzs3fi8tU2CW7vrbxJKPVrIuELyqoAAEFEjMRoSYBDxhiG
         zCGA==
X-Forwarded-Encrypted: i=1; AL+hErH/83s4f2fnKI4DGf4vCBGOEa+bmm4UoO6V984+iiu6DSl8TuwTLJf+4usaTmJsBkcn7BkvtC8x3/eeaQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+yNCPIeH/3PUIWRdGpJoexNejENr5Q1OHvrcZhNIZ0YFFO5lfd
	UPW3v1AmDApn0DYEnNIbJZh6I+JvaZkFqfxHu3yV309h/Zp/w7Jn5hMuWdEhxTVKa8YGH17FNZD
	XLr6rxFkd4X+oh1mosQzsb/upnjale6s=
X-Gm-Gg: AZFdTZeoDZcXpjtb94eBlrPnW1S7PWgnPQX0o9/NvS1BsemqBkuQAVIiYNuOUfEcIfq
	M832yYyokChbijUW1NoEqoG81wCXr1vMRT03bgjUWD183ttGtErbIh6DhDYBkTSIr1jdoCmPAgg
	5b68sWnzSiHVj9NzdR/s/YDO1VHu+Iu0mVPNKOwFY3a+HIo+1SgGffu8BGBMLPJk0+rIhReG4ge
	f03t1VhFjSqYYPLOUcIcQt/eB5OIZ0thAosD6yAwDQdu6JA38K1dM7+v8UwEWaxH80A74EHKYB8
	+e2bC04fvRJKBRETgkkPDRUqGhTzMq5g/2LB8DctSih7D6SxqS4ur5YmTLtG69N+tJZ5nKa0F0J
	gkPX4NDv9UsrH3KpVL8R9FUF2QZar7eh1J6JXgaRhINgMxIJm7ExF/LTWzwBeI7BemvbX
X-Received: by 2002:a05:690e:bc5:b0:67d:c34e:fe48 with SMTP id
 956f58d0204a3-67ecdeae5e5mr1776979d50.1.1796336905305; Thu, 03 Dec 2026
 14:28:25 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <bug-222253-41252@https.bugzilla.kernel.org/> <CABhMZUVJjeNUwp_yT3kkyk1U+0MNw0_qF=RU39keKnypd9T2YQ@mail.gmail.com>
 <CACpBZmVWnoRCRmvLBTQ2T94NG5Vbyw6wkg5g3crbg1MgpSS6dA@mail.gmail.com>
 <CACpBZmXvVzT+9xS72akJm1vxHVO33z0E5f+FRpuvW1qovH9ktQ@mail.gmail.com>
 <0ec60b70-1140-4028-82fa-664463efa6d8@kernel.org> <CACpBZmVZOZ8aP8GXTGbk2mNqPaL37wgviUHQ9n8WX5RRiGRasg@mail.gmail.com>
 <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
In-Reply-To: <723687f0-969a-45b0-83fc-fbfceca4e451@kernel.org>
From: Kameron Markham <kameron.markham@gmail.com>
Date: Thu, 3 Dec 2026 14:28:13 -0800
X-Gm-Features: Aa3M54pieBvh7mfLSsiYxIjDqRWVV3TJ1KZwTDWT4TqxvipCIR_bx0JoPsYsb8s
Message-ID: <CACpBZmUnb_ZV0WxnwwWhfkkv+JcSfNuz8=OGcrcANHPkA4cOng@mail.gmail.com>
Subject: Re: [Bug 222253] New: Dell PowerEdge R730 resets at boot since v6.15:
 failed disabled ROM BARs trigger PCI realloc, I350 moved
To: Mario Limonciello <superm1@kernel.org>
Cc: regressions@leemhuis.info, Linux PCI <linux-pci@vger.kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	regressions@lists.linux.dev, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, bjorn@helgaas.com
Content-Type: text/plain; charset="UTF-8"

On 12/3/26, Mario Limonciello wrote:
> Another one to add to the list that Ilpo's patch series fixes. I still
> do feel that Ilpo's series + the revert is the right direction.

Hi Mario,

I don't think the series fixes this one; it moves the window away from
the hidden range by a tie-break that happens to go the right way on this
box. With a different alignment the same branch still lands on it and
the platform resets. Details below, all on the same R730, SR-IOV Global
Enable disabled, legacy BIOS boot, superm1/genoa-mess (35c9c60ea8c1).

The free space for the I350 root port window is
[mem 0x92103000-0xc7fdffff]. Its first 1 MB-aligned address,
0x92200000, is the BIOS-hidden PCH thermal BAR (D31:F6 TBARB), which
nothing reserves. The new placement compares the two edges:

  pci 0000:00:1c.4: [mem 0x92200000-0x924fffff]: candidate 0 free
space size=35ae0000 natural_size=20000000 max_align=20000000
left_align=100000
  pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 free
space size=35afd000 natural_size=20000000 max_align=20000000
left_align=1000
  pci 0000:00:1c.4: [mem 0xc7c00000-0xc7efffff]: candidate 2 selected
(free space [mem 0x92103000-0xc7fdffff]), size: 300000 + 0, align:
100000

The right edge wins only because it wastes 0xe0000 of alignment slack
against 0xfd000 at the left edge, a 0x1d000 difference. A 2 MB-aligned
window wastes 0x1e0000 at the right edge, so the left edge should win.
I tested that with an alignment override that the series explicitly
honors ("PCI: Honor alignment overrides"):

  pci=resource_alignment=21@pci:8086:1521

and the branch puts the window and the I350 BAR on the hidden range:

  pci 0000:00:1c.4: [mem 0x92200000-0x92dfffff]: candidate 0 selected
(free space [mem 0x92103000-0xc7fdffff]), size: c00000 + 0, align:
200000
  pci 0000:00:1c.4: bridge window [mem 0x92200000-0x92dfffff]: assigned
  pci 0000:07:00.0: BAR 0 [mem 0x92200000-0x923fffff]: assigned

With igb blocked, /proc/iomem shows 0000:07:00.0 at 92200000-923fffff
on top of the TBAR. With igb enabled, the platform resets when igb
probes, the same failure as v7.4-rc2.

The same command line on the branch plus a quirk that reserves the
hidden TBAR boots normally:

  pci 0000:00:1f.0: reserved PCH thermal TBARB (BIOS-hidden) [mem
0x92200000-0x92200fff]
  pci 0000:00:1c.4: [mem 0xc7200000-0xc7dfffff]: candidate 2 selected
(free space [mem 0x92201000-0xc7ffbfff]), size: c00000 + 0, align:
200000
  igb 0000:07:00.0: eth0: (PCIe:5.0Gb/s:Width x2) 24:6e:96:04:04:dc

Without the override the branch did not land on the TBAR in any of the
other cases I tried (SR-IOV on and off; plain, pci=realloc,
pci=hpmemsize=64M; and removing and rescanning the root port and the
I350 at runtime). But in every one of them the TBAR is the first
aligned address of the free space, so whether it gets used depends on
the alignment slack at the two edges, i.e. on the window's alignment
and on where the firmware's last allocation happens to end.

So I think the series is fine for what it addresses, but this machine
also needs the hidden range reserved. The quirk is about 200 lines in
arch/x86/pci/fixup.c: on the Wellsburg LPC it briefly clears FD.TTD,
reads TBARB from D31:F6, restores FD and reserves that range. I can
post it as an RFC on top of the series if you and Ilpo agree that this
is the right place for it.

Thanks,
Kameron

---
Note on tools: I used an AI assistant to help build the kernels, run the
boots and summarize the serial logs. I reviewed the logs quoted above
myself. Full serial logs are available on request or can be attached to
bug 222253.
