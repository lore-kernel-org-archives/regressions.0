Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841889;
	b=e23ddtZoKiM/JaRrHqWyyvDbwKnuLIPiRHlpf7Ed2W8XNeu9QmLmiVR8Hx4BhRd+Q9Ul
	 CUcTrXxq9inVyn531Io64OX1vDawxPVaOQ5pFRbdtmv0+jXB9f6qEMqp03v/fvcMpoWK0
	 dYFJiLPjVuPVfSXsEq0JVn52Ei1U9wZq+tt2YAPAoX8LoS6giQR7N5vcZXcFBWx9uNIeI
	 pigELYC7/FTmtj0vhmwgsufDo0jFtZcHEMaE3wRJWudJibyrK0lwphV+UX1H9za71gIix
	 OgYnrr3YV7ynl43Ue7LM9CsUL8ny2eWVtdnmh5xRJITeoQ1kkjyjwmBk728uKNFvFBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
	b=rbL4tnsnnsZzlSO1NrkJQiyej+/hXlZKJ9mdnpLeHzF60L/1m20xQrruFTDq5+FLc8kv
	 npcTp5pqR5RcvQnPCz+5+GMFkbgzJF3LiqdAarcIlVVRa4DhF3KgNlYqOPeajSPiEtQ0Q
	 446LF0apvzgpg7m7G+E4O8X0LmDcicdrCKPfsAo+naE40gc67rV+SmqCadouupbJ2s+OK
	 LJJ4PxSLjEpMA5q/HE/FGQRv+rB1PNVdKwQTsW6vRvUwZZEqXJ6jmJFh0f/cZoXiZf2b5
	 l68+qDsAWebRQXTSY5Spr7UR5EpmNWLN6JgR5zHjloukylv8oB8Tit31QOQmdSytgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4IAafOs;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBA7606A681
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 18:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBA7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4IAafOs
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so1752366c88.1
        for <regressions@lists.linux.dev>; Wed, 09 Dec 2026 10:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841888; x=1797446688; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
        b=j4IAafOs/T1caFrY3zGztXef9qPURcO/9wLyOqOISMaCnWLOZ+YudT/obYBoOZ7If1
         jh/0xCl8/oM9wIbYtusTpFwCG5jJJ5z+O6iG9M6UQMLjAYQEmV3MTD4G/X0pWh+H6meH
         CmgKxDUkhzDqF4xLBerkvGXS/6kFxzLhVyIv2Rxn9hIV25CRtZeYigVLGE0Hm/2VMwGf
         4iBwcVL5TkKFm95rg1qf+K2uCJNwSG0o4+z7/vf+k/suyKfA7BWj4On/n2mQfs2rMndW
         k8WWCAudCyd7Vea0q16epNTL332RXsB7MC1frKRGG07ZL/dqCv4dikCuClijzP9ZWS1r
         6jAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841888; x=1797446688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwlWFZW9+PJ85Gm7q123cv/KXzXelA9gLBYI7MYspn8=;
        b=aI1+ouOFXja1NJeU7cgoxEgX9QOUZtilYaY96i1j0Ow0gkBv1Rs0BtdWDJbjkdTJHM
         lj+f/4Y/XHKwYO2yelDNFqUe5nxnKxQCyLD9EhwjV9RD0RT1GoIpLg4AV83mVWKSF84/
         T3mXGPtW7rvuOaYdPVJnBJuRiiI3TyC/fTXuMENgoT2MOUXu5RKLkj+kVg3tiVoIXpST
         4ghe/BGiB4X1Lm2UOLIUlBy+8aIqQwO95AYLuzBUstFqyiugOwX0EF0+7jYDjgAhTfG6
         V+LbqGSfFfZGIAdOe6if25ATiU1bZB2R3lkrKsTJfkM/bqTyd0utkYISxkvaf+pQIfPF
         fqUQ==
X-Forwarded-Encrypted: i=1; AL+hErHXjBUPPp7IESyIaNPOAl9gLLN9EznSh2tdBeOkhyXK+7tk16a29/Z7agLl4bM/MvsXP2XRMlOLwWohUw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/vdYnJi2+f+9f6NrN5JgRH9YTZSO5qK2SI+Qpka1plgUTHfwkq
	hc3c4NTi0hXtrvDULNNe7gH9aaxtgBNhH13vi0/6ZteI08JT33FU6udA
