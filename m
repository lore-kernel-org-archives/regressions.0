Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313697;
	b=SmxgTYKWqKDX1jUlrzSWxkXPUD8fStslnthhwkgaq9b2xuBOOqdm6YgE0ax7yHUZnoBH
	 LYZWmD/gB1yw0ulLbMVJyMMU5xAK6/8+1fsG6/ixK/Nt+Nq8h+CMNN/yRdGBPKlelxQ41
	 Kqb04xAZ7DP66Mzo9YTa25gurD+FpKSn3O03BRIbuLP3MIZGqYMxVuOJfyIjnkruFzKTU
	 V8wJdbI1jX+lsnw6Ru8dK0SG1YgDdJVKWELjYScdO3qs957vuZvrPaK7+nKjwO/1F7kR+
	 lXHz8Rt4ZAj5rLex26Yec0u4zc70SRuTlwaHSL4BBAuFOgdKTmWlyQjLjpx9oRelUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
	b=ZPtGCxnXZrVLu3lOFJq7gzxfamOKAU/kqTi1SqtAGjMli83uIIL1FtjKoOuFnPzkEnks
	 X/jd/SJDbpxnx4gEq2On316+qO1nda7hCP27AXg3hDOpQscp5+7S8v+GQVAl5Cl/3R7VL
	 qu4t+vGCQygJ5A34QymxOvZTN6WK4By1MS5PtKxBxgqPpAJ4OnHx2uCJRGg0fXpXLhWuN
	 mbmQT/RIrATLHPO8MKc8/VSqluXpcIEhhcMUXJWVLpbpOcRTmVYKEA3viT7hKJJ+pOzRs
	 3GezRJRdxVh5HWBQvRX1joP9hNeMKoafPWZPaNwigOyzz1lI8FWsVl7VYMbiloEeQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBIH9m8I;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2558F606A31A
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 19:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2558F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBIH9m8I
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so32996495e9.1
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313696; x=1798918496; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=kBIH9m8IjRbWTo+4XFrHAotiwDP5U2VPoNphF2nlNggwv5ioVWVb8wVversm7qZRra
         l4DgwkghJQ0LbU1ZRimLeZHE6eYsEEl3WJ6ngt/EyPQorCaJ+AxbgOtNxIQbmEglo0+z
         r4lfBMh10AdIUIkqj5j/+28PLVMIbl/BWCkOBerhN/24SWBmZPzbGpBRKf3H0A2eHdRU
         tQ29Yi5XypgCBa1noVTeCQTk/mKaY81kj+eLvOHOUYfW1YIL/Twf3EZ9bkPLo0USKJS1
         bOoAf6XB8T2EeYSYpkwRqYOtnGXZmT5QSIbHrWlFe/yfEpxNhKccSNkCxiCT2YBzKg57
         q3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313696; x=1798918496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=HvcJ4y4Go1czKPMXp+21LhBqSy8ecP9M/9g85XCMjJ+S1WxXASL+XO1s27Hk82dlvi
         6ZU1CXO2hbNOEQUFZ6wENrEhyOjI80UoFcMW8KuA4vY7JuGf0paTZGTCCYmpmdrLg2dT
         C/l+/AdP/qf1FBftssAxZpBc8eIIK/gDRCrmxL3zPcV63azDreW0J0YJX5BqYxKgUVM8
         FBw5PtOXRKBJsrUCbixEAV5Kz7R1AKOSLTq3ML7uMoc6U5tBu/YXYaHbZ4j4CpUZZe9w
         W8mdodK13zQYZ70vNgFN4lYQz7TRaZQCenclIHgpYN6jQ5lpNcZGXmBDJLgbbccZ+tm1
         82oQ==
X-Forwarded-Encrypted: i=1; AL+hErEUUSIg6fUNoag1yVp4TP7Dyan+yGWLZWNoB0CV2KiYHsMMKQjKPUjE7cilhLggzyy74z1as465jXzbdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2QanGZY2ytJvZFdjrAfvB2ldUEDjOAvVEC7CndZ8Ugwu3Qk3r
	Ytg0wtAeutPp5PiRJaDXJytGgKt+YfJQ+Y9Ibd22FA51FUFjX1vJAYX4
X-Gm-Gg: AZFdTZcyjVlNI/Mq6gWkEF/RgyAO4OgeHQWgbPssl8Xm2T7MWadNbQ7KPuG0Kp2/zjl
	NQoOePridOLolaiiEIfebLDSxTXZu9G6+ffhFV6Lx6XdWSzy2PeIUQFnpwIbtljnMWePBc8aUne
	gLAzZ8wxOATfsfINUfm2BzAtYEyyWdodqKqkS+BSDGAA2vkB3xxpIu0toG0+7SJh6meSLZTByqY
	Y4MAXePFmQpK4L/hCBjgkB5eSOHxjpItOZKSgsSiq2GvQFcQmStQHkJrM+/ajIbma5DQgufPA/w
	f9ls+8JjQZEbeBwxZLJrCtNWC1gYGEEyVE6ZrQx/BCBitQ97xP6XoSq9PI6pA+UoZX7MjfocZmm
	hJ5liYIeBwihmSaRPoQeiC5vjY2IK0i3gKUDe3BCsYyNZwS9M6NvPqFL86TapCs61+JmRlHIeJi
	3OfiUyZ554pe5OnGHLR0YzRFQszDMo2eL45RJaJKQNIiWJACXssxcvKXuZy7m4/wAIe6JMvxt8j
	+mHXvbeuxxsi2CwKcJlTxtzR1G5lb/c+Vq3TiFGrkXmg9k8vmI6uRx2iA28uAfgsR4ltsYKdkcq
	Zer5N7oXUzqrXWn8Mi1bhdOXGPAPYmqas6evr6lGNdg9VNm++JJGfWOIy1MKch9sBZZZ1OWVW8/
	NN24V7WrEekFjSfW1eQvt85YErNNhPIthSHgrex5wKsXv1Twh5tyh6MUsLHlJYU4mKi956N6VSC
	X3CwBcmpZhZ9fK3wAlgw+UDt6t8Jj7NR+apk2tFZ08jSa1sIbkhRKw3ICzUQ==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr256262875e9.35.1798313695313;
        Sat, 26 Dec 2026 11:34:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b07e-9101-0540-8037-8ace-488e.310.pool.telefonica.de. [2a02:3100:b07e:9101:540:8037:8ace:488e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm537654155e9.15.2026.12.26.11.34.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 11:34:54 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Artem Martus <artemmartus2012@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 20:34:44 +0100
Message-Id: <20261226193444.71138-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

Both do on a Raspberry Pi 500+ (D0, revision 0x00e04190), which fails
the same way:

  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0"                  no boot
  the same, with os_check=0 in config.txt                        boots
  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712"  boots

All three use bcm2712-d-rpi-5-b.dtb and the kernel from v7.4-rc3.
Mainline has no dtb for the Pi 500+ yet.

With os_check=0 alone, the RTC is missing on v7.4. The RTC is only
registered for "brcm,bcm2712".
Mainline fixed this in e5406ee19475, but linux-7.4.y does not have it yet.
With the fallback, the RTC works.

Thanks,
Karl
