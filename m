Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791269;
	b=h929NnglYbTkyYv5SK+ZDd/42re9ZtbI4fAZXKw8aCqJ8e9czvhKLOztMd1mn+hG9CfS
	 1kXou7Llb20ZEs1rOI+2coUNNEjEYQkFw/CJKrgX2FsoiGITIVuaWd2fDzYZ/xUPEylhV
	 B0o1HFCEzfCw0h24tktCXbO8TKQ0tuCoZqKZyn0kyDFeuZNAQ+clidIIQlXq+OfAAl3VV
	 WAaHq61Ha4ALvIfJJvevUe68BPmOf8uBUNGJbaJQGtdsoNRtvG8l9gavFqdVGJN9H7id+
	 xkeP4ehUBDKaOkl3QzUM62BY5cEg4hDqhPW/RX3/VA40VGsbUemS5saBw0QWHECEQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
	b=Tcn9Jg59LiRTT/wdWkcw4xHI7JI3wWf02YLSTBj0D+9ptM1mO3JoAx9+q1Di8r1oQ3WA
	 C20n0Cxh+uVlThOxUmyDUS/1ZTPq0+EVt7vUFMs2lSDvK1V0JNul18eM77w8K6bgrSz++
	 OMwPmRnqz44l0lM62YhfWP1jbuEpoz3nJVC6XM8q5fhHPM38pnUFx9Kksm47nO12SBwEA
	 iErYrMO6wKxNh2yRUnJukA5AWTKUvI4uQdwO7/lg0b9ggV3Bh52IGcxegXUi0l9WP7aj7
	 paTBLjRPHpp48z++5fCjPoBY9BRp54EYfCeqtcENg8vmnNYuNqb4jnC9HJZVvxKUULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQdtq9eE;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD57606A338
	for <regressions@lists.linux.dev>; Wed,  9 Dec 2026 04:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD57606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQdtq9eE
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b035644debso4144591fa.3
        for <regressions@lists.linux.dev>; Tue, 08 Dec 2026 20:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791267; x=1797396067; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
        b=xQdtq9eEp9dS/+MMGURCERjiNeHc4PXgTmYwo6YEuwQnGK83N/Ci2tuz3o+D1kXjyt
         Ln1XetLTh3rTNPw6w7Pd6KzkdcNqdgh6Y/2MhBGOjTNpT+BnG0WV0NrZqrIQeUQg+MkD
         mSusRyJiimM+JdUo/JpkGYMi0yPluqmQd3i55hZIz4RRR7GAUTMfHl9VLnMn2olnmszP
         X57L2H43CvGjAovi0nzM95v3n6RqJAGyz5Ulwb5cNUw2YZyLw94EJj/PXxyoyF7qQsDa
         J3ufI2DCi0gDTmu5Ue/qklerijfJdgFQdfPSLOjiecXnrOl8W+SSfUhyv/vwVnzDwZqh
         ScKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791267; x=1797396067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8ZL+5NAY4A0KOfopRFd5agye/9W5GY/Hz4rbGUdTyU=;
        b=VlhYjp04phSPAfC3ULcGWPrOKAcjQbOZXdNv+Dm9FkTW23xt/KEaGDnjRilHxJy4rM
         MyOmDbaMXyKPj2+xxh5seuF4qsYuev76KltppqhSMtX601FYtIum8GRltBj64r+W3BrK
         zGTqgLfOzZxIyu6yx7NvZ5IcL4HuffBYNc35WkuJowyHjMbfFhX6xd5ztegLmkGs8Olt
         5+If7f+Y+8Jai9yFLyGGACcxapj/qHm8s1BxPl/ElZBUoB2gYk5vtD+tJcwH92UHAptd
         iFHdauuI6PeWCPC005qCiWbUqB2EAP8f7u8ADaZEJUX7WZEdVfwAXthkFw1wcrCs+Rer
         qB5Q==
X-Forwarded-Encrypted: i=1; AL+hErH+CUG6RsyciBXa57toAcUGLHtzVTK9+8u/Tj6+zFKc6tG6YnIiH5BNYNG4wYosxWmeII41/CxlIM06og==@lists.linux.dev
X-Gm-Message-State: AB4q+uE5Q0MSQtXrhH+gcErchDtUPsvsqBkbi8NSf8/KQTm7kKdaZ7vI
	PrT0P+PEitdSL0sBNewg3pQG8mQN8fMc9dSxtL3GVBBrobVlkCa5Lr2g
