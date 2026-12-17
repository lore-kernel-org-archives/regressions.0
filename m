Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535418;
	b=xuwbqauhDmjwyKxLJIXk1F3hpZ0C9Y0U28r4fIG6ThyTEjmkTK8RqiWpSytKJ9eDPhKB
	 dsZakGPB26M5bEEQK7U6Cn93LpO1iITm90SsJmmEjJV/nRWcvV4Rd0uc1k8y2zH9ZxDOj
	 dI4Aj5ioMUfcWy/s5Cz1Awjtu7es/qkImg88H4HnS/9sHs4EKpL2/ML4EymH32uA+Muz4
	 GRiLEdRY71TFjnTTekZHl+5cWdhRZy3zNyUGsfOvCA0+Ng1aUL/Iq8WJcchqTfVNAsu58
	 xUHrZOvtCa+M9HE/t69ZD7ikZrJM5XHsWsglGKaQqRG7aEuIo/j7IDuTbMvfvplDx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
	b=4XgEBTiDNOOVzn2kQEwNATJh+Yudo843JdbBrRbZD65xo4FKtxhkWEi3G818pplB868j
	 IY7PtRFOL6pUIFPD7bPJqPXXvMT5FsL9ugfWFbvNO56DBNT99CVS4OzBcWE1lOKUg1NTW
	 UMApJwf7Lw/69XbbKoPEs2zvrtEJ5RbJOpFSCo2AX8OvJQZh6/nmVBl2ALS3UnUyRs9LX
	 YD028Qa2iDNdAFlsqMHIU7GI1kcKwmyTIOLOVGMu+M3un3GJoeoZ4cqC7dD7aZt8wcbg4
	 k9xSaas1Ne2ZPLzzCHBV5JaiFLvwkfhcnzlfOUSX++4EcJ+6QwNAoUIZyzc7k9Xv/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hTNYxKaP;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5093606A32E
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5093606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hTNYxKaP
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1756940eec.1
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 11:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797535417; x=1798140217; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=hTNYxKaPBwC2cBP0ghIyFHf7vZaSkRI8JjAD1f4h/35Myvt/iTHAjCeLJtxmPeYIU0
         HQTgnRM0UXVyqwxIeR5qvccyTP+q5ZfevK5aVvvMrYohJnusM8qoWu3z/x14Ak94HsGh
         dOxdHVydYLpf7jdCSfput6P2/UIeZE9R08pqc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535417; x=1798140217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=JL/a8tFn1MaDg7YK+Q2zvYN4M9OCyAtWDvuJs6loFkEw89HzwXS9h1WaukHIOtPNEN
         Uh7YsSHIqYzgfnAOzI0fDbmvNpdhw5RRZYk5sWhTupMBdMgQse+fuHOe/UKNLjQUHzBi
         3MibAln0Hn5iSdDqb4isEKKuZ5Cp2YfYRrGj6LL7CbD8S6Q7+9oFRBU0Sq4G3+8m+eBV
         6HJVObZM2/O0NjujL//JMgo7piay8wxB1WaFB0QDOtgSgwzRsjuJr2DxEsousznJ6O6j
         53cwKkF6rYIOn/cTx1PQ/+alM/XhbNmIl/f80R6b0UBtuUXhQDUPEEdYQvZr4zROdjyw
         6wiQ==
X-Forwarded-Encrypted: i=1; AL+hErEcnJqWMcTEpWDuNUY3AL/nduuPgEvDlTsy6mASZ2l4XGrDGVaVtuHsdE+EWYXYqieOpJDytiAja9eakA==@lists.linux.dev
X-Gm-Message-State: AB4q+uELfTqrJ7ZZQeBBxiZ9BNKrFXF2YyPLiz739ejEMR91fSusnUGA
	2AtbGKvTuPFg9t1o5ngwzpeYmfzgkzCwAm+Dxh1PILSrp+EHDsD7td6SB0OMmlTUZw==
X-Gm-Gg: AZFdTZcVCbF1JLh6MpTWnp+0f+YIN+zpW7dSyiLoqR0jw73SvqUdJ3EqozoeCqfwLeQ
	pNQtp7cz2KSCi7QHZ/tyw4KeeP6WZIPABf/M7ozp+ihd6D1MYibv7IeQowVqO5Kdcs3tCoOM7U+
	MS0mrYKJvwoJ71XCvGM1Vbj6ox9oGGMZCvNdn4jWIuKOKHKlFD7YVYaGFMljnwpdIfbR2n0skUf
	u540C+nDdIIyk4YQpgXd1QNtROMkVF0IlsMUjcjE5d+FBRo343jNQbtMlpD4Fbam03v9AI2y1Ce
	Htc2r0zgxj/lz1jg1OyR0rpxccwD+r973b1ATUxsV9LOPOWH6rPh1Snd3VqDksrzsuhmCeUu9ZN
	OHufWkhF78HfClS7eNwp+8iaAHte9R8MyckT2Wd+o9RDJt0uC1ThVK24u0cSfgUGf6q7rWBVpDH
	vwXKoxaw5F6JKOhRic9sGh8SWFwOrUZuK025TWx7ZcToU7Hk+TnSXSevx/6z9VHMA0UwiiyGrcE
	WWBE9E38hgm6rs8c50XBe3DsM/gs/wbdu9Z5TUboKLIEw02hZcdtWP8rLbRilGWskqlwO1/6aMV
	GOrnNQ6i4lPianviJed5cIC1CWLT2OfsbHDsf2pQTRp8TQXet75nvZLMguX+PwX0+ld1t8VNueY
	1pGX/kALNfIVk9A==
X-Received: by 2002:a05:7300:a194:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a72668911mr3190995eec.30.1797535416767;
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419c9fa2sm24222410eec.9.2026.12.17.11.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:23:34 -0800
From: Brian Norris <briannorris@chromium.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQ2tl7VYXNDyyKu@google.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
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
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>

On Thu, Dec 17, 2026 at 08:05:43PM +0100, Heikki Krogerus wrote:
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
> 
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> 
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Oh, definitely. It has no justification other than "straightfoward", and
it's obviously wrong about "no functional impact". It's also likely to
induce the very things Rafael is trying to reason about.

OTOH, Rafael also has a point, that it looks like this driver really
does not want to suspend here -- so it should hold a persistent (not
temporary / probe()-scoped) reference. Its state both pre-beec6b0a30da
and post-beec6b0a30da look very fragile.

Brian