X-Gm-Gg: AZFdTZe8ve8UEv0B15voufibM69MuNbBldl5qkdiHJ+xnSSeA9SVnjWCbroJC+4yvP3
	MArG1cu9BGDQoZfVgEl3ybeqSgsp9HnljkZdg+sc/mxP9vsbmGFv1zYaqZVlUymaslxhnZkF0i2
	28N5zhX/ThY7TZphCaXSSUUJ3FxQ2EIJV3HL8oc3MvHwrVpJ4w9bcRxjfR1ZWzdmRLVym4NqJwv
	ZVLyF2mkvslukJ7c3Ok7ydGakTGBsk+G/KBrJdVNJU6A8NZfutuLNfLDIz/27WKtRY3QmXlA2ni
	9NKQElokYOYzrCudsyDEHR8J/jmPFmBONX2MoA3HB6rcBk6qg2svRzzJPGMyksQYiXdz+GmlURp
	Oa+TG7i4/3jS6rp3VvYdAoQ/mXmG0gpDNIawMgGFK0h/fDVVEh9DcoAvRIUt+V1n93jIgcEKaf3
	lW64JZqJlFLRgu9FNo4+kqjuKIQGDxqMHIjNN7PQdhKnYxf/iI75X1kGUbVXK8o6C+kU/RXcNcT
	3kPhU/y16FoRa9ebUl83EfavELc4Qu45QEAdfswTT2yhJ0IqStaiug+9Fq4lAbS0GKI3OA1x2t/
	CAradGoLZZMnqxVjYWfV1sSRF6ngGoyNc6XWBMBpqTBdAuQS2+sKIuFMa6GIu2mPOGr0+IoQV41
	wam5r7spOL+P2z9tvc4jZzF5Kkp+mhRgwQ/Bi6P17NPsep50dnj7so2dlZD+BGFEkRpU7
X-Received: by 2002:a05:7022:b051:10b0:15c:1679:1cc7 with SMTP id a92af1059eb24-1b5fe8d0278mr3052118c88.37.1796841887671;
        Wed, 09 Dec 2026 10:44:47 -0800 (PST)
Received: from [127.0.1.1] ([2401:4900:8947:c5dc:c4f3:57a9:ca7f:fdd7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm9683838eec.24.2026.12.09.10.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:44:47 -0800 (PST)
From: Radhey Kalra <radheykalra901@gmail.com>
To: Sourav Nayak <nonameblank007@gmail.com>
Cc: Slex <alex22_7@hotmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] platform/x86: hp-wmi: Victus 15-fb0xxx (8A3D) stuck
 at 400 MHz on battery since 7.3
Date: Wed, 09 Dec 2026 18:44:38 +0000
Message-ID: <179684187819.274562.15066015654900694447@gmail.com>
In-Reply-To: <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
References: <GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <15abbd5c-beaa-4b24-9e97-975f3bd5e1b7@leemhuis.info>
 <7b3c1ec7-eff3-4d41-b6ef-aee10d326031@gmail.com>
 <cb7e4987-05c6-448f-98e0-f27e4d0385c1@leemhuis.info>
 <6a3ffdf7-a3af-4662-8709-a8c4d6691844@gmail.com>
 <CAJ5VyXL_ymiDXsBs5kkGQw1A18eV2R+ovv=ecWeC7HUym9N_ig@mail.gmail.com> <GVXPR03MB11525F8A852CF9A81AB02256FB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <1fdde115-4f70-434e-a58c-3e2bf89c1d6b@gmail.com> <GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com>
 <0f7db3db-e52c-456e-a7dc-e4081a590284@gmail.com> <GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com>
 <30d31ffd-02d2-42bf-9551-493f03f26cbd@gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On 12/9/26 11:19 PM, Sourav Nayak wrote:
> Test these with previous patches for resume only and provide a
> Tested-by acknowledgment:

I tested the resume fix on my Victus 15-fb0xxx (8A3D), on AC, with
7.3.8-1-cachyos-bore-lto. I rebuilt hp_wmi with v4 1/2, v4 2/2, the
Oct 25 power-limit patch, the init reorder, and the resume fix. TLP
was absent and power-profiles-daemon was stopped during the test.

I set each profile, suspended to s2idle, and read platform_profile
and EC register 0x95 after wake. I then unloaded and reloaded the
same module and took both readings again.

  Before suspend       After resume         After reload
  performance (0x01)   performance (0x01)   performance (0x01)
  balanced    (0x00)   balanced    (0x00)   balanced    (0x00)
  low-power   (0x03)   low-power   (0x03)   low-power   (0x03)

All three reloads logged "Registered as platform profile handler",
and /sys/firmware/acpi/platform_profile was present each time.
There were no "Failed to restore platform profile" warnings.

Tested-by: Radhey Kalra <radheykalra901@gmail.com>

> I'm still in debate to send resume fix separately or with V5 or with
> power-limit issue, would be happy to hear on this from Hans, Ilpo,
> Radhey or you.

I'd suggest including the resume fix in v5.

> I'm going to add Slex as reported-by and tested-by for resume and
> initialization reorder patch and Radhey as tested-by for
> initialization reorder.

No objection, I'm fine with my Tested-by on the init-reorder patch.

Thanks,
Radhey
