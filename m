Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798331604;
	b=tQmQAChvm+6bgNrpe3QQ6do6v2vKdplp7lOtI0O8gbahawKuAfK2QgbSclPHcH1DDNv9
	 jBDRhBoT/I8bdssX9UcinvGJ8thoNu+B2wYmfvuMDkkrbmwpGBpHMO+NgKIVseJvRK0j7
	 JmmBJ/RaPZCI8d4JP82jlcATB6dFxPE/kmcyS8dY30n3CGfABfRmeC3S+YtYktWXTIuuW
	 CB8nFu5647P3OHlLfTcOUrmaCRiqa5KjvA2bb3nPHOVGTtOgZazLOx1izpH7QKyablmBL
	 xFU4lr5o0rnl/Vhf3/WxUsDPOZqo/g3Gt2H/CQUzmagg+jYiDN8KY5dCWI3QLJKRncg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
	b=2Uox84D/j71bADcU44aU5pAK15xEa5DNjXcotr0H2jKYDZ9mQEmpb8SgItXbKMLyV9mw
	 F+maBvmplI3VHN8dVLeN7Y6p/ZU1MnydX8ZVOzO92e/lFjGqckIM0WYIfECMTWuM/n9Ng
	 FhnwbEqcKzSFArhpB6FFTJNlIWgVSb1DeTP7IgHK3H5QcQ6C43r8lPxOIPFsL5aKRBrM7
	 RVb7FJyeS4N57d2GCrZdyvqf8rj7N9b587B/LpJmyeXMpH3oOPacrem5vyHU4mffJlM7I
	 UNQLUUORXKJYllrLqwpUmWqorAXCBhAmsQQs0A2DL2JmjBEHjeBuSj6lXwPyGiEwuVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFN7FjOu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6621F606A321
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 00:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6621F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFN7FjOu
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5c022939aso2948782e87.3
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 16:33:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798331602; cv=none;
        d=google.com; s=arc-20260327;
        b=ielG0ampNZmRqh7KSQWgyAlfOzLoWdJOZ1GLWyzBAWgSHXJS/LeDMBwWK4YEhW2eKT
         mROHa04fVm7ll4TNaGmNs8jn2CakMm0qd/AiHbCAvXsxZMSp1bRKPtYZRYcwydo6Gz6m
         UIQumaWjUeiMzRr968UvS9rfBhsfLjJRkzRRfARpmGh5q3qO+rt8jcaw/9R3DN1eaR6Y
         9o6Ds2sXb9WB8vWF+RgD7ci1IUvS9ygF8IXgYJC4pmutOi2JEVyArH9bMkKWcDEVOwUU
         2FcF0NDh2DxDQZc1xxsxt5HkyzBRQtTbm6Wuo8nWe+ovAUNqnK2G1EggbJdH0cGiamvI
         SiMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        fh=JXe992FQxcytjp9VTaxAl5Wn7f5dG5y6i/Dn6VWW5ts=;
        b=LR6OpEhhe4oEe7FgScPbeoJrwurB6O2drkxvsLWI1NHr0Y0KlgqzioBV5tugL2IkX1
         S9BDz6UNPmpWKLzYcrtUBIOK3QaO0UxSQXyxI8QIiye7mWmcG9lP3SnnYvUvwOOJ5v1/
         EXPpdbAKI9zj19sSeBZH9DHStPz6tlSjWI9EHIKD5ln+4yfS2/cn6R48/pPg/yojDd+L
         OiQgPzcmZOAZtwe1j5i8QTfeCSC35CkVMwcYkco39V3kHq/g1VKUBfqk6QTZuQZTT+TE
         PMwPkvQltdga7lUZ4AjxRuEzUZUA3LJteb0vNoW2KG7sbFvP/fBF5Ts3TVQVaKxkOK4P
         uC+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798331602; x=1798936402; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=lFN7FjOuP/sTJRvYC7HP/SJjF6Y3FSQvMey8+c4f8/gKUNACTjDteSWUHyDxA8uNqv
         JgRqqRpTnrrHcINckPzUXSQn+hUeztgnY2NFW9R5UNuwkI2iR0I/AFP4Gcc3Sj5WK8Hw
         l5xG9TtE6j4PPlQlroFchwKGdTk+RcolAUfXlqRKU/n/FWIys6ZIYw3sBrF9rpwNHu/B
         82RZ/+D3QpjRP1ENcTfvkuhm4yAVinyhi6wIk55y/ZJOWxKaU0ZkM2BU2DPfPRWlu2bw
         DH+Eyo+FT1yADD1vny+dweOYnFKPReWaMIstQiv70dnshM2suK0ImGxGvIBm53Jy+2Qs
         W+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331602; x=1798936402;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4evJGE+QHZmodkQf1C8WShuT2rxqRZKmii4Hmyz4Jz0=;
        b=hQ9BamPyuuaY9/NTEGYiS7v3caoc2Be/QVDfg35p6CzEcklebVhKp0Wuqpc5G9D6A6
         5p3wYzIRLtysA9HqdKKLEl4c4oY4r7asA4Z45lSIitIDYq40JmGvMaNTSCV9GnfV3dnt
         QsE9UO0cJ9tdDKnq8N+QfJy3Y9HW0b28wPbc7jIhRXmbhl0s1nD5W1XJtEi0errIk+VX
         oZNL1efAO+ho2ZSvnoVv/UVqoBkodikp7be8lSvuF1+5CdkSpHkvvSVM81Pbk4FSgNED
         5b0dOAF7Sk+jkYquJYWVZNa1eZsLwd2KK/+ZznUXJnKgDVEXgsTPePMXXk9601KciJyn
         DpKg==
