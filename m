Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797752644;
	b=OMxpOtDvXBLY/YX2qQheoLIrE7TUVIt8DsWfwpAk9lG/xy941lnh7HZm6GZ9yiJAfXaK
	 9MEugKcXbxy3B2EQ+8H7r5isEZ/V4XXFwfDwkS6lR3yw+Bw2cpAC22G4sxw7WSjU97xCX
	 N87fuQQy9hBxfABtvHOr/egkGgWHtC2jdMa3hMFCn9DETIVA/HzAD+eGu3G8lMyAtrFjp
	 kKyJfibzbdZ4aOUF23ASBAZ53T5BNYDUs7rHs/gqSsSdY46tNnYXJa/pd1bdRBlR5yayx
	 l7AKap0FXuawtNkJBflgH4pe1Awu6Jdx/OI5rYtJQeC65GWFBgOVitGgI5qOkxVwokw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
	b=WpjWxo47HIultqSClVkUfA+MYuZG61G60rltFOJyt8o7GWMlbV2eWV/vaNWql8+6IHYK
	 yFSTvvhRV5T+4O2KEqueQoy20y5iDH7ge+IGJ2h2T1jYbhSsfaLIycxb8nzIV0l2rzGWR
	 pPhZ0MU4jQM9w3URAGgmY1WnGn6qkDGvKwsrmbOMcJ+6LEUdQNS912SD4IXaKLi5gS5Uj
	 kjQJ2YNVmnd2I2WyAdMtJXWQ+xNsW50/NajeqKxyYT4Krj0HuFNOTnm3EdzB5hG/OvhHi
	 O54PLu9gsJIgvjFyN5XGrEpmTU7B1Vb6vK3wPoN/NP9+/rXcKjonZKBi04anENdLjkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abt0WmnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D836606A32F
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 07:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D836606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Abt0WmnE
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-49429181ce9so2105660fac.0
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 23:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797752643; cv=none;
        d=google.com; s=arc-20260327;
        b=cHZ/5jjgcrbWFxjiHUwIeJfX7KRZJLF0KBe0iVGq5OSmFbBoUt6FFgFXvXU+F/VZRk
         Dogock8nzAiINSaZTH8Ca79xtXdnnKbgShzPsc2a1TS7nURB2KgQf5X4VOwySF7asup8
         m0MvILpbQjUpDmKJEhFxF8PVtM160MX6/9vHN6T8ReYy7BGNcm8urhT/7rWXiXytoqiP
         1tIKZZa3ULnw5ZWIfACAgLKh/S09HN529eF7ou/1+LBxwYRuEDbOoDvDjZf0t7ewB3Fc
         9XGbvhtjhD2wacz7ur2AdF2kG7OQf8yucp9OLe7jlpDJWHOaX6ldkcR3y58vaF2pUf/u
         RvOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        fh=rxchJd0tBRIEXP+FZDwCa2f7vfUN0dYrF+rPZjLHW9w=;
        b=YwZkB/Grs3lHmU1/bQAcRdKGQ3ZDm30ULaVJ58+81mGmg+qlKF3rFCJ1kWDBsBXS6U
         nS1lCUOn3QjbtadAaywRfYj947YCJVzWnk8yy2uXkpp2Gg56E8At9usNsOUMLNDIQHVF
         dlennilCCWpqhcJw2xK+ksS6kHUUsDDI9mHr5eo3Fy6VL8u/bOem8lNya4dK3cxCuUfs
         QkfzESUnEAL/4AGQQEQU90vv9QgfKPGNBU6a5dV0h2GWXQ0/8yTGS7xAFEnmt8uDJ9FM
         qh4iSoWUk6GCTnh0zfAeUzWZdSdVtor2/k0VCmaJ9+PXbo0Hrlkn2h6chXaY+xK/o/8V
         EqxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797752643; x=1798357443; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        b=Abt0WmnEAAriFpG/Zk3245r/Vv8A8hnmzK0bEEA4mVsAPAGbDp7hWe7JWmI4RfcsOm
         vREYm0OfC9n5raQfDSEcEljEeVTK/gl0q2TJjttWPbjN2jIu6l//stFa7GyrajV1Po4l
         orOHxSe9utUEKjo3p1KzRhTOd3p8Hg/yo3xOY3iQSQyOPRLH9eJ0giu3gegkidDO0WCC
         54KqTGnILlS541n4L0Z2v9y5LyEP7ibmsALqERY3BSlP2R38FTGUJpMYScJWaUUxUobN
         Vp68H+qZvO+p1VG1/TVdYWdX6mex00aJHdQmAo87KKQr+36GleTgvigM97NYcJUZmynJ
         Ifkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797752643; x=1798357443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AYkF1VFD/cDH9XD8BgC4juq6Y5wQEkfKBuGP4zbpfGg=;
        b=DuW7OgQIhCSbluVj9QkuNNih+oUVluB+luEqawi/+S3LvhfOUVol3XP19nc7jdrPgI
         My9LcDx13bIP8VAggC0urj7lErhdjpLxVaiWfKN/tF/JnmAedzZd+a/Zp/QBD9kbA7Hu
         Zm7cGJnvEBRYGXd4sUOpOw+y/sDyHBOoJDIcfVdgh9AL+XFguX8lRIAq0ohzMs/tK3rN
         CN7zZMa7WkUchWzuJ55eW23oNDt8qFZ/UNjQ8T50NsXq9C44mE6z5BSaejosgbW5mOjo
         opChA9H6h/mjeHev7wWzBKxsvi81kow3omk5NGEafwBQXFr3BKrU31DrlAL/JNyI6hip
         T9cA==