X-Gm-Gg: AZFdTZe9JHpFxDoLfbySPELm32Pk3kZsGmGBVmuswrRo3I1tSsusLpgi9j/VJ7i7phE
	lUNZDJy+Mnbaix6WvM+zDqxTB7B1+dLAWp62ByXHR9MJDIMjDwSVceoT9VWBR0pSUkUcoGxxqpv
	aiFI7jsbfq/1QT9q5fD/w2xAVV7yDZ0lRTd1sagiFAllUVc3AOU6IvNAoEU5M7wOUabFCW5GE6w
	auZwqsH39WEFulnbXpM0STJsSn9ZQZP8MvEkYwRKcPZdJrtY9nHII/KakrFpP4WelrtQQBSiguE
	0lhQtMym/aywElkP9mo4WcHlzBsKZ6xhoSEPNaOgDMaSahGeVDcUSi7JXVsGvMKTt/nrABW3Wf+
	T4J4hv27EDZRftR815HnAcn1xDBb6/Y2Zsk0nwUHkx9Pxpb2N0wPWxVDecy19qWU3MlUTTKbqpO
	bFgZWRVujyL+nxrfFGEr+6vhOvdn355hRvFZgUGTJO+TXI+Ot+zbnEFJGwnZ+8Dmji/9j/ESQ3o
	9cHMPohEikj3Cs+gJNCfBeX+7M/LFioagPPRiOT1TWUrOWebJK5MB2RgCjB4DNuSCtckHIPziee
	G6UNQ0bAO5QdPDRStCl2ZOE=
X-Received: by 2002:a05:6512:3e08:b0:5c3:9fa1:f6c8 with SMTP id 2adb3069b0e04-5c3b4b346fcmr360193e87.22.1796791266440;
        Tue, 08 Dec 2026 20:41:06 -0800 (PST)
Received: from elende (elende.valinor.li. [2a01:4f9:6a:1c47::2])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45dfb53sm305751e87.47.2026.12.08.20.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:04 -0800 (PST)
Sender: Salvatore Bonaccorso <salvatore.bonaccorso@gmail.com>
Date: Wed, 9 Dec 2026 05:41:03 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Christian P??tzsch <christian.poetzsch@kernkonzept.com>,
	sashal@kernel.org, Augusto Caringi <acaringi@redhat.com>,
	linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org,
	mika.westerberg@linux.intel.com, regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <axjb3ye0OdVKV1MQ@lorien.valinor.li>
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
 <20261207221953.212882-1-acaringi@redhat.com>
 <fba8404d-d967-41b3-8b11-36a6daa0b40b@kernkonzept.com>
 <CAJZ5v0gNZKoACHVHn2C-48fW-iHaSCY7brecgA=m4Z-AoahJdQ@mail.gmail.com>
 <88a0962f-de01-4531-ba1a-859abe13f7eb@kernkonzept.com>
 <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com>

HI Rafael,

On Tue, Dec 08, 2026 at 08:19:43PM +0100, Rafael J. Wysocki (Intel) wrote:
> Hi,
> 
> On Tue, Dec 8, 2026 at 6:11???PM Christian P??tzsch
> <christian.poetzsch@kernkonzept.com> wrote:
> >
> > Hi Rafael,
> >
> > I did all 3 tests. I always booted on battery and connected the dock with power after I logged into gnome.
> > For mainline I used 7.4-rc6. With this kernel I also don't see any problem anymore. Attaching an usb stick
> > on any of the two usb ports worked just fine.
> 
> Thanks for the info and the logs.
> 
> The reason why 6.12.118 works and 6.12.121 fails on this machine is
> related to the sharing of a power resource between power states (_PR0,
> _PR1, _PR2) and wakeup (_PRW) because acpi_power_wakeup_list_init()
> causes the power resources in the wakeup list to be turned off if they
> are not otherwise reference-counted.
> 
> Namely, in 6.12.118 the initial power state of \_SB_.PCI0.XHC_ is
> determined before initializing wakeup and it is D0 because the power
> resource is "on" to start with.  The power resource is then
> reference-counted and when acpi_power_wakeup_list_init() runs, it sees
> that reference and does not turn off the power resource.
> 
> In 6.12.121, the initial power state of \_SB_.PCI0.XHC_ is determined
> after initializing wakeup, so when acpi_power_wakeup_list_init() runs,
> it sees that the power resource is not used (no references to it are
> held) and turns it off.
> 
> In 7.4-rc6 (and the latest 6.18.y AFAICS), the power resource will be
> turned back on when pci_pm_init() runs which doesn't happen in 6.12.y.
> 
> So my recommendation would be to drop
> 
> 5b9a6f177d60 ACPI: PM: Avoid initializing power management for
>                absent devices
>                (upstream b91ad39f29ce, 6.12.121, fixes the one below)
>   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>                (upstream 2f4ddf2bd1ba, 6.12.119)
> 
> from 6.12.y because they in fact depend on the mainline behavior not
> present there.
> 
> Of course, the on -> off -> on changes of the power resource related
> to acpi_power_wakeup_list_init() can be avoided in general, but that
> would require some work which is kind of too late for the end of the
> 7.4 cycle, so I'd rather defer it to the next cycle.
> 
> When this is done, it should be possible to add the wakeup power
> resource list handling adjustment to 6.12.y and restore the two
> commits above to it on top of that.

FWIW, if it is helpful, in Debian there was as well one report for the
6.1.y series: https://bugs.debian.org/1156818 which probably make
sense as the 2f4ddf2bd1ba ("ACPI: scan: Stop calling acpi_bus_init_power()
early") backport landed as well in 6.1.193.

Regards,
Salvatore
