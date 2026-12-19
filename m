Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668571;
	b=Cv+Vaj/SFDkhdYnbI0qQMa2Bb9uR+wHuv7h/+SJoiHfjskpRIBdEhL7lvSrB4n2bUZn6
	 6Ubhy9ZlK0/+UABQfSpmH7a1m7zDNESoQa5miQdrzXuVFW8OXxAPVjZlTB61ZSCf4PcAQ
	 XMgBFt1BSJYhKS98HHRrMd1v+HDg5PzpsKEhc4iuP+T7wWpj4zWg2B/GuBYr3clFMxbAx
	 mIKRNBp6IFD/CthzFHvyJIPkhRH5A4Du5+V2LFt7tFg/OXi5zW6bYtf59LXHoyd672cDX
	 Ty9dXi2mflkpu6hfa7yAJQjy8Hh7AOoqEnJqVwLqGaB3sDZXtw0v4TkF1bA8zlXPMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
	b=irlMl6fAfn3EUImzkZnPYBseGBEHFNPcye1H+xqpwp1155Y9wKR69sqNeQgbbzjJZ+xl
	 Jx/sm1V/j0GkPi7zLXLXqr4exrJx7k8B4DZtY7nVQtQQ4u0k1J5hsuUcJfwoVpvgxA7hs
	 2KGeBSomd7BJ47CdmyFOhlHTprWuEpfMVeLvpsHcRiQhmE2dJFjMXmYuGXSAdW7S2WcUA
	 t4XPx8pm8hLoLuqabHJ+ZIwBexkOvDqxmqT25IAiPmphVIV0mqL/7Siz7WhXKJhdlaIqG
	 xFmxU21pV1ZdFXrMoDSdYxWfiY+kgwBB//7eGzpywxKbKpSNMQHxV50dN4RrUieapyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHGy7xQS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EED606A331
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 08:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHGy7xQS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so18882645e9.0
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 00:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668569; x=1798273369; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
        b=BHGy7xQSV2WxiYPAkt2mGLZwXMaG8gifap8thAqUBnHglM1vgyW1EwmKuOzOKAbclU
         SUEXj0Mr8u9GgGeqv1Kg4Rforb5dUi1UVibivPgQxWFYZwcT9xZGNAlyBBwgSlsyMps/
         snbbYzx50ak7YAbVlDTF282GKAQ73eSg9YzpCuwE8xmq4+WHv46202R7Fwqc+jQcuXLS
         AVbcNYpm4DT8aXpCaG/o4zXS+YVL9/XE5x9sBGfjsXOnw/9tlgamAYDLjB4gITSBrjTa
         61O2RlRClNqun+Cujw4/XFb+A1cxW053RUDSwRO5dicFQCfHTNK4oqX+lp5OFjmJQ/J+
         bkdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668569; x=1798273369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jX5mVDWXK3iaXvRFcEGySfRRsKkeGI3jNlYZ/4+4nCc=;
        b=WK1PhEdVD4LvgtyXkDWKrhFVkFf1fvWN2bgoQ5e1rE6lZCj3o0zY1EKe0xcrNk67Hi
         NUkzg02XnhEUPcVzDnYfsWd7aYTSzuHM+ybWcdd2XcUWScP3lMOgvdF2tHuw7vknNzxI
         9a3P9EJWokM10wivieerzLmv84rkkQX+fzb2OgifwjXe3aYyxX/8rZ4CqZbyhbz0+LdD
         97As7jxZrvxjf2qEt4DMDht/LN0ak6ENi0g9xiujo1Fs4r8pl0LhcqRe1dHxzNlMoh/F
         dVRFUJCDSpuXImQwK2MkMKtmPGt23bEfdRqjwf1qdbfXYWYbjhhTSFekpaEIguU6ZtNF
         WZvA==
X-Forwarded-Encrypted: i=1; AL+hErGmY4aiiny+++nbzsaAwMNz6RWMCJRLpP3l4eLof8sXBIWwZwrwPsgVzGPEkJg8bMANp0P4Ob09PhUY5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVPM4qlaH2S+wLv86G/YGyHGjw7NGjhOf4G0xCLbv8hJwdAB3H
	sHhuUfGTZ19kGqdQXc07XzXWT12MEPP5E8+rZEg7TksU0HEIb44yQGsM
X-Gm-Gg: AZFdTZe0rBw8cnbxtnWB8OUya/V4nRhCmXryuZ4bd6dKl921Y+crllyOO/q4ym6mKCS
	QmErgnPQdALTQQo/G4IpuzHXFYU4+loPRGJJAxMZF4I0p4lNQgz0EywF1yACSu20yDIr1LclG8w
	1OUv7IHvefa/V/IKYoCvP+g45R1YkKxBrtZY4kQbx3QyRtIi6m54Nx6FeLyJkkuP3yVWd6KD0qj
	du54nG0wUbmsOzPyZifQmVnPv1+NiL0SoeDb/4CnBsgCsyhEZV/qdWgoAD5uJYN2p7Eiv91efAa
	+YaemcmVUL5pt+MN/Wrgwv0arSV3+l+YpjDQFXcpJHDdoq+OqD0MvHZA1n1Q4WE5mRmgNiFJCa6
	A+A35e2p2TSys5jdi8d1q+lu/TxXp2iboMeGKYhpo9qr18EttzR+du8Jjh0Ts52lSEfqlrcJV65
	KaueZpbzaO1TAFnaTqm9oaZaVDiH5SDUZN24BIZNeuE1tawseFeHd+r6mHwujYhD03MEH3DYZJE
	rta0djaAiKcCtoEKNwPlm0y1zEjUC7hww7GzR4UNTngTdLNHREWr5hgWm/sTsKdHNU6ZdejFNu3
	QmDxoPV7wR8OeBi9LDGfaeXJDUncp4mLiLI2bM8s7AlJqv65vIDQJ9dD3yW3RlAF
X-Received: by 2002:a05:600c:3e05:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdb253ca07mr13359395e9.13.1797668568953;
        Sat, 19 Dec 2026 00:22:48 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm24804165e9.7.2026.12.19.00.22.48
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 00:22:48 -0800 (PST)
Date: Sat, 19 Dec 2026 09:22:56 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219092256.35e07fe7.michal.pecio@gmail.com>
In-Reply-To: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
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

On Fri, 18 Dec 2026 12:55:50 +0100 (CET), Christoph Krc wrote:
> Hi,
> 
> commit 5550405351199fe78f4a3cd606c07f5ad7220e1b ("usb: pci-quirks: always
> assert xHCI OS ownership") breaks USB 3 UVC webcam streaming on AMD
> 800-series chipset xHCI [1022:43fd] (ASUS X870E-E, Logitech BRIO).
> Fedora 7.3.6 works, 7.3.7+ fails with "ep 2 status 13 not part of TD".
> USBLEGSUP goes from 0x00000801 (7.3.6) to 0x01000801 (7.3.9).
> Same report from other users: 
> https://github.com/CachyOS/linux-cachyos/issues/1159

Hi,

Thanks for the report. It seems you have applied some debug patch to
study the effects of 555040535119, have you also tried reverting it?
That's the usual way to be 100% sure which commit is to blame.

It's incredibly weird that this would happen, but we have already
received a similar report so it must be possible somehow.

And the symptoms look like a known bug that was always present on some
machines with older AMD chipsets. Could you check if low-bandwidth
video modes (minimum resolution, compression if available) still work
even on the "bad" kernel?

Regards,
Michal
