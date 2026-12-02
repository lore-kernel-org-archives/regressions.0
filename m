Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217168;
	b=4KMCRmGTkWefvVxm9dkbxzT5is8MlIG36eb1mtgXLgKBmd2RYpXFUWq3VRySRHbdoZfn
	 gcMDeE3gfcu/43rMNTbO3DqpqRXAB+ih3Enxtfj5IZ1cb2kRC42qlLpS5anGu1HCcU6Dl
	 3HdfS0pXPZKi3xLQAes4jX0L/hQ6+4dqQ82nnNmO2MqUoCHsWtfi7c5J3GNC+s+IP6gAk
	 ZEX8MmBmkA65FQ8+Hhpymj8yBj0yyAQ0vRnlj0kMgyApEOHPGT5sakdlpB4T/OUNqOMeT
	 ndg30zjNc/DB6NK6ynUJTWhPlX4QXa4SpdWH49/TGM10UTEc6VqYhJ66RyirdhxHlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
	b=ayjhN1n+c1yaFPpu4rWB6D412pKdziFLSkye0O+Wtnh3iToCcfMvGir3wM1yBLKXyA3b
	 sbvBR3dKDLwzZPEvMhFSCOGmakHmcf3c8cfdumgvIF93CxhyK2I5FCaDxxDrz3bt2FnR0
	 0eAHY9BBLRAMpq1CQBBTVGNuKpT16IpcBS4PGroxsiYoSwRA9Jl5FFyOgD7gFIrRU6SF1
	 G31yrTI1eduFe5pzI6cGZPpkBEgbXere2YULoCoNzTYCMGVwvXtQirzUPnRcZ0+Nr0O62
	 bSOaPex3zSRM2ReaIupr27ek5xzNCePljRuG5Sr/8T5bcG60X/7PbkUqKc3PExZ4BhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YfRu9T1z;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8124606A323
	for <regressions@lists.linux.dev>; Wed,  2 Dec 2026 13:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8124606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YfRu9T1z
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9496473b511so1537063885a.0
        for <regressions@lists.linux.dev>; Wed, 02 Dec 2026 05:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796217167; x=1796821967; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
        b=YfRu9T1zH5YYPywDSAqqV8Dp9WX6/QxYjzPRzL9o58s4sPVN5uNYDZkl66Uzfe+nDP
         NT3mRIQdH9FaAzXIbIQ4Notjhn3UaQ2vRVlJjmfIgIepgJ2RvzmlebuB2xsJ0YQ/9zyu
         KWBsVOycBVV2/bFOelupnyaffjNCxihEuQAZiwETvlPtmkCv/ilCP/svPZ09ZvySsjwT
         RwsHiZUD5gSCmrOefO+c9nrqbQkFtZ3eorPlRxyC0IZ69nIUXxc299+hqe7en+cg4FSG
         0W573ewFVLclgs3yYR2RgYK0W9Ujp4LABtoFGS1UbfbzBNSpAjCKFbR9Ji3xr3rgbSoE
         rTSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217167; x=1796821967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
        b=Gz2iisOLEbWdQ6thUOpGDJsaD9Xr081p6iCz8o350zAEABOtYo+qPcvrZMhb1BDsiM
         nuin9ED0535knalj+jPZSHcrzGJ0ADtwFqaNcYTCOLVM3VxIWdKaEje6PGwpiln6HYPS
         ocLWIeLVBAEwv7JXdyqJfnu/yvKk8pDcYLMQK2l7iTPpYFOg3cN1RXJmkYDZYDCb5RN5
         J/whlYxCmuouFqggC+M2/Ai4EREAj3CFY1TzJ2kNgEAyrB+eyXlDTP1v/plhSVE7grk8
         5Uyrz9GKVBde/N2RyGrNcPhEvsJDPGL8/0+QDhWHsdZkIqbiT/8xc4kqgthkN7uWipIV
         dQiw==
X-Forwarded-Encrypted: i=1; AL+hErHZx/y8eDYI1PPGIwaLVYi88yGe0TdPRBPnohlznMMEEjF07fACZ22z0wKihuYR9rFbq9wmkInyT7qs8g==@lists.linux.dev
X-Gm-Message-State: APuU4Z89/sE8QVuG9ShS72nwkbsQzQ2W7D5NSTg9pbj4E27Jj6naJ/ii
	X1rAx3c9NDQ/6I5isAu9HQ2K0FW5FEXPJ3216o6NxLtg8p9Ahf+mv0Nci+X9wuuEx5o=
