Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672879;
	b=VwiuiTbaAHNcONGGEIEiDLneGRfYvSd4g+0Ndsz6f+vpreDrZqCk+U/XXB66Frg5nXjG
	 MiyvN+xTbXXSZuvH/VqzXS2NYwEapcLS74sz08+He5Pkr/XfKkLFP2AlwCL1gTJHgYkjW
	 4YPMVi22exOjYWCoTbGONH2/i1wLN4JauDX/eeVx8p4sVLAW+RATLLyw3kSx2e8Zsjl6j
	 vss6n2k8ujcMDXcG53HCjurwR1OB5eSptm/WeIdlj937BhGvdOv/P4ExL8pxD3pm//hH0
	 8TidMEFIdW5bHiawbC58MxL3vHlxbt18nyKmpUhiOxXfnIPxmjY4EKBDWxT9Ws5pZJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
	b=Rs9KJlyuA4fvDkhVCJRhxwNAvdOyPxuZzjS3AzmVXkSGYO+PbuvnKrIQGLakOhHfDhV9
	 P6qMv/3nXssru9pdHmkjHd0PbMCF5DH8KS8fN/YlHZ+5LXjSDt70fKqVA62a/JVfdaF+J
	 P5Bp1l+PlkkQIENkY7ryBffKM/urE8IrunqTxUltvXMiKnU1vo+MYUlBvlQB9cuhfZ2vo
	 yK1izfHXPoD29HWdEuBU//wCMQYtjsvyZtPhCcogUijDyeJNyzHIAEMLG5P1TUaL6HGQk
	 lBM2jYeScNjTePpz9mvo9/vNgiNztNJ0NA7qlclB1Vt/Kz5Vtlat9JPD/zgDZu9k0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEr0NM9Y;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A97606A31C
	for <regressions@lists.linux.dev>; Mon,  7 Dec 2026 19:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A97606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEr0NM9Y
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1829394f8f.0
        for <regressions@lists.linux.dev>; Mon, 07 Dec 2026 11:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672877; x=1797277677; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
        b=gEr0NM9YdhJytQjZraD0WvsOOhSK5oBS5Hd5jDV1S3VbfpGa8YHGkMAVVQbnxBDkOL
         gucuTWJY6f9SQUEkDWMNHMHak9RbDBUFIQaZTWkVe7m9shvsn1sD2pJo6+fee6i6cKyq
         B1DO8WQyH1eIdLYi52bzXGISBNHCeSx0ltrRgsKoiXrnBFJS+jbuSKhTrzU0NvOHrBOs
         fD8vZJ5Y2O4HND3hqigkQwJTnhRhKvGDNCi9rjpdkktmVZDdlyigeXSVXpbFJzRlko6a
         U+lxEMNe76+VyM5SBlctNMrbnoJyRm9j6DXYqg+iJhn8SW7w529btEd3jxrQWBT9OTD5
         YOpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672877; x=1797277677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R9Z2oSu+unHcEOWECKqMlbu2VHivhX7vHUXo5v14S1Y=;
        b=WXdYsLeK2pcWsYPhp2R6N6q3sh6lrIieCfpoC+hyGYcdY1sdfATm4yDsDB7U6+r+qw
         p4QhlzL7jrhgmZuhUGlgJpTA1UPRWyliE90woUlKMi2im5V5YaclBZutpoE/X8ulbUCU
         4ehe9131ycsi+6xir7DS+t8AXFXBOK41ofUaYLNgApkwZop0xbQ5+B8+Mn6po+GCnOa8
         JTS+QbIq8nU9lkeg7CecBZ12mUloxZgVAjusZJ4/j0Z9+NULSxcihFSW6/ZpB2MyLVDf
         G69UdX2f7VUAsKivqUP1m2+86dWxIbbqIxCYSY5LGfRqUlnMZCypkRsmcvjFoNwQoR1Y
         91Pw==
X-Forwarded-Encrypted: i=1; AL+hErFpSgwMXjtjQKN4l02h3FJah+Inwu3aHJMaAy/NDTgMs1HHx8KWWrv7ngxn73F1YsfWNd1j7eznWHQbIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6yLQDv/N9GDgLWF5LAjJF+ScSAA/ImfxGCA7IV6sCKv6NqTUB
	/ArNqdz7Yvs8Llc4eoAxEZlKrRo28zlJB/SVvUr9KLY0fBrHvRcMoN6n
