Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961546;
	b=EndcDW/8qKYzYrXptdYK8SAkt56VPLQ+MSkPqFXJqFjt+xou9ox/TM6t9UTPlPanca1/
	 IyYDPMyb9/yJh1n+mD22LvCm8VMG0dxzZWIUV3f0YtLY8l0PLk6KpwgDv2EE75EuRS0sr
	 JKko+iWa4ueoaYT4jqBWfWcqQYO+aIQh67ilYZVUOS574i0NcLANkKgIvi0EvqO8TeP9E
	 MJcEKIoeU6rCbdYTglT/8LvUnqxyD9tNASsMMGCkPZQoyLq1eC2NceiXhG8nWL7qa30dK
	 GavTNgbK9CKzy5cLtCt0CvNayqPdBQq5hm2pfU5N8BDbE+TMgh/vQzVJ0GQA7rzKzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=YdAnE1c836ScFXpXW07Ng+LEHbUJ2RQZId2a97B6JeQ=;
	b=32hH9j+xeHPCOes4dmLD6fSApMFuJ3n6E8R7djQe7MGvsTn7j2zUqOVn7xXjkl6nrQDF
	 +YgypLCPZq/CtamoAg23z8LV4Z409jpj22xfB+mODqlKBgkyiwUdOmb7DxBECTWxob3pb
	 rGxenFLTW1m/S+5GBNvaQk2pd+jjCp5wnKvarL7iu4VUk0W1OSufQEQtgcKl4oLGun/FY
	 E7xBVL3tqVRKO3dp+HPWi8bJQvUb4KgG9fkuoMrHv+aPVZ79iwK4T/AErLTXxA/6lCkHo
	 x28r1Ca6UtXXwFFFHQ30wsa/prE+K6OXa9zSBBa4KyGNg02u3rPXseX3JnxfCu8S0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=CMb2puUw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD6A606A32E
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 03:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD6A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=CMb2puUw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so164130eec.1
        for <regressions@lists.linux.dev>; Thu, 10 Dec 2026 19:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796961544; x=1797566344; darn=lists.linux.dev;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YdAnE1c836ScFXpXW07Ng+LEHbUJ2RQZId2a97B6JeQ=;
        b=CMb2puUw6oRSZtyb1CDkCxgFQ37REn+lVPrcl90ZJ/q3gw98wUmu5VMabpSisFygkZ
         B4C0v2VYh6qk/qZ8uJAGgH913Pp5cuhlbC0+Me6CeOCE+nLmVWde4sophDrrgeWHSGKK
         Y1HBojx5pUF7MNmMHm17O8UXtp35lyUuqE2zoo6b8b9wqW8zvy6rvSCTai+t9oTNMvzq
         gJdCX5l8t58t9UvT1hP0/YoVj8XfSjHotCwySdX3Qd2YfDIj2ZbNlWjK7gkZzL6h1Xx8
         yFLfA86IjfkO023il7pUU9eoNfDRUKxmhELpYvzD8vYdRcqNaI2LpF+dvimZC4LkgnLr
         xkKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961544; x=1797566344;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdAnE1c836ScFXpXW07Ng+LEHbUJ2RQZId2a97B6JeQ=;
        b=pfEnfAXZdcGu+5HPQueLbxoAt86xLCIm2ZqrLki9zmcr6YnI5510yAM3fvlKiCfm0Y
         MeCn2OthAs6P8dP7CztPK18suV6PKXVXAmA4qp6jQBF9J4BQQ2yA2X/OH+3RPY/qF/K1
         T+I6k64kwKATftm7hfPItnwBt4ogf2utGw3ob63+8hHcAyQYRSSmMIT9w89AIgrbDZtW
         yPXgW02EkLkvNoUxSetENAy4VRz0seNgwkpJqA90yHcXPWzjy2mIT61B6h7B3OBJpUkY
         ijqPpRY8oFwO0pNFEq0PaBrqOZbV0X6QG1OkSCPzyy69siiCfrLT1I/6RmPDsJDMDSsf
         pI9w==
X-Gm-Message-State: AB4q+uH12fioBU3Vk2mEXBa6ifdP78iCwJI3TSxZ8yEKUFj4pIUxQD0p
	w9AR1coC7OZObdyyGpzuW20E2cUdZzwiLroM6Bh+PsB1Pu5xLy5rEekbdl1v6qsZjVo=
X-Gm-Gg: AZFdTZct4ZYJkf6hLDYfnTNx4TTRr/hD4ZIBRv4Pw4VQyvlA4zYOkliNNujmgj2GQHa
	KkaPtD/HAFnObOq6FAIud4kOBW1XutANqlVs3y237lMnwW9jRkTBRiBacsiB6D5IiSiLYKeGGAq
	8YnGhSUqlp2WGa9vISXyeOK2MbQNCfjNSnQdDOIg7Du+Nm7z2Z+vKeGDrTh9MHEQKr3Anutfcg2
	InroY2CDlnyJI3v+gpBmvqJc76OFIfEo2F5KZn/D+Vr8UKXdHM74uVgF0hjU8w/Ivg153w3wPZ1
	uJpLemeEryNdf9A7IhMWixV5ybT2oYCcJJOFNhmFIHlH6eUDN8akhC10fchqxEpYx93ogQRAUyl
	ff/+4/XYCBBncWfe9wNABACVDD2pDbNZcdORKCDUmqiYCZl3MZuzE9pyOPnVDoOmdnWj+J5rnYR
	RQkprhhpqw1b/0riS2cPmgVUNd9UFbKotNxyOSsX77k6DCsJOpFBEe5pR3oK5Yk6wyuJy0zLgOD
	f+8REwMOJXm8vEP7rZf51DftlFW8CwwzDPaOTVD41dezLGZMMixvDEXUmuQb999ecoNkcXuCzUC
	H1yXAH1yl7kZIItXN+L9S3o=
X-Received: by 2002:a05:7301:4902:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-389e3680112mr1284277eec.33.1796961544361;
        Thu, 10 Dec 2026 19:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm1285304eec.12.2026.12.10.19.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:59:03 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] mainline/master: (build)Error in
 /tmp/kci/kernel_build/python/syscall-counts-by-pid.py.mypy...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: regressions@lists.linux.dev, broonie@kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 11 Dec 2026 03:59:03 -0000
Message-ID: <179696154328.17893.3151886396219953252@kernelci.org>

Cc from: regression/mainline.yaml

New build issue found on mainline/master:

---
Error in /tmp/kci/kernel_build/python/syscall-counts-by-pid.py.mypy_log (Build:92) [logspec:kbuild,kbuild.other]
---

Log excerpt:
=====================================================
make[3]: *** [Build:92: /tmp/kci/kernel_build/python/syscall-counts-by-pid.py.mypy_log] Error 1

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>
Link: https://lore.kernel.org/all/179696154328.17893.3151886396219953252@kernelci.org/

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:11bb1ba17d9ae1ebbc272ba3fde61ba8d632c598
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
- commit HEAD:  b3b75d4f18c4fe2f2be3cb718095483d46330808

# Builds where the incident occurred:

## defconfig+lab-setup+perf+perf-arm64 on (arm64):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b1b6acb1849c4b872f4c9be

#regzbot introduced: 15e8f9651c2027eaee7a0db01a8a219876f47287..b3b75d4f18c4fe2f2be3cb718095483d46330808
#regzbot link: https://d.kernelci.org/i/maestro:11bb1ba17d9ae1ebbc272ba3fde61ba8d632c598

#kernelci issue maestro:11bb1ba17d9ae1ebbc272ba3fde61ba8d632c598

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
