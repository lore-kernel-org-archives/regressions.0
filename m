Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869499;
	b=p/ro5r7IH1QGu4fIFEekJucPV4uCJD9iYwEQ8alr7vNAbt6x8E9QwEmaeH7Fv6j4apEw
	 jE9Vb0CDVzzPjKVQmhlfFzTtE4W6GqIhoU2NrZh3h/XxhqPfCnoHQ17wnBUPyDdtDIAX1
	 MnhIuZUpzXxbrmok9PeiuVoOgQ7DT1dKdg8jB5dgxI3lOO8S8x8mZvzBKsv4l9tYbkX0e
	 Yilnuo+jH2235Fl2cR5/GK/3Ps3NbpTtjxpulUcedPsoiLi+oUemgb8iE1iSR+mLdK+Es
	 P5fkS7/NWaOITf65wd88OgojuCrBoqKVBLcUiS1c+HSAo30YDRRnas3VTde+BfBkS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869499;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TazQOIyTGMk1B5Xj629SmQMoioh9cNRn9yUm39uLngI=;
	b=vgZeCkhv/Pd91YYPCBxWcVmrF0wLzeNPcKQzfWHfXNLOJy0vFb4gD6dS81Z8KaRCaXKy
	 E1cs0crP5CUDr4eRZ4FioUzm36T+XLitX2CI54ncaa0cJaXzhVAGQ2tUsJYPxly7XIIhd
	 iohVg8cqRh9s0qNc87SjundC4RjWx1XtGgFzGZtfoyhVHkxlmeW1COx1lcreX+JwChHFd
	 XiVx/HXzIckfBfKtZb0BtpvcYJwIQMgDrhf02ORNyqrb91yTmGIL2i42GguSxWbCcIlJM
	 t4HVXqm/g1RXDreETCgDm39UhDV9kV+CKO7Rpfzmef1O3e9rmaPk43l/LfQFMbaIlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WCF+pfua;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B57FA606A338;
	Mon, 21 Dec 2026 16:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WCF+pfua
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2DA0A1576;
	Mon, 21 Dec 2026 08:11:35 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6AA023F86F;
	Mon, 21 Dec 2026 08:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797869497; bh=56ZS35fM/PzKs4J9tMyLVkUQKaVZWqDzJut0KnNHMZc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WCF+pfuapUtLUdL+ytFidEf5vPg6tca3g1vi9bmzTlIjswXgHxA/ukNuyXXrNImXp
	 BtmofsrTS290VvhhPVYSLrNIv3VYcIKawPBUz+iXuSAOUvhWCI103QSH8DBG8WLUft
	 gmTx71Z6NDYvoYpavUGjrmeOt/FcicSjPvocjQZo=
Date: Mon, 21 Dec 2026 16:11:35 +0000
From: Leo Yan <leo.yan@arm.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	coresight@lists.linaro.org, regressions@lists.linux.dev,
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
Message-ID: <20261221161135.GS7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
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
In-Reply-To: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>

On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:

[...]

> > Ideally, it should be just power domain needs to be turned on to read
> > those registers.
> 
> That matches what I see. The ETM nodes of imx8mp.dtsi have no
> power-domains property today.

Commit 9e8dff8e0978 ("pmdomain: core: Allow a non-CPU device in a
CPU PM domain to do power on") allows genpd to wake an idle CPU to
power on a domain it shares with another device. The Linux PSCI
idle driver uses genpd to coordinate CPU idle states only in
OS-initiated (OSI) mode.

For platform-coordinated (PC) mode, the PSCI specification
(DEN0022F.b, section 4.2.3.1) states, "In this mode, the PSCI
implementation is responsible for coordinating power states."

I assume the i.MX8MP uses PSCI PC mode. Its DT describes no PSCI
power domains, so adding the "power-domains" property to the ETM
nodes alone wouldn't allow genpd to wake CPU0 for the ID read.

Given that we're still some way from supporting power domain
control in PSCI PC mode, we could revert commit 65705b18162b
("cpuidle: psci: Move initialization a bit earlier in the boot
sequence"), although this might delay probing on OSI platforms.
Another option is to use subsys_initcall() only when OSI is
enabled and device_initcall() otherwise.

Can we agree on this? I'd also like to hear Ulf's thoughts.

Thanks,
Leo