X-Gm-Gg: AZFdTZcpSFmOe6U9sM6uIfRmDyAuDaoRmo+XADwVKxMgAKwPpqJuSbkhfCy6vxwrVJJ
	Vo/gKu9NkkrB0ZE3edAlQzQkBNxat0rLlXwcHPpz++r9mN0qxEuAxx5L4Q1jrux18715KfpBSQc
	CsF74PrF3f8uLBqjuk87s2kYmkTBtCG2Akq5FUyffMqWDZ1kLfFOJUSLb2TfRoK37HAd/+4afVU
	09zDVEE5LLbh6xwdnqX3IMqFp5GztTA4X8apzTNA4WkHyIfAJnTk9EZ8Ig4tKTtZi4VDk9XE7+p
	vqUmF4D3jxfE1h9+1qShzTUN7q5yWUgQxXuIgd14Dh5vAb3RGz/Vd29jcuk3eo+/E5KGFgC58fX
	/B6EtRUBlEBE6+1I/AVR4oFCO3ayEnAHBzv76A0J/GyWRTFmptp1+Bny8XCsG+4XOvbbhCExc1I
	Ao5CZX3MsKFZC/z6jd5uJFwIcTKr29ippklsiw1jhZPH9sZaO/o0hS56CXWM/Mf7Mz5cghgm1k3
	GdZ4/lzZy5A+NAut1IfHOuIM7bSVMZpVQWHIOPhl/IkdUw/oFif2VapuvzobvhwEZfAHsi+hsAw
	9ZfpEAxbCDa+marv//lNc/iqJ0U/7Ingk3rWDNmcbUUS+ZCB+RM=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr24336337f8f.33.1796672877199;
        Mon, 07 Dec 2026 11:47:57 -0800 (PST)
Received: from localhost ([94.53.77.213])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm32968116f8f.9.2026.12.07.11.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:47:56 -0800 (PST)
Date: Mon, 7 Dec 2026 21:53:18 +0200
From: Catalin Iacob <iacobcatalin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: "Berg, Benjamin" <benjamin.berg@intel.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: Re: [PATCH REGRESSION] wifi: mac80211: also accept RX frames
 reported on channel center frequency
Message-ID: <axcLSo-CXfALstC1@toolbx>
Mail-Followup-To: Ping-Ke Shih <pkshih@realtek.com>, 
	"Berg, Benjamin" <benjamin.berg@intel.com>, 
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "johannes@sipsolutions.net" <johannes@sipsolutions.net>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
References: <20261203-wifi-breakage-7-4-rc1-v1-1-c11ca35ceb89@gmail.com>
 <20fe63dbc68274d02d05c229989f0aa6a2c72b34.camel@intel.com>
 <axHSkgKqLqbhSANJ@toolbx>
 <3c4332c6cffd404e8547f0b7153a2b93@realtek.com>
 <e618dce9c12c58ed3540cf22ec6b921f24d93557.camel@intel.com>
 <56cea3c7ecbf443893b4ba40d0afd6c9@realtek.com>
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
In-Reply-To: <56cea3c7ecbf443893b4ba40d0afd6c9@realtek.com>

On Mon, Dec 07, 2026 at 07:17:31AM +0000, Ping-Ke Shih wrote:
> Berg, Benjamin <benjamin.berg@intel.com> wrote:
> > One would be to just not report the information for data frames. The
> > link_sta will be set and mac80211 just double checks that the
> > information is consistent.
> > 
> > The other could be to simply rewrite it in the driver. That should be
> > pretty easy to do, at least if we know that the frame was not received
> > during some off-channel operation.
> 
> Thanks for the hints, which I sent following a patch [1]. 
> 
> The rtw89 should report frequency of primary channel for all chips,
> and we are preparing new firmware to eliminate the gap. 
> 
> Catalin, could you give it a test?
> 
> [1] https://lore.kernel.org/linux-wireless/20261207071006.45778-1-pkshih@realtek.com/T/#u

Tested it on top of the same wireless tree commit as my patches were
against, with my patches not included of course. It works.

Thanks all for the quick turnaround time. Sorry for reporting it late in
the cycle.

> > 
> > That said, one could relax the check.
> 
> Not sure if other drivers have similar problems... 

For the maintainers, would be nice to get one of the patches in before
7.4 final. I guess the localized driver change makes more sense, maybe
paired with something in the log when the mac80211 check kicks in to
help with future reports if similar issues exist in other drivers.

