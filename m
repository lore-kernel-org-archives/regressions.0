Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691731;
	b=Qi3yVvMWJH27yYtYcNilUr6sPUqQE61aOZ7zmdCtgccmY/VPqsuJc0mATj3KI09HN272
	 aMyzYW/kqlT1BhrPVqtu2+T3XFXvi1PpD/ZRBm82r/ZDwlH/XZA3SNVNeSa2Eh1W/T1CK
	 E1YcpgmtFRP6ncz0CnUeb2ED4v99whlb1482Z1cqFS2fzNV9j2xBtD1Gc2l3EPy9x+uDN
	 CEPhnAdVLuHX8YxxgPFVa+IwBIfl8kjLMhEp4+sKf/fuJ8uMdy4GGAKZRdiWO4spQDI/3
	 RHlU/75clsqrmNkqLinQM5IPag48R04O78B0RePo2UtSg7EdqJ2CcGyiYXJvQ4H1dnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
	b=yz8ZjfrS94UaZXiHLQhNSoorQGyEhgC2NiMZrKF0NyweW3HABSUizoWh7JmXbEMLVTlu
	 0zWZU/5Top4W45+0hBu0kR7NiIthtsSUTUFjfO7zgiHOkChgH6SCG90ISlHv0z2KnAy2h
	 +4KWPZ8R9RoklIk9UbPMbUHSegsSoHGXJ3WpR4jMXegzLFKFPLUoSFcY9N++z7YXtwvC6
	 vtqyNzGFOIq4FE10hkE/zQpcY5ShoDOSAHxPw8vq5kyT1SCJ0a8BulYoZblP7+sv+W4aC
	 WBQ9bCjxP9MKfmZUzo7Q3zgVlThucVVYJhqVSJ7ZbX7kVesY61GvYBiQLkZl348EzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti3gwpRx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BC1606A332
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 14:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BC1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ti3gwpRx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1016030f8f.0
        for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 06:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691729; x=1798296529; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
        b=ti3gwpRxpxCaZuneZSxCv8CEWzRdOcHVSc4Riwiit5Hmr9F8s7AVrZNODVyhhO7Eso
         DnTrYHmxatbjJfny2fBFktERveX6Gh5ePwZIgLAdzWZ6BBoQOmfoXqA/PRzZMdbFso7V
         DUbxdse2ulmTcyKGPyEtUSLHXTLnNMUsRYFiJecoMsmnghFrSTKbeCa6l9RKFkZhbfDU
         xQF/faZNvBJnpPQTrXSgRzRIoAQHf35s7VJBaVj8P7yJmY2siaGv+mMSgfgyUsAbquLl
         lTdl1lrqj8MWWvXQviAcgZfjzyvkKsUx7M8Jn5ifM50p7tzRD5OavLlkc72tFFuf3Vxh
         W9tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691729; x=1798296529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MIJyl1XUAjpozzan9qALjTeHbfPGnV4eca+23aJE6ng=;
        b=1teORqrV+DJYjU8XZNDxnOrhgXu6QRE1G7ZMxe+6tzzzR5HLI545Fl6m/x/kh32+m3
         02kKucTZl/mD5hlD39b0mWLPxTt7jeOf4laRR/v2QCwndBvv74GVv5qaBIUNbXXLnZZn
         bnxqvHuUmt90VFp19Vn6BMPxftsyPGP6GrtSD00Vb6h1oUwHjx4EHTD7YySCTonPEwbP
         PVomjAcFio8DPScYVLhFM2Ms3LCag2QwCyusrlH6QHsu+u5A+YTVrAOLK4VGmzjWR2Sy
         sDB/ztzWcoKPDkdLUWDvL1cVmuVPtgt34vcNxwrJtYxjiv6rUx2b+IWLAC4PkzErc13S
         dQsQ==
X-Forwarded-Encrypted: i=1; AL+hErG5teECQRma5QX9qncaGiBp9BOburITrulehJbIfyDXT/3letb5tR4d6maS4b/N01AkdsveZeqWf3uWeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHhrsbZXJ3cfCh/jFplV/ge44GjHwxcSioSwzM6Ss9HtIzpj1WV
	IEexCno75cJSXK2fgWHcpWgNedbjsYsE3mcE8vqZXq3VJhqZxFVonX/M
X-Gm-Gg: AZFdTZdSWJT3bOifxQRFw0KYR0nC9nA5jI7wUjHz2GnywN5o8C2sXu1aS7tLJ75/Bhb
	QuD1Q6y24SZ1O6BBIleRTEEqvceF2UxrUghTjI7kVLThPKemSyMEI07jniAW+Yd6JoiIUNsCfeV
	25OLcR0crFKRYNtXRmhlHOAQDQ+ari3xvD0Qlfpr8ghBxxkquvcfiibYJRn+Aw8UQclC4C2c5EW
	PXPHsTsFXEpwN/EkYx4iFfGc1GeL7TPpyw/bf63ea3iV/kL278C2MHxQilQqD6VHlAIjHtBlkmr
	1HQ8h3myzHtePU1MIEShvwgQRvPxyNqDYrrOdCnRVQudF75Sqmcp55aGTRUZfmr+RLupImtblgf
	FBe9wZqN5qx3K/vwdI+3fsw8pCK4iFxnpBX5GZ+1TCHHkrpoMAgdOt9pjl67Qy1m+gHs2vq6M+z
	8PFkbqqMoCEL4ZFMq9oe7uEyJXPxPg4mVKW+vRvjkJ0M98QMQd03lDoNDaJce4wxi+jFSj75yKp
	f9zhXL2hzE/o1xGNLIlnSnvIQvdIDVf06rIwkOTm1zrzfynkO8yZCnbvxa40a37FeJH/O8UbYij
	diMu7OG9pQFYnJQFGzC09rgz15yaqEuqyO20kbnh3VnXA7nt23dMq65hdCv8JbiYLU6oWTMYv47
	ER64ORv0h
X-Received: by 2002:a05:6000:2885:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4eee2b3b9d3mr3410584f8f.27.1797691729394;
        Sat, 19 Dec 2026 06:48:49 -0800 (PST)
Received: from foxbook (bgu137.neoplus.adsl.tpnet.pl. [83.28.84.137])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm4804953f8f.45.2026.12.19.06.48.48
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 19 Dec 2026 06:48:49 -0800 (PST)
Date: Sat, 19 Dec 2026 15:48:57 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Christoph Krc <christoph@krc.cc>
Cc: linux-usb@vger.kernel.org, regressions@lists.linux.dev, Rishabh Jain
 <rishabh.jain1198@gmail.com>, Mathias Nyman
 <mathias.nyman@linux.intel.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219154857.530118ba.michal.pecio@gmail.com>
In-Reply-To: <246eaa99-c150-4e05-8836-06b93bd97987@krc.cc>
References: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
	<20261219092256.35e07fe7.michal.pecio@gmail.com>
	<ab538216-9173-46d1-ad5d-62bd7c4fe626@krc.cc>
	<20261219111408.44d0eeeb.michal.pecio@gmail.com>
	<246eaa99-c150-4e05-8836-06b93bd97987@krc.cc>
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

On Sat, 19 Dec 2026 14:15:01 +0100 (CET), Christoph Krc wrote:
> here is 'lsusb -v' of the camera:

Great, thank you.

This does look like the familiar bug: modes which can be realized in
altsettings without "Mult" work, and those which can't don't work.
Fascinating that they fixed it, but we can bring it back by toggling
an unrelated bit.

Regards,
Michal
