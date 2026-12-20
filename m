Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780946;
	b=LDUUUK/XtNDE+A4VrpycW0tRBmO43yajjAqXSE/nXrllbSwSGd19mvFCSTK+lvX5bKJ7
	 +8YeacuLe+7Soj7IgUh0x3bx3DJJOfWVZfzgbH5931QcoR7yF61qnno03HL0QGloCEcYG
	 qFCeDm7mtT6JvrgFPa6uIJLwuADpVxfTyYpdBAXuIaC1Hxm2M6QbkttC8reTGuXlcNY64
	 xxxNPPvmV5JjOzGxnyrDQ7u6RYoINAxj15u7SI8T+QbJEBTP64E1Vx9QrJ2420AgUSTjc
	 rXwE97+2d6/QRGC75Cu2/7kTVJspmso+hBx2jFuHP0Iyy8O+2+UnZ7SHynrnkvOFPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
	b=Urra6ijc0bxsPguyddsjwgNeBrgGkBDBK44hX4ZD/8nZxerH8dUQXzIrKT7DbAp3NnpW
	 8xL2UyIzwFPeXXAXdEogQMR3louXDyO4/S7aexBTqjXuYdItQrtQsO3xsfSOwNqHjlcvB
	 DkqjAQl7WGbCZKq9wX4v6SU1RnM+b1Mq+J7mSTbq975pGH2tIh2fwML3QxL9eDHz0t4jH
	 tc3+eiee4oTnJ4/tQNtYFyXfcksvs89J2ZLeUhvb9YEjRePw60IhYTn3XF6kQctQ1r7Jg
	 jdFXFEkv1fK9ScL8mN4SfeDiEsrhhVF5Wgagc1bZYuTgObUHDrYF/7J5I9lK60TMqTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq0PLF8r;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB7E606A31A
	for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 15:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq0PLF8r
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1280925e9.1
        for <regressions@lists.linux.dev>; Sun, 20 Dec 2026 07:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780945; x=1798385745; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
        b=yq0PLF8rK5Ia+TohgucBEfb6hwbMICzs1Ch1v32rHoCN/3ATqTzf83/0TJqFT9QHPj
         8qB6XT7lisy/2iclLV1PH7+t3r30eWRAzjQSYcenV4p0cwqfbYr11/A88xGeHBTCT6ea
         U+F/GnWOa1ZD+yI0TI3GMDpDjCHWrLtN8iQctlR4TMcVqNCHWu7cEqZh8ZEWcZ0ww4qV
         V1iPw9pXk8oGjU2tipl468i/tjVg89/RlBa3H0+TC4itaUbaGpyKLn9RJBFxGF3N5VJ3
         0kTC02K47i/KpQuJj7W6czp5b3l9G10ERX19r7AooSgmL2a6ALVHfqlAD7eDg2O2AoN5
         +1jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780945; x=1798385745;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
        b=1x0wCrGSOy6D8Biq8gNVu4SdHjAy16+8jf46QjnBp6v0Tbwe8NM5Ly6IYhYQSPVcPE
         n0zKcyXkFGiQ5GoFJLm8JcaHDN2inll23EGEnKoO6shXnZKmeTZY3L873AkcY2TW9BZn
         OBwz6ZheprY2Zl1QIWNgs0Vm2OT1FcQLxK6RYNBmnG1PitVr1izZNKTOG88veR7gFhSS
         X3K2TLmIpBTOPO193A8c+C45Ryc/WjCWRTN7AluNzSANlz6P+6iQnt9MZWs4BCrQdkYR
         DzK15I6RMQ3znTZju6o1QF/3x1/R7DEEkkLUX0qgztGG6t9ZJYcK/slWcu+qtB9M67GX
         b2AA==
X-Forwarded-Encrypted: i=1; AL+hErG+n/RG+ep56wV848qJB9JkPD9dYjGZCqtmNhjsmSJEUwBbU6BkWpGgZbEfTZ9Q1paeNoohBwV5dEaszA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGwMaRqRZd4GYPZ+V6myZxLoMY4BH4YwtI4w6/5nzrO7dQyCw4q
	Guk8W51ZQNdapngz758MI8zq0pCbzEa1Ye2EhL3D5hsBmBowyBbmR7HJ
X-Gm-Gg: AZFdTZeD3e7e7aXngzBMsqiSoERkto1h5EjOrSncTU2VG/XZHhdMB/Hd3Ua++qJ0m4w
	lBu1VERI5ZOX2hzK6JP3ugBoQ8lvomf3gTaDZ7hMEklKGNqMzt1mh9eCtP3hemofnB0sBuQdZV8
	oejFYvzDMlHjUkBVCdFEG4NUSOutQw/aVmsmJOiQVjRZLbtfPHeFNxkhWA6JrNltBVOWtC310jZ
	gq1IcN32Wb1Wx46AgeKhDtOrs7f1p47n8gRIU93u7HmRylwfjfBMtVIRj3S7EVgvkvZqZqZqyh9
	HH8+hhGj91eI5u9IUSZWPEiPx/SuMdNvyj1yY76DqSfBS6WdrCol0TOzKzypj6NMsdii0YrWHeU
	2i0/7KFFxDaACxMnWs7TzqrcT+BH1AN5z3vn1HkjTmn6YOmRRD25CadnUBFeEefT+rTCqO/Bzqm
	YnrVuJV8Mdudifj5HkaTr+7czhSlMVmAVNdFq/ZFA66WLRM2UiY0GUWz2bPn5FgpJkiZBnmnfGL
	N7CnWeWYU+1SVeCid6R8G5OkXSBferqMkkqhziZU0LzeDe3g70lgz6gQVhEYVrf76Zm4DOT8ERA
	u1T3353bg3WKVJ/XhRaABlXTz0sFnxppwGR7C91DWOmpqQYUW+ty46TkYu84KPJGw+tLoHmz5y4
	XP3kzbg==
X-Received: by 2002:a05:600d:e:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdb2e499dbmr62122395e9.2.1797780944747;
        Sun, 20 Dec 2026 07:35:44 -0800 (PST)
Received: from foxbook (bfe59.neoplus.adsl.tpnet.pl. [83.28.42.59])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm129789515e9.3.2026.12.20.07.35.43
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 07:35:44 -0800 (PST)
Date: Sun, 20 Dec 2026 16:35:47 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Hee-Suk Kim <hskim@dilluti0n.com>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 superm1@kernel.org, gregkh@linuxfoundation.org, philipp.plocke@delta4.net,
 Niklas Neronin <niklas.neronin@linux.intel.com>,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261220163547.08d231d6.michal.pecio@gmail.com>
In-Reply-To: <87pkuwoub4.fsf@dilluti0n.com>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<87pkuwoub4.fsf@dilluti0n.com>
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

On Mon, 21 Dec 2026 00:17:35 +0900, Hee-Suk Kim wrote:
> Adding to this, ASUS TUF B450M-PLUS (BIOS 4622, Athlon 3000G, xHCI
> [1022:43d5] and [1022:15e5]) also has a similar freeze. Details:
> 
>     https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/
> 
> If a reworked version of the original change comes up, please Cc me --
> happy to test it on this board.

Hi,

You could try Mario's patch to disable SMIs before setting OS-owned.
The patch applies on top of the original "OS ownership" commit:
https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/

AFAIK nobody affected by boot hangs has tried it yet.

Regards,
Michal