X-Forwarded-Encrypted: i=1; AL+hErGvO1GEXmiY762+s6IShkrTJmkqKvYWJzictnAmBC/hAa3NBFbJVmxj5ypxRi2YjFwTqm5mKOEEv1h9CA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWQbWLln23ZV/PSxJ/ZOljGNU/aaiwaMA++CwHou52aCJyTRaJ
	suK1II7jAXSrN12NSRNt/m12mQoMUVDK1CJoqUk1UuVNze645olPJzuc2nurpRm2ZAqtHc2iqAz
	sJ2QMuXt9Lg4fpI3onjgbfioWIBXbMss=
X-Gm-Gg: AZFdTZc9kz8Y5YuETH+bm8R63zgiAG4XeIVuyZkGRBZJwfUGk/DlMK/3L7F0B06b438
	JtMYMVqpDfcfdOxaBNaswJvRnB9GQOUO2SdRDDbetBiCFY3jhESrr76uuhJhKS+q43yKPY08/aO
	QjWQn1beX1q6ggQi2Uc0AmmUFLQJ5GV11I+VL8Vl0/3BmoaEpEwX3plyXpG3V/GbhJtLNiSP0Rd
	kAtnZc9pBpMvJCSEsAOevJrVlsnHXAoVRJ1WRVoBsPKUr2cnfPldsmjQhn1glgHJpPrHfXu0XDZ
	RLYhH5kicYIxQrOMYN37u3+mP4aC6wQF9Rmoy4T0qAv/Ut+qG+hfKQUQzIbxoQXcdAlNfc53XxM
	VHtv1UHlRE/Fzr9OWPNiUDnfQ6YaZijO6bk6GPkklemScEIo5/tv8w/ZYJEz52vJddZfqttYLTM
	EW5Dbp77MnzU7m9H9lW3Trqh3e38qd/xi5c2jgQMQ2/UH+rajYVQ==
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:306e with SMTP id
 2adb3069b0e04-5c5ccbe324dmr2241303e87.2.1798331602055; Sat, 26 Dec 2026
 16:33:22 -0800 (PST)
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: "Pino M." <piinostudios@gmail.com>
Date: Sun, 27 Dec 2026 01:33:11 +0100
X-Gm-Features: Aa3M54pBETIq1TLXaQooKAoctqQ8jsB49ZSqGfDHYtrerErwnG4FiwEYungSRd4
Message-ID: <CAMSbv=78da4TBE-Sjn8wS-b+fNtrPFnRNWbQ9-Zc1GpO1c24TQ@mail.gmail.com>
Subject: [REGRESSION] i2c: qcom-geni: 02d9f7b8324d breaks I2C-HID
 keyboard/touchpad probe on Honor MagicBook Art 14 (X1E80100)
To: andi.shyti@kernel.org, aniket.randive@oss.qualcomm.com
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i2c@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Aniket, Andi,

I just updated my Honor MagicBook Art 14 Snapdragon (X1E80100) from
7.2.11 to 7.4.0-59.fc46.aarch64 and lost both the internal I2C-HID
keyboard (a84000.i2c, 1-003a) and touchpad (b84000.i2c, 2-005d).

Both time out during i2c_hid_probe_address() with -110:

 geni_i2c a84000.i2c: len:1, slv-addr:0x3a, RD/WR:1
 geni_i2c a84000.i2c: I2C TXN timed out
 i2c_hid_of 1-003a: nothing at this address: -110

Looking at the qcom_geni_i2c tracepoints, the 1-byte probe read hits
the new 300 ms floor from commit 02d9f7b8324d ("i2c: qcom-geni: Add
dynamic transfer timeout based on transfer length and frequency"),
while the device actually answers after ~496 ms:

 i2cget-6833 [009] ..... 524.783092: geni_i2c_bus_setup: a84000.i2c:
clk_freq=400000 clk_div=2 t_high=5 t_low=11 t_cycle=22
 i2cget-6833 [009] d..1. 525.091211: geni_i2c_err: a84000.i2c:
err=-110 msg=I2C TXN timed out
 <idle>-0    [000] d.h2. 525.279880: geni_i2c_irq: a84000.i2c:
m_stat=0x08000091 rx_st=0x90000001 dm_tx=0x00000000 dm_rx=0x00000000

Setting I2C_TIMEOUT back to 1000 ms via ioctl on /dev/i2c-1 and
/dev/i2c-2 fixes both immediately.

I also opened a Bugzilla entry with the full details:
https://bugzilla.kernel.org/show_bug.cgi?id=222489

Thanks!

#regzbot introduced: 02d9f7b8324d3a09b01c9a4c0ab0e6846e6691dc
#regzbot link: https://bugzilla.kernel.org/show_bug.cgi?id=222489
