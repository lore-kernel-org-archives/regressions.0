Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110137;
	b=1pFeUPBTWEmC41x6nbRQTwqG62QVkXJxIrGl4xj4mrPXZ2O4aA2p9HW3kN8pFNUh2825
	 /WMSc5XAvRWpCOqk2p84oKt60/6RdBFGYOC0ASCVkctuYG6hsR/ysTQQAvu+RT6rUrFFc
	 x1qYuZQfJ6OfZfKwC5j7lh7IElHGPOexN+WnVBTWxhDKJ95C0Hw4EyFbRhFK9Fv4lvhKe
	 bxh3Zdq0KEq+0nm+25hdevkZ2ENLv7bqW19Xs4u4RtwozaCJYbbASUQJcnsZM50AYuMIc
	 OqdNsFm7uHNhMqfPRRAvQt4I94TFLYRPqv6iXBH1eAdcu5KM/evb/KMKwQ5LwfDLu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
	b=T6ttm9SGHmgvjDQK+Xu48OVZ9+ydNTppn3EznW1ePavVWVEsguUJdOCrUChHt54DIuIm
	 bBdPgzeMNNGpNnf8ozmaxpJrUN/Iexd4C8C1kdw1YKlPBze0mAXALHEe1VoObzshatn+j
	 sp9gJ3nFsj2dZGBJnV4iMdBg9yEiVwPSbuczF4G1bRQB1D3urgv8h7oUqlJNYZtnbG+UL
	 n3ADWR5N1/BwZwd37gG207XB1DYmkGTsxi5rnKXJGVCsNcBjWljJwWpYyYiwzj4g8orLD
	 fkQHyf2awJUCP4DOp9dWlSL59TnA3NOnFD6F8o0mhyr3gZHmBjmwl0OShPt4RNOPoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G6qBjJ/g";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16686606A31A
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 21:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16686606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6qBjJ/g
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15709395e9.3
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 13:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110135; x=1797714935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=G6qBjJ/gwNdeTWw86MaSKJlso8pBVSoKngYcKSa9d18bccxhPdQ2tbPFnQZQWKSFaA
         WH24dr2Z8OMCKPI5TBmBVd8EAm/fa3053D5DBFy0nCnMDjh5NrCbIpFqClYKD3r9JHJ9
         djRLmV1xRjNbzZRzI0EF4dECruO0vzlHX/8pLpZRHaRI5ciC//bZEeVWexcaOVRVCco2
         G1HPSntWovxby4smEyatqUnby2GmhUauOPkWnEwSa/kqWdSxWImkHkJlTDr0s6yq5YJR
         h9sDxNin1+hQ8cEpFSrJXRpA9W/UjajY9FqwGV7Ln35GZUxpxTB9xKigOGyVYyZBz3JO
         p6Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110135; x=1797714935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONbjQOWlqQuxdpu8WuSelCBIwCDODYh3587Cg23rEvI=;
        b=hDUecGfo4n77vFmLFZqXs9W4YJadegY76l5SBIpaNrm2Z6xhcqVrHtSir9son0guqc
         +u35wd0KkBRPl5eYv7xFnoHb0TheTeORu85HsV9f1Slowx5Bf5r82HGMPMzJ3pA5R20r
         WipE8DsXTrQYLH7qPjdKY76R4NMdEyh6VkHQd4IjBy2j5mAbpj2DjvqpF3wWDre8nf3g
         XJBBfE8gDvdjJlPPr3Sozq9uPX/I+yIINPRxRVUzxTfWbyUqVoTYenZPAyKPx+iRLUQk
         Qintz+UmezKbx49vrRB+pHCr7R4JNXJI1bPGLKW4GpA51P3ZoRQn6YAUJO56FW/0Rd4C
         KVBg==
X-Forwarded-Encrypted: i=1; AL+hErEMIgWrqahJPf9LC0Bju53jVzq/K2P3zYFC4toE7bI3E9L5L57xwvZANzvg+NWAjg3HZpCFe7uh5ws5RA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9sA8HVDTOxSAse5A0JB8keMjvur62zyrI1RdEPjDZC7996zhYf
	Z4ChkGOdtPOcXrUYEzBffjLb97xvvTjO9/RDH2upDxvUwUzag0trYvGh