X-Forwarded-Encrypted: i=1; AL+hErFL2nz3pNnZEnoH8eyqESnm1S30Plg8Fuqq2kfFeYCH54Q47CJgP4mQbn5IAd3dX/j77u2VZJnsFgBJow==@lists.linux.dev
X-Gm-Message-State: AB4q+uF7Edc4+mqhw4I1jbj9Bhs4rTKMnSBmq6y1sT4pvKCEZgpdlQnD
	oRlF7wt7ToTWicpIzAn1myUGPtrogJqJrbFfApKDagKVLopuFtDr+/AnACKq+xOTZrXhlpefWa0
	QdmXpFwsWV6ZU7OtMMcaLMa+Vbtynvao=
X-Gm-Gg: AZFdTZfz1Ro/STyU+S3X0fxprmKzQZM2YZUAZ/a98Q+sH17AEtFxDTBo+YVOtgLSXdF
	5vvskks3uPVe9R2kJ9ZjXDK+Xl89Rw4thrDFv16OoBcPX3VVclEvOrS/J0fYXeWUAojokVJvtTB
	bkDJ3wq4pZjoMQ/5kKdv8VZQcLBvlo4IqFCofi3iwPS+jaU4HJFcHGVCL9NXR742lEiTJQZP6ER
	QFv6BnOyiBOCUuguQnqTFEnKBqOODq71vp9m6dSPKQMhjDbOu2+MNblrU+v5KGeOgr/s7TwbtZr
	DbsLNQJ9pcdXlF6PGI77/2Yr4wwlHyzVv7u1Qgi5sMP1nWlA6KSZPv9OuvpTLUKNQ7EUcbaCaMd
	BUDENpvsS43+FHDJVsiI+TT+mbcKj5iJfYyUIISJD3Kh/RZhlw/6DX5Ler6WSWH2C6uO9qCCeXv
	CvZx5XV+WGi6z3
X-Received: by 2002:a05:6808:c3d8:b0:573:7a6b:f33d with SMTP id
 5614622812f47-58542f1ea42mr3181530b6e.42.1797752643188; Sat, 19 Dec 2026
 23:44:03 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 20 Dec 2026 08:43:52 +0100
X-Gm-Features: Aa3M54qkJbtZxTaWnYkb-CXodLwepDT3fmThVNvzzxwMax2_T3EhESMv1L4cLsU
Message-ID: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
Subject: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ben Hutchings <ben@decadent.org.uk>, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

