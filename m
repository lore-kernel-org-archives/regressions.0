Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857865;
	b=mIKWtgaTinyshonR/Rg0kHNORHK1FZMU6bRUzZWf47N28sVBi+enVKP0GgVFpg65E8UA
	 Yr8ezejhBiyetBQr9qQBlF0KYxLW2p5nzmNcO687cv/8AroZrLrywacOzM6PIqlpbZqZu
	 B2szd4lOTqwcPk+VGaO3/LwtE+P+AZO+1vyl54D43f6WDGujrwGyFgdtwV+zywjRlEeBh
	 Nh2wo0ZCl3bW2OBKLv8IgUKTL83aCDejFpNYPqMlkRoe/7vSpHEfAJFcFUbY9khJgvLlY
	 KSACipqoUUbnsTHIGnkZZjYHug7ny5pr33tWx8AlOYQayAJ4ws2y6a3C/Ck3xLV2z0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857865;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=xt5dqmAipXqBqrMvY2wTYHZq0E1xHrvGKBVQAmaWyI8=;
	b=Q3WEKgnS6p3U7eBWSbGAJAPCawwAfKC2nmjuAe2VHtMyTglzDMGti3Kk5AHWQ6hrobtR
	 8kyBuR8G17efFlpS+5r3dE3oUjrrTyvdB4mR468+bawGSDNlTXJzJu5lP1eMEp4DvnIeC
	 cacePuOt1FoLxRSVvlvK969PPrZjiG/QTxKZWfy0llCn9bGmZz5l8hS04IYQ3uF8G23Xc
	 b7Z1FvyiTO7bpL4EoRGesFN8VYizT8EZBPz+lN8q0JByRLum8dQFiuaRsIuETyNjmivUW
	 SHDaj+4A7lNHL8YecW/IlcbmCnQGgcgClM9Ppu5Nk9QsA9gY6Z3EncXJ42kj4ag42EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=224QfrAt;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D521606A683
	for <regressions@lists.linux.dev>; Sat,  2 Jan 2027 02:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D521606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=224QfrAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798857861; bh=nuy959k+cGhkzvaPuOSY1vfPW88IvlDlAxM8Xpb645w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=224QfrAtdgfrMm0m9sXjCsO70RxgVd48KJK24BIlfEnbuRuVejbvkHjuKj9LXwYNS
	 lKZUjCXMExMrAYYg2fj6g64W/yvrdgSHXiJKzhw+8r+erHWoLeMT2oleUrhHKR7B02
	 KoWumhV7Wh73L8cdCyKh2B+1E5EWLY4tewpKajPqNnUlxvl6r7ZS+zbtsVEcoTn+A2
	 Z0Qifj0G2kjtHk+FxQILiAvbmkDMVf/S83FS+Zov/V0oZNLukEtcXS7tlOS5uaCxzk
	 9nvkEiVJerOJ91OM0fmtd0BZLWBmsF8k7fdUFXap8Wy9qOTjLi2RvBd40F7Yt1rX92
	 QGzSIpuh/TQ8g==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 190F4519; Fri,  1 Jan 2027 20:44:21 -0600 (CST)
Date: Fri, 1 Jan 2027 20:44:20 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org, apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Message-ID: <azhkhN1K9lxKNysL@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
 <20261231222045.157917-1-danishkhateeb03@gmail.com>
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
In-Reply-To: <20261231222045.157917-1-danishkhateeb03@gmail.com>

On Thu, Dec 31, 2026 at 04:20:45PM -0600, Danish Khateeb wrote:
> On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> > I'm curious, what is the goal of this mapping?  Is there a reason why it
> > can't use a different uid than 0 for the nested mapping out uid?
> 
> It's only there to mount devpts, which needed uid 0 mapped before v4.9.

Did you say 4.9?  As in v4.9, Oct 6 2016?  Is that actually the latest
kernel under which bwrap needs to map uid 0?

> bwrap --dev still works here without it, so no new API is needed. That uid 0
> is just the user's own uid on the host, not host root.
> 
> Existing bwrap versions still do this, so the revert is needed either way.

But this will only be a problem for bwrap being executed in a domain which
denies cap_setfcap, like xdm_t.  (right?)  Now the point of cap_setfcap is
to prevent you writing file capabilities.  That's all it gates.  And if you
map host uid 0 into a new user namespace, where you get cap_setfcap, then
you regain that capability.

If mapping host uid 0 without cap_setfcap really were needed, then we
would unfortunately need to use a more invasive version of Josef Backi's
patch series that included
     711bc24f1d: userns: don't let setns() lend CAP_SETFCAP

-serge
