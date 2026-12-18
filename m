Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623780;
	b=vyn/QdVGEMkFPqi9wKe4509k809fL0KvRP3XCEuLTAaS/fpVZl9EuxkFv9+pXuRV/9B7
	 G1eshxGwEx/2E2TURJ1R20kwr98mzqOmC+ZuQUNJ6N6EhZnYtigVvR+UMx8CwISrynkJi
	 7WNe3INlyDCD9qM6YvgCw4AOULXAeh/nosMz0YKDul/avjIVED/Rbb/bqHrMUFEfE2Ugv
	 s/8l3WjLVBDEU6p8ugo7P5nfB/InMpQ5FjrqZ/lvOCXZI1/W7aeB4/7KVRfp/u5ZPx8QR
	 jpyEqyYH2DDBFP5XecD2PS9UsIu/Ry7/b2Bi9b5s0RSJlOt+efmX/W+W4KJzUtE78fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
	b=Kv00GmzSUISIg5amOOBopUrCIXemoLaaJYufi7fy0fV6xqvZY4HQ92mWgWUH3DJlUECU
	 paY8warLPzeQ0KhfSVsXc4I2OAIIovV9uzBiuPj2Nxdd0of4HBBys1PmIW5Udwnx62OjL
	 x/cfnkmxFlkNzoEo2k0qDMp2ueoACVK5g1qOB+IfEtRmIraHZv6iYmaH4b1WLF9LmSWy2
	 TedUwemXE7ly4W47bCV3/gt+TTXoNbnDWyPs/mSTHx3pN1tlNnNSveSK4FeKiTCJfzWo4
	 y+4NOVnHDVEWK5YiqH3axK8+kR7UdfuRjB5AdzGjom1VmnJcbL5kTWv8ZMM3/5SaQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fZsaRUx9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4A6606A33C
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4A6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fZsaRUx9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1652159f8f.0
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623777; x=1798228577; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=fZsaRUx9ZqdUkF/aObo+LtPSDz6ATzE4u+0fzE4DqV6rxLygP+BuGhivgwSw6rc+ID
         KrtXVeLO+KIBIwYhHpkPVM8RAH+H8gxUx9yV9/pOmXLm+E+6m+x3Z1OFezlyZdwwgR02
         yzL5GvD7pOCtSToxPDJR5qvoe7S3luE4ykG2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623777; x=1798228577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=PqElbD/vu0zgVoZF6gcun/UhA5Zd7MNeJeIO7Wck6itYbue6n1HjywexqZjdz6qy8q
         PNwljRN2nvwY7iIjCTL3EF6rUhDVFvSKsb/TBfnwZT6dQieeZbTvs2r+lFBgVPDDRo7z
         IFf9FjYdORir/TJ1REk1ZukYIDt2tBUJmNJt0ISQe9pNJnhrJRuLuRmEJYetDlV4w9OU
         nqLwZgdzdBACBFtMCLBQazgI29T0MPkCUurKhYPc8zXhVKh8Osh1gmLlfVCYAQ4gAolk
         9Ac0HWhV3oHvyP/F7VWM5yh277PUUtOgjzTVuy9YLhHvrPdcBzOUb6iB8zp54szt62FL
         Oe0g==
X-Forwarded-Encrypted: i=1; AL+hErGlIYjnchnCDwRi16mslYxfumoasy7GF1GxbDKRXu77fprx0BoKI14S2b7Mc6sUvddxkslmLhphMT6WLg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEpYfwwOBZi6/qGx8kOQ+d+C/nOYF24FZktOInQU+Q6fT4ZtpD+
	ioHCZynEYJY8cUMtwjKylr6slmZjxfxUniH2shWmc5o3ZhoRqgMjUSG+6DLIHIEzmx0=
X-Gm-Gg: AZFdTZfe+JyPPHdkDY/OWPiuZU8Z2iNBbYviV3z+4Lyi90pw2qLuGdRhs9rRwSeuSP7
	6hCOlZ+y/AIJQNeNdiljc4Sc9s8neqDDmGMm/YaogRufvc82zPZr5R6Ynwa9qnF/NmfgEyFUdxg
	cv75orz/Tsi7cM6KvYTmMgNBUIInRXwpQZs/26fSZV11qHmEqqRnH2IWKTN6Ri3qVbb7u/8z37W
	iwGtyUmh9tQXzvba0Tgp7C2YEArMeJUd1K3E26q/K/t8VWMs5QyPdkOMKK0lRIpwWVX3j1bLbC7
	xtmQafGtGepv3SapzEmIV7SrQ1B80eOacVC/y3DKS1+5Sl2/UqzAnXz9Mz/pVWsBuZinKae6jU0
	62jraw60gmVDla/qIaj4WE04ret8DDnXLUGMpFVlGQe3FMwneGN5ft2OdsL15tiqdxYM2OUw2Kl
	8G0Vahq8Qj3iKj0tQ+47wBrzolLqrd3lvKoMqQmo/Fv2zOLYmQhk5iMhEtIjLTnTjcUz9bWe2h3
	4Kw2QO66+69KJ6Uu+q43eLV925w7/IQhVZUo5Z4ss2cOs8SOfPxWI379mdtlIm7hQeE1gPZ3NRI
	Yv00knmmMLn23cWJ+peyPqnAiAHqaXVf7BhR71Cs722WTDwkMYf36mI8+Vr7m4aJEyjNn3IqQ63
	mi76jrRskBXpszm1mpRsxHmTq4Fq4BlrNURYeXakqQGotTlQNoLbPYr/sAO773gn52CQMOZE1S2
	kB9itCXKVK+RdOdKDj6kRPgINcgV8Ifwfscxhz1wS38SfCuUZNRD4IK6S49GO3og25Dg==
X-Received: by 2002:a5d:5f46:0:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4ec1c92bb09mr12901141f8f.19.1797623777413;
        Fri, 18 Dec 2026 11:56:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-30-28-88.retail.telecomitalia.it. [79.30.28.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm20552433f8f.0.2026.12.18.11.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	coresight@lists.linaro.org,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-pm@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	regressions@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Fri, 18 Dec 2026 20:56:08 +0100
Message-ID: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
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

With this change the ETM driver, when enabled, still binds to the
nodes and its probe does not stall.

Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7.
11 stalls in 20 boots without the patch, 0 in 20 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores with CPU0 in cpu-pd-wait still blocks.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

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