on an Intel Bay Trail machine (Celeron N2840) every reboot hangs since
v6.12, and I bisected it to 25f51b76f90f ("xhci-pci: Make
xhci-pci-renesas a proper modular driver"). The functional change on
this machine is that CONFIG_USB_XHCI_PCI goes from m to y: with
xhci-pci built as a module the reboot works, with it built-in the
machine hangs. This is still the case on v7.4-rc7.

Symptom: the system boots and runs normally. On reboot the shutdown
sequence completes (the journal ends with "Journal stopped"), then the
machine hangs forever and never resets; only a power cycle recovers
it. A kexec reboot hangs as well, and reboot=pci / reboot=kbd make no
difference. It happens on every reboot.

Hardware: mini PC, DMI "To be filled by O.E.M.", BIOS 5.6.5
(05/06/2019), legacy BIOS boot, CPU Intel Celeron N2840 (Bay Trail-M).
00:14.0 USB controller [0c03]: Intel Corporation Atom Processor
Z36xxx/Z37xxx, Celeron N2000 Series USB xHCI [8086:0f35] (rev 0e)
00:1d.0 USB controller [0c03]: Intel Corporation Atom Processor
Z36xxx/Z37xxx Series USB EHCI [8086:0f34] (rev 0e)
No device is attached to the xHCI root hub; a USB Wi-Fi card and a
Genesys hub sit on the EHCI bus.

Distribution kernels: Ubuntu 6.8.0-147 and 6.11.0-29
(CONFIG_USB_XHCI_PCI=m) reboot fine; Ubuntu 7.0.0-48 (=y) hangs.
Booting it with module_blacklist=xhci_pci did not help, as expected
for a built-in driver.

Bisection: mainline v6.11 (good) .. v6.12 (bad), with a config reduced
via localmodconfig from the Ubuntu one; each step = boot the test
kernel, then reboot from it. With the same .config, olddefconfig gives
CONFIG_USB_XHCI_PCI=m on the parent f35860242548 and =y on
25f51b76f90f: USB_XHCI_PCI has no prompt and defaults to y, while
before the commit it was capped at m by USB_XHCI_PCI_RENESAS=m.

A/B tests with the same reduced config, the only change being "default
y" -> "default m" for USB_XHCI_PCI in drivers/usb/host/Kconfig:
- v7.0, =m: 3 reboots out of 3 completed (53-61 s), xhci_pci loaded as
a module, USB working
- v7.4-rc7, =y: hangs on reboot
- v7.4-rc7, =m: 3 reboots out of 3 completed (53-60 s), xhci_pci
loaded as a module, USB working

So the trigger seems to be xhci-pci being built-in, not the Renesas
code itself. My guess is the shutdown order of the xHCI and EHCI
controllers, which share the ports on Bay Trail; there was a similar
EHCI reboot hang on Bay Trail in 2014 (linux-usb thread "About the
reboot hang issue with EHCI driver on the Baytrail platform"). This is
not verified.

I can test patches or boot parameters on this machine; it is a small
production server, so tests have to wait for evenings or weekends.

#regzbot introduced: 25f51b76f90f

git bisect log:
# bad: [adc218676eef25575469234709c2d87185ca223a] Linux 6.12
# good: [98f7e32f20d28ec452afb208f9cffc08448a2652] Linux 6.11
git bisect start 'v6.12' 'v6.11'
# good: [de848da12f752170c2ebe114804a985314fd5a6a] Merge tag
'drm-next-2024-09-19' of https://gitlab.freedesktop.org/drm/kernel
git bisect good de848da12f752170c2ebe114804a985314fd5a6a
# bad: [4965ddb166992557a25848049f1a70e56050eb7a] Merge tag
'usb-6.12-rc1' of
git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb
git bisect bad 4965ddb166992557a25848049f1a70e56050eb7a
# good: [18ba6034468e7949a9e2c2cf28e2e123b4fe7a50] Merge tag
'nfsd-6.12' of git://git.kernel.org/pub/scm/linux/kernel/git/cel/linux
git bisect good 18ba6034468e7949a9e2c2cf28e2e123b4fe7a50
# good: [abf2050f51fdca0fd146388f83cddd95a57a008d] Merge tag
'media/v6.12-1' of
git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media
git bisect good abf2050f51fdca0fd146388f83cddd95a57a008d
# good: [fa8380a06bd0523e51f826520aac1beb8c585521] Merge tag
'bpf-next-6.12-struct-fd' of
git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next
git bisect good fa8380a06bd0523e51f826520aac1beb8c585521
# good: [b2149f948c2d60880f94a68cc784eeefe1e78b77] Merge tag
'rtc-6.12' of git://git.kernel.org/pub/scm/linux/kernel/git/abelloni/linux
git bisect good b2149f948c2d60880f94a68cc784eeefe1e78b77
# bad: [7de106b768e299400798f995bd7a50b43d4bdd6b] Merge tag
'usb-serial-6.12-rc1' of
ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/johan/usb-serial
into usb-next
git bisect bad 7de106b768e299400798f995bd7a50b43d4bdd6b
# bad: [1d05c382ddb4e43ce251a50f308df5e42a2f6088] usb: typec: ucsi:
Don't truncate the reads
git bisect bad 1d05c382ddb4e43ce251a50f308df5e42a2f6088
# good: [260126159200c2724dab14dd332f79282ff9721a] usb: gadget:
u_audio: Use C99 syntax for array initializers
git bisect good 260126159200c2724dab14dd332f79282ff9721a
# bad: [c26cee817f8bd9a22bfade20f739ec2fc6f20221] usb: gadget: f_fs:
add capability for dfu functional descriptor
git bisect bad c26cee817f8bd9a22bfade20f739ec2fc6f20221
# bad: [82c7a8166ccc5762e4b8f786c3ac90c379465d3e] usb: phy: mxs: keep
USBPHY2's clk always on
git bisect bad 82c7a8166ccc5762e4b8f786c3ac90c379465d3e
# bad: [25f51b76f90f10f9bf2fbc05fc51cf685da7ccad] xhci-pci: Make
xhci-pci-renesas a proper modular driver
git bisect bad 25f51b76f90f10f9bf2fbc05fc51cf685da7ccad
# good: [f358602425486fce2eac1a9592444c9840557754] usb: dwc3: Use
of_property_read_variable_u32_array() to read "power"
git bisect good f358602425486fce2eac1a9592444c9840557754
# first bad commit: [25f51b76f90f10f9bf2fbc05fc51cf685da7ccad]
xhci-pci: Make xhci-pci-renesas a proper modular driver

Thanks,
Giovanni Aduso