X-Gm-Gg: AZFdTZe2yjYAuOWl86JF40Y/dtvDr63YYvigyvOLem2K067gso6JkbVjGXIbVGW1WnE
	0eS9a6Q+5evqkIkkJGvg6DFik/dKqpIbSr2f2gsXZ4n3bB8pe0FkBEm9ZcLESEBn4lkjUEQZDjJ
	IjtaMLLzlfInW89kvA7ZwaHdzLBtU+r1XiFx0isQY1hgbAeQvV2A6g7n/L5+FmjBHhdBMHYeB0z
	S5MZuM7KNRMOmobHmImpcSJ/J4rJGcSgGqnY6BELeEQXNglsQ9dYDi8n1a2Q+PzG2yfTLYHOJdw
	htkJHAbItdv9EZjseoilZeXtUScyDxQaUERoVww0C9DVUGJE+BWnXEXchbKqQPL3mphrq07kxNM
	0p5er9rnAlXYIn3AWum6q4+wzJWmXg/dMmm2LL+Aw71UfzewBSePS44e6m/ZlohbiZ7G7w9nG4f
	hLzT0ir0TOrbXygABg8jWbI0Hb8Wg4X3WkYPC3mZYN1LlCZeQCj75jwbgIt+SEjjF+TuVzSOD7Q
	i4R186XDQtlNDG+squ25hrIASmpNgQ593Pdsf6RXqhBvPnud/Y2acv17LAVZcuHfximaapiJsZo
	qGrQsA==
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6992834485a.3.1796217166542;
        Wed, 02 Dec 2026 05:12:46 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949c555faf9sm2986484285a.0.2026.12.02.05.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:12:46 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Burke Cates <burke.cates@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Wed,  2 Dec 2026 08:12:30 -0500
Message-ID: <20261202131230.26167-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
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

On Tue, 1 Dec 2026 12:18:17 +0100, Thorsten Leemhuis wrote:
> Given that we are close to -rc6 (which is where Linus wants all known
> regressions to be fixed), I'm considering to ask Linus to pull this
> straight from the list.
>
> Dave, Sima: Or do you want to pick this up for this weeks -fixes pull?

Another data point for taking this in -rc6: this regression also hits
organically on mainline-supported X1E80100 (Dell XPS 13 9345, external
USB-C DisplayPort monitor) running v7.4-rc5 with unmodified
drivers/gpu/drm/msm (the only local patches are board DTS additions for
audio, camera, and thermal zones).

When the external DP attach fails to enable ctrl_link (-16) during
.atomic_enable() and the connector is then turned off, the unguarded
msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
synchronous external abort and the machine resets seconds later:

  [   21.612656] disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  [   21.612665] WARNING: drivers/clk/qcom/clk-branch.c:87 at clk_branch_toggle+0x180/0x1a4, CPU#5: tyler/1463
  [   21.612999] Failed to enable clk 'ctrl_link': -16
  [   21.613001] [drm:msm_dp_ctrl_enable_mainlink_clocks [msm]] *ERROR* Unable to start link clocks. ret=-16
  [   21.613013] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-16)
  [   21.613024] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* DP display prepare failed, rc=-16
  [   22.134699] Internal error: synchronous external abort: 0000000096001610 [#1]  SMP
  [   22.134828] CPU: 5 UID: 1001 PID: 1463 Comm: tyler Tainted: G   M    W           7.4.0-rc5-1.1-aarch64-ARTIX #1 PREEMPT(full)
  [   22.134832] Hardware name: Dell Inc. XPS 13 9345/0W8JXV, BIOS 2.15.0 08/31/2026
  [   22.134836] pc : msm_dp_ctrl_off_link+0x4c/0xa8 [msm]
  [   22.134853] lr : msm_dp_ctrl_off_link+0x44/0xa8 [msm]
  [   22.134888] Call trace:
  [   22.134889]  msm_dp_ctrl_off_link+0x4c/0xa8 [msm] (P)
  [   22.134901]  msm_dp_display_atomic_post_disable+0x64/0x190 [msm]
  [   22.134911]  msm_dp_bridge_atomic_post_disable+0x18/0x40 [msm]
  [   22.134921]  drm_atomic_bridge_chain_post_disable+0x88/0x260 [drm]
  [   22.134934]  drm_atomic_helper_commit_encoder_bridge_post_disable+0xf8/0x19c [drm_kms_helper]
  [   22.134940]  drm_atomic_helper_commit_modeset_disables+0x2c/0x80 [drm_kms_helper]
  [   22.134944]  msm_atomic_commit_tail+0x198/0x590 [msm]
  [   22.135032] Code: 9129c063 97f5b6aa f9401a61 d503201f (b9400020)

From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
reached.

On v7.2.14 (before 1bda647ce61b), the same disp_cc_mdss_dptx1_link_clk
-16 failure hit six times in one boot without taking an abort, because
msm_dp_display_disable() returned early on !power_on.

I have not rebuilt with Burke's patch yet, so no Tested-by, just
confirming the regression is live on mainline X1E80100.

Thanks,
Liviu
