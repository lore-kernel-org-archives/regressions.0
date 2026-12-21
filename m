Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875216;
	b=wS3MdS3tDVPj2X3S6rpf/aomsjePTjP4rjRewKQyMCpl8AKE84MmKnLb42j6LtrnIEuv
	 se124gzMnyJGew8PyEek1NPONgSzQlBmBaeiAwqko7fScnmvb6D062X8EVASOKCqjNYtj
	 RgxNzX2xenGn5jDAzWYFgYqh57FI9cjJ97gJ0LhZ2m/UgsNuu/m5sbkBeBrKiDly8ubo5
	 XTXH7VwCmtfJf2w//EWAigH4HNqCVVbAgzIW4bl0Lr2bGuK3q+IHNf0v/UcubWDKoiRLv
	 Jbfbm9xEjB+Jc3yzqCt/1YdYfsQ7g6Y/LCeOF9dAo4GOnWai+KTgVdAeziDsqRPd2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875216;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=;
	b=EpQJY3EcNjoioVc4QHeZtnLZVGZnPhYIj2+QEoYc5KrNsZycabqOjEzWKnojV0FMgHS1
	 /4ad0aFZ2CSN8sEl0P+CWxgJXUyjt786EzmK9lNRmKLuCOjMdQgbV2/T+d7mYLWcz8wjY
	 PgkQjHssdqKz3BtO6QHuLfOv4tQF3B4ekqvGe3eRnSO0RqzmVQ8eDppnEcY++VFPI4oMI
	 faQsHRRrqRT3nUm7H8KeQ97mQoc1WnBnw14P58d9/J++DAihF2Cq7T9g/lgmkb4X/bg2C
	 pMonkNYkau7EjE/fc2sufvwzKH+os0gcQP7Ej3UobW9eJ4LLC3nlHFAnhTl20dQEpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PZFbnRFL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6B5F6074BD2;
	Mon, 21 Dec 2026 17:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B5F6074BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PZFbnRFL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4E712150C;
	Mon, 21 Dec 2026 09:46:52 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F9EB3F86F;
	Mon, 21 Dec 2026 09:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797875215; bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PZFbnRFLEqjfZpYwDsqZnhfnliIRLL6rsaNufbcflTka/d9yFK7SH0pBpMdQTXP/p
	 pQVzmlhLH36ERDNn2G+MZSFEWI/J5l4fWAB98e3DIHOJWiAdBUV2GzzBMdLkC4JrvC
	 Mym3TEqnhOAmwSqtVEqUGRwswlcFn+Z9xSr70V+w=
Date: Mon, 21 Dec 2026 17:46:52 +0000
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
Message-ID: <20261221174652.GT7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
 <20261221161135.GS7232@e132581.arm.com>
 <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>

On Mon, Dec 21, 2026 at 04:24:57PM +0000, Sudeep Holla wrote:

[...]

> Even on OSI mode, I do remember some SoC was trying to handle this
> in coresight even though the platform uses OSI. So I am not 100% sure
> of the above is something well tested and known to work. Happy to hear
> otherwise.

I think you may be referring to Yuanfang's CoreSight series [1].
https://lore.kernel.org/linux-arm-kernel/20251218-cpu_cluster_component_pm-v2-0-2335a6ae62a0@oss.qualcomm.com/

It's a bit ironic that my AMBA patch took an approach similar to
the one we rejected in that thread :)

> Indeed. I am bit confused if the problem is just that the CPUs are in
> deeper idle state here or is it that CPUs are not yet powered up. I assume
> former as the commit mentioned above just allows CPUs to enter idle
> much early now. So, I am confused as why the issue wasn't present before ?

Dario's explanation in another reply makes sense to me.

Just a _hypothesis_ why CPU0 matters in the reported case. If the
hardware requires CPU0 to be the last core to enter idle before the
cluster can be off or clock-gated, and if ETMs locate in the cluster,
this could explain why access the ETM registers is stuck when CPU0
enters deep idle.

> initcall re-ordering will always comeback and bite us 🙁.

Agreed. This is a trade-off at current stage.

Thanks,
Leo
