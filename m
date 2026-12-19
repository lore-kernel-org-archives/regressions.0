Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666673;
	b=xC6kZ5b+AdCyA3DfNxAcywEh26qqTceGautMxQRvaf7wDdNBGZzwEjo/YRJDt0/LQHLs
	 lNUcVPJLLU+b32eYkENWdRfCtcFmZoQi9luoSoMj+8RbYp4FczgVNiruScMX1nu9i2ktW
	 qKOGkCU5Dk2nAFK0jhPrJqYuhK8T3iC+UwPcjzO6zfxei610EZmp2egugVDzYQCr1eUIl
	 poto8S/F8NCA03Hma6lwbPW5eFEzozQCDY6PRQ16NsNuNMU9eq1SY0KZUtrp4CKQsu/p3
	 DyPUz91HfvzIM9Fvr4gU1JzRDnt58P/h/Pz+EoS1KnWfxRPE5XQ9GPpmYN5zkjAnWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
	b=oyUIPnyjvNcRBtmC8oUS8f1rXmpC8d2O04Za/SRZb1xyGvWiYHio/wVCeppU8FHLasTC
	 bHeBzV7IU2LtsnTmxACdN9p+b/49OFV5njeKwDKeiA8vZOqA2fTTO0362GjeNXO3nhca1
	 RibjGmcohQwOwOKRlokDnL64JC0zc3CXOwHI8hmkUYeptoiCQnJfHy0ayQYIb2Up+kCkN
	 v5OVqBa5IpJF6CDEgxSKW3zViOO6Bcww8q9SSHmSniOXtTpWs//HOAto8M/yS7p04NWce
	 lc6NyhjwsjK9CsBdLiLwEQuboGCXib3ToDA5WR4/8uHv6ojf6w5v/SuF8fFRqFRlWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MRpG+YQc;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D587606A331
	for <regressions@lists.linux.dev>; Sat, 19 Dec 2026 07:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D587606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MRpG+YQc
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so962977f8f.3
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666671; x=1798271471; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=MRpG+YQcuZ7otP8LX/DvG1fBevgdEsYkHOo67UnwcrQ+YZo3cBe7A0+Kgc5O+oIAPt
         Nk8i+6P/i9hnDLP6NPcPNFIOT84SWR8Fe3OpmZEa9IP9gbyj64nfU0hGnqH4twIdkLsp
         WO9h+Ymtal6F+KdzsGFFRj9dp9/rOK0Pk78pQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666671; x=1798271471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=Pqla9OYriLOuuMihMLhrWpjmVCN5Oe5IyBeMLzqyv37jygxKxilx7CXc0UwLeh+GNL
         OJbmj4Lb8OhXj7gSQTt9wc4eYIMkJUe1AVlhEo5PFWlroN9dUblVaqhN0WWkbTumQzwb
         1fxBZMn6NQhdT06tDDqfbYeMjy5yvYTnYTqBH04g0Wj3NX9c7eHsoLZLEEzm1pX+F9e0
         9FK/XqufVDjQ+TbAkJUEXBv8zXeOA8VB8DcNyh1qITGy6Q2g0UlGaKteRBqe66Hv2gYE
         cQo32rV38LtQRoXf/+yefIryhmPD0KN6LxTCJ7OU/HvQAHpCPb1kyGWVK1JihdythNs0
         8gfg==
X-Forwarded-Encrypted: i=1; AL+hErEW55g9titUgnLWWj7P1g6QUOTLaqI4m4DSe4SyfdYDsIg91y2DKFw3XHYnU+jC5oLrjYRxwH6RxOuUog==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0QgkzmWhz38ij3XU11NeDIX6drw2q63lL/zC4PzIVNTRa6kyl
	/g/2Af3GLN54IdG9ai1isO2fJra7LhUBjPz7sEqt5Oa+HcELn216eC36nlMRZ0CjGRA=
X-Gm-Gg: AZFdTZdcqJKU9ijxzmqZCZF0JNg+aDl1MQ7i02IxcQ5EZIfKuW/nSXjLPy6BDtuTWF2
	Guh+z9eqdgCVUay/s5GYuKR+3A87dHeuv05QlNhWmEOCT6EU0wuZ+WF/Xvaou/un50v1HS5lyfc
	EJGYO/QHkB8ad6z0RC4RoTAH9bFuCsMzinxDOYwJjr8ESz/2McJG2x7Yqic314DHuZrH7fE6oEV
	Cq2q2ZgkzqwNMYmPsuq1wWC3MBojpwwq3fVdhVtlTiFQsuObVqSzDaIH4xfNOShUFVzoI4jGsBY
	xaSCkDLCMXjvM59EvqVo2Lp2JXDxH+zq1lvA3vyp50JWxruca0/fW1ptUHKYi1xVu4G/wA+TiE7
	PnWaIDXiuWaor+/He755vd1H7XuqmYHDdggilL3EfaF0m0i5eF3+ru3hjGVP167SOd3+0cYUi60
	XlZPkF/9y9ivtWZbPEEWkJrMrPh24ysTcicyp7a9QWo1y4Lmr6IAOPV+v82DxXOjaWukUtwV8bN
	wfSV8L4ki3642XmGfbvA/wLUeWZ4wj9iU82LFMKvAnGH7avMA+mYKVTrNVC2s9tLn5oMkmLFPhU
	sABTEpo1R1eR90Wx+JzgHXLaXN6P47jgLxFJS+fXVAXklAAJwNrjAiFbSEYG2V1MCa/30QX152Q
	8I4fPidyRKwcdZJeJiiHfiRw8wIetgX1A8g9PnSA/XJwPUXPVwbyAFIlT28cH0rovVLEiPi/Cl5
	Kj0oP5gSzY8t8smKImKUDooVF+A6Oiqj2tCgBIyN1N7aeF5/IIFGh7iLmnaf6lRjJcw9eAV1c=
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr1088134f8f.46.1797666671161;
        Fri, 18 Dec 2026 23:51:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm2245301f8f.42.2026.12.18.23.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:51:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org,
	Mike Leach <mike.leach@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Sat, 19 Dec 2026 08:50:48 +0100
Message-ID: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

The ETM driver, when enabled, still binds to the nodes.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7
and the ETM driver built in. 29 stalls in 50 boots without the patch,
0 in 200 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores from CPU1 with CPU0 in cpu-pd-wait still
blocks. The probe of the ETM driver does such reads for etm1. It did
not stall in the boots above, where it runs right after the probe of
etm0.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

Changes in v2:
- Add the Fixes tag.
- Drop the statement that the probe of the ETM driver does not stall
  and report the tests done on it.

 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0