X-Gm-Gg: AZFdTZdUrz1+G79/OoEHIbiXFIMbYGmhmzvVT8nkyXMcsm+oWfYT5T3547u7vobsk9u
	efRLXl5BEe47bHpvK6QoPKSV3haAJKgclBYxdmaaZw0Pv3nOt80wxpviM51RZ1eLMX3ZbeXhTL3
	djEZcVDdMNekP75l7ZMYPaRA2JjNoJ2Tv35pw45CMVI6tN7bNe0detTlDVrrVfjqyjtjbkzdApk
	wgZgxdnSFuFpamYq8cfgLN96H5Zat6pJicSwvFish3oRodCAUMQbLPm4rFo2G5350phe6qmh/Ut
	ueHEqimqQH51x9sYS4mUUU7EFyr5anby3trB8OFiba/E4RTm5V5O5CNLfBZe5E1gE4qx2TQpr1c
	Z696stdz6PDNej6nVq3b/fkLNHMnYHOFMyaKXamsCTSGlBMv8epiU0F6BxrlSix26XC7pWh6A8o
	1Ws5V751WWRpookOrr24j+hzbSwAtob0NX3FfoIeZbE7EYrZMB4+BqlmytJb+TaP2Ape6JJfXuc
	0h7H76Tus7+TnX9bzd+sn8bSGDnxzm6DctekAY40T283TpDGD1oF3y6AaZVrYYjXrCUm7+mKq81
	tItewBHqdWpaEHyjqrPAj4o6h+3QGMqJyRt3/wMB
X-Received: by 2002:a05:600c:8b0a:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc368d30ffmr32794615e9.33.1797110135408;
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Received: from foxbook (bfh136.neoplus.adsl.tpnet.pl. [83.28.45.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm139979645e9.5.2026.12.12.13.15.34
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sat, 12 Dec 2026 13:15:35 -0800 (PST)
Date: Sat, 12 Dec 2026 22:15:44 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Saad Ahmed <saadahmedcronos@gmail.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, dennis@dsine.de,
 mathias.nyman@linux.intel.com, patches@lists.linux.dev, sashal@kernel.org,
 stable@kernel.org, stable@vger.kernel.org, yiyu@yiyuzhou.io,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway,
 2.4G dongle fails with -19, falls back to HID mode
Message-ID: <20261212221544.03471703.michal.pecio@gmail.com>
In-Reply-To: <4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
References: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
	<8d14d0dc-f45c-4c0d-9677-71eb3ff6512a@gmail.com>
	<2026121226-rifling-princess-ba0b@gregkh>
	<4c4fb100-4850-4e10-a64d-b50f1adf8aee@gmail.com>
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

On Sat, 12 Dec 2026 22:03:57 +0500, Saad Ahmed wrote:
> On 12/12/26 9:09 PM, Greg KH wrote:
> > On Sat, Dec 12, 2026 at 07:19:24PM +0500, Saad Ahmed wrote:  
> >> Adding linux-usb, the regressions list, and Michal Pecio, who I
> >> missed on the original report. The full report is here:
> >>
> >> https://lore.kernel.org/stable/394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com/  
> > 
> > Always properly quote emails, otherwise we know this is just a
> > LLM-generated report :(  
> 
> I am sorry and I'll be transparent about the report being LLM generated
> (this email however, isn't) but not properly quoting the email was my
> mistake as I used the mailto link without knowing that I was supposed
> to quote because this is my first time using this system.

Hi,

Not sure if Greg had an issue with how your original report was posted,
or with the follow-up which only provided a link to the report and no
quote of what the problem is.

Long story short, you have a dveice which worked on 7.3.7 but no longer
works on 7.3.8 and you suspect that

  6895dbdc19d9 ("xhci: give back TDs and clean up ep0 after disconnect")

is to blame. It would help to confirm this by reverting the suspect.

It may also help to post dmesg from good and bad kernel with xhci-hcd
dynamic debug enabled. Just in case, please use the same USB port on
both kernels (doesn't seem to be the case in the original report) and
include log timestamps. Enable dynamic debug before connecting:

  echo 'module xhci_hcd +p' >/proc/dynamic_debug/control
  echo 'module usbcore +p' >/proc/dynamic_debug/control

Regards,
Michal
