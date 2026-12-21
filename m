Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854400;
	b=196lLC2MiIjtOPHPoFL7i6pTBGebpejJKdSo5VYdLde6zJqD8qbMbnkBEH7m47BWoTKy
	 N85aaUbkiwOVRLr4HNgLqovNNG7WqAdea2TBtv5MJJ7FKemJGymHAvhyYDRe3RuyZJBCm
	 lbEpvhDdb53ep1U/6zlvQz9DwVdZkaeeRpceKRwZvwBZE+zuY8TdqHwCaFtgKrb+Payl2
	 oQbKW1gQjAvmsGvZuMuNJyu8Aqqw28KXTjpr4oGus9LOoGOs+peE1L+ua7NCjDZg+/TZP
	 iLoB/77H8krWRCqNSus/+cTcQCfGm92bo5ejoTWAO+b9ILEIWkzliMF7PYjewC+tLfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854400;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=80e5CyjcClj2MLte6x4cpNu3n/e1u4vbMGb6FwZ+1hM=;
	b=jVSLj4zH9ncUXMDJjXuqh+W0sqTCVspBkA4nNjtYixmZZrtKzodrsNAIEHgmhwLjIY48
	 ifGI2ol0m5Necn5ecj91HVHFhwtARSYk5ODS9V8W2sXsy2eRa9LqqzaPBV/CgsSGBlTZi
	 CzdROmQgeFdfKQa/YsgHWhaWvR+uFE7nfx9yGhWrbnEOPyAeB9jiBj3PD1O0gVfaD4b6E
	 mMin9sAIpzBtEwplba1f7xn58XcTNZ79TlNSCtMnODsTBT2HlLrhmEWeXywOWOPirpgZ1
	 tUoXehBBLm9pLTE00IWtBBQe+sU74HyEt+bKj5N9dDcwTwRBDJ9mT8IcD30EWgTmaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pI1bqOSU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DED7606A31A;
	Mon, 21 Dec 2026 11:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DED7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pI1bqOSU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A113B1576;
	Mon, 21 Dec 2026 03:59:56 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 009FD3F85F;
	Mon, 21 Dec 2026 03:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797854399; bh=VPAsaLP65TrCW0B2F/nUi3X7gdvhJ70T3pfwsPKy1io=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=pI1bqOSUeUpYlu8soOibAxJit2OlAnQLAh2fWZpcbAGfGCXp4Qz6SomRy6uIvnwDh
	 3j21eJt+p10Pm5ZgM4EUQ0w2etFa2vbIr217E5QTWeoSnPXTl64WyR8u/tSCfvlnm2
	 rp7ofgodcvqQ1JGbNwqClzYD4nkFBp6M0eFmhRec=
Date: Mon, 21 Dec 2026 11:59:57 +0000
From: Leo Yan <leo.yan@arm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Message-ID: <20261221115957.GQ7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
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
In-Reply-To: <20261221-new-sage-elephant-bdcd20@sudeepholla>

On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:

[...]

> > The change below uses a CPU hotplug callback to read the ID on that
> > CPU, either at device registration or when the CPU comes online.
> > Could you confirm if it can fix the issue?
> > 
> 
> Well that is still not complete solution as we may need to take care of
> the same in CPU suspend/resume path ?

If the CPU is already online, cpuhp_state_add_instance() runs the
callback on that CPU. If the CPU is idle, it has to wake up to read
the ID. So I don't see how the local read could race with CPU
suspend or resume. Am I missing anything?

> Just disable coresight on this
> platform or don't do power management. Looks like both are mutually
> exclusive features on this platform(either because of h/w or f/w limitations)

It's common to enable both CoreSight and CPU PM.

The ETMv4 driver already reads the ETM registers on the local CPUs.
CoreSight also has callbacks to save and restore context across CPU
suspend and resume.

I think we can keep both features enabled if the AMBA bus driver
also reads the ID on the associated CPU.

Thanks,
Leo
