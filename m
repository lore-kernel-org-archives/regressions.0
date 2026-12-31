Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756004;
	b=PySM5aS18uGIXFTyGSxtR4HLZfie7EgtA6J7DAZ1vaNajy47qx6csJ+ak1YixvFnFVun
	 pakz02NovyPZr/AiXO7PGet9db0SQb1+S8ccdsQVUGJifcpbQdl1oKdLIYs4Pl4Xlb1AY
	 lJ7H1th7fCRy98Q0a2p5NrGzO8DqP5pDuLI2vcurTlkRIz9adTOB6a6Au1EtgbFAUBbwJ
	 d7fCvsyJkzzTO3twxLE+dlQJQnWnvOY31SbGrd8sh7ZUOZVAzr9RrojrIKAu6Ggx/4XXo
	 0p7gkEfQopNAUtyUOe5y26AAa7zM3BB/+DCU5BxX1dHMKW6nSt50+YZoGAn7skKjScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
	b=HLKI6WUj0ipk0s6iUospavzkzBCY7bhPIHc1IpBAiCbQDuL+vQhM8UJKRJ9DKjicE/VE
	 ze25VmPtr2AUxW8crl//UwnhI5NGO6znYh02fA3hTigzl2JVfAzkKNF7idk10+Bl2kan4
	 2VZ6qR5YrTkhmWGNAuaghWZ5GofseFhri2UvZQOFa5moL8W4SlWHnvHoV+wz+K3TqZVu7
	 WRxlabSTpjQzvlrneCORVS0foWJQ86okPwVcPu21lJo47WaUKTJEkbisnm369YX5fjNLq
	 VDtulxMUt759shUiE7fpy99Q2eJmLzBbuzXPTx8EapnNJIZHlZ61V+BznnZu6cCv0Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTbmo1pC;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CEB606A683
	for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gTbmo1pC
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7576cea030fso1960552eaf.1
        for <regressions@lists.linux.dev>; Thu, 31 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756003; x=1799360803; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=gTbmo1pCJTBT24rS+SzLtRibbazy4WLahLTdhJyuyMIldbOAN52sxiGoUWtfUWjZg3
         GJiMUb3laV96MSjODwdt3mZYLrA4rtmkwQzKzfVl0UVbQgs3393mhfvOhrg71bxssna7
         Q2rx/OUFDlkl3HCHDAEPnCZO+bc/5dKsQarl5aAXmKWVjvpBAwcDY4Rw7oQSLXhN31g4
         rtOulHs8Y/cWTa5N1t0dMLVOF4+tTDhXkQgaU15r62q6Ladg1B1JzIxFyMJEkBjUe0Oy
         IwRDzqle67BiNe6BsjTjK1l9gMn9GI58L2PNCgWpZXovwbLbInD+JB9Lz466UOTFtgb9
         yytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756003; x=1799360803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=g7+69ckoMX5WUhAfwSsitFaTcGt67FpZ7CpzzYZUWhqONTu3A/barN0++mWfOoezdQ
         X2DNxOe/cWYXZ59PXj1dnelac1/dQ84Pz2GU29zp59OZYixDPivbMU4K3A8HVNeqCFFe
         3ZU4ctNtzJ7IYvojYGIsX6jgHTvViIQyQk6fabm83Wykju97YvYLN0yALp8TxGa9Uyv/
         6iww3WdTU6MYdmhTCDr5AoH4EL26NXD/WbywgyH4eMhcDDq55tQIb/LPVJIkq3WBq6LF
         M1K9ODUjpja18tNS+sdNnhyjIG4VADEKxguhj//JZeexvbGvCzx4u1mT4Pe60dU66Lak
         6HZg==
X-Forwarded-Encrypted: i=1; AL+hErF8OjMbP5NXBg5UHGKs7um1m9ljbRmnsANRwbZZpk5ggXj7eG+Z/BGcAI948kMkuf7aW3cgks+lj54vzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyElRZTdLMXy71V866VzUcq4FJogj1hSfLR5OtMNlDlnGE1tvE
	bl/FEVWOJBf6ro0rR5BGZnSKTZo1+80jJwd6n1XRNChs6hn7wJm8nPze
X-Gm-Gg: AZFdTZegZZNlyitDx4pff8Uww0wTmBrqhHyv9qYDqhzwdrNZmjBrrss7FTXX4wwEWpO
	hHcTZV1iZbUPux84EryscX74BT4CXTMmTna2K0YcZgHxzsiwbmwfuWBBlMcNThBSGNNQB80Gt5p
	rL/+sjG3rJmOnZ1aPMf0UVtOSnIeZ+Z/ecT3X53SAJCr0eodfFYOOSjTH9h7/2hTpmNRC7yuud8
	fHzvSPp9KRgCET0TtxiNA34jJLNpP8p0UJlT4gXAnQWBU85Am4TaQwsQyg4D3eWwzLN6QCkRrMD
	VlX3ABQwxIZcTKYzWNMZFClfx0JOBdIMnpVjALtxZEz/cpWutTr/uQ/m9GSysvq0chAPWTyN+rp
	upF38yKs5XjsFL7dQfRLxXq/fZhOlVFBt7q3M6+7olCU2yrYA+n6HGdvHBEOR5KsWjzELoEzsaI
	nWf0xr0BcjUxAW3ko5BybKXdrIGBCx7ureaKAF3Gpx4nDEATmZw23JDs1AOyzQwwcBiJ010ZmSC
	cVQaaqXTd0rerFYSuracCAaGpp/DM623W5Mg09aIhFrvng3+w3pdKVljotbcGv2cuQUu9r49t13
	QHiN99wcpcwXDMJTNuddjAbCkoGDlbiDFMqKuGp/7fwpJBjX0run9OZQ94tu6faKWi36Skh3CrK
	eefP+XmzIN+0dvw4KmA==
X-Received: by 2002:a05:6820:201a:b0:725:897d:d877 with SMTP id 006d021491bc7-73ac7113273mr21671544eaf.71.1798756003538;
        Thu, 31 Dec 2026 14:26:43 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm26027079eaf.8.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:42 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 16:26:39 -0600
Message-ID: <20261231222639.161011-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> Huh?? What does this have to do with the bug??????

Nothing, the fix is 2/2. I only reverted this because nothing uses the flag
after that.

> NAK. This will have a user later

I can drop this patch and keep the flag if preferred.

Thanks,
Danish
