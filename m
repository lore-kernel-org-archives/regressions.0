Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830457;
	b=B2GF5HfSW0t5xtASG0j1SAW2grZf6ggsCJAmYso2mBW0p8OKLnozDKkfLUd9UdA6q+r7
	 QWhnk2cUcTF5v3uaSRuMJxRoSacBrm2Za089n+PX2x8mdDd7ftiaNRzPWG2BKfuN/oOQM
	 CxFNsOozAtxMPSk4RS77gd858/tRfWaO3EqxCxe8ADxuilzVUMrCUJoXLff+eZDsaMYxA
	 WIoN4h4ib+t402vsXNqhE+QwUWqahyjwSht7gHEpUXm/UATDDh5SQHCq1Rhr4TrcNZVBz
	 rbjmGPG+fDLU/5hAMM+A0QUK8rvoq9F1/1u+XhEqtoqS0zCP0JvNiK2GVibHIIxKeAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830457;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=p+Qoz9S+qSdY+x3x5xdkHCCBsDT7TZSWFLe0y9knjAE=;
	b=2euA7HHgnlU4lcMUsJse3Nckcg/JDLoe+oIYP9k+WwWGGfnqDOvxWD8ns6Dms8BMyvZb
	 RLHBYvsGwNeNa6+4Px/CmcKkt2zxBRQ2ylXbf+7tbEnruggXybuWBbb+BjMXppRlIJxUl
	 PvxXtKoXceUF7gpAwgute4Qm6YJMGiAxLrtlTH+PtaiX58YHh2OAzgfBM0sz+40gaUacM
	 hs95sC9xvKoY+oX+ENsajRdkT/aYI0iiAO6eEfvqjsP+clOjX/4C5pU3q/6Cg/vH2sfd1
	 E41pDfnqc2iD9aKEaBWfQT+GNxek8JdCLBjS0Vde5SkHr53OHXDS9JtxaoFBZD0ZIXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BtuXYoa8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ajhi0vnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.25
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32A8606A683
	for <regressions@lists.linux.dev>; Fri,  1 Jan 2027 19:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32A8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=BtuXYoa8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ajhi0vnT
ARC-Seal: i=1; a=rsa-sha256; t=1798830438; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=EJ6+F4mVDoynkjmsF/ZR628+5JX2pMCLMoRJxCDk9BapcdDNAKRY/XtT89mC+dRI3R
    fFK5ccn885r7PQECc/REYk1/5iXN685yKe+B3BEB6QdN4mkFC5JHNgnngNrtD7jUhjK3
    MvZ0H7vhDvsqdhgekx4Wy0VEV5cA0e0/JzK6LG8vlLj4pyaOKIEn7y8UoVUToOnznf8y
    B5Eptk/Evug42M3wm0inBGN8x42k7SZ2YjTNR6ZMGl5EuGfwkFCJF2WrVUvzUpP+R+YQ
    iQGIjC07Ro5Rg8EfyAHj8vcwETwEks/Dxq8igcLNYy7U6wY9jpwn9NNzk5F+sGSgfzl1
    a4Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798830438;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=p+Qoz9S+qSdY+x3x5xdkHCCBsDT7TZSWFLe0y9knjAE=;
    b=ATPWmSuV2zagb5FMddPp/47YeN7lNbbDn5QQlkCexqk70Jnzbck18Y1WpwWxZoiOSQ
    GIxPGNNzXWvOfeABqk3LQxx6gtu+/JMvyzL0Bj2xfBZhonOznULye+uLZRndcUPP1abH
    8ML7BHQIp/LecO7/ufX5XXEtpiPPueqd0TH8DSOEu2s5qLhEVl6qhBwAy/3637QZtJAm
    eNANmGFGS7vFU5YH532B7EOfVag05aQA5pPRZMoNnJz4IsQN+/aLcVpuFqnIyCvIHvpn
    5loR8kiMyz4Hw0b/4sApIzoxtOOD/dTYcbgllW5VWeRr3qUSSFAXMd7kk7W009k/I5mC
    OZuA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798830438;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=p+Qoz9S+qSdY+x3x5xdkHCCBsDT7TZSWFLe0y9knjAE=;
    b=BtuXYoa8b946tsA/TQqr4P+Zv51apR5DXHzma9LPuKraSeIIKQ58Vxxf1+lnSrNCHh
    rEd/QOVblaz27HlHmkneqO3q9oW9I+I4oNhJuiPfgoZJYU3+9yqvnZKV72of5lvKmnQe
    Ka0T51DH8YkdykgMDwuXh+M7aJO/7pztmJUoVYR7B1bet0xH0/dZirCnvq7Dn5QP1SMr
    +bfaGONskDDaK25gIoguZOm9MDirmXymvb7srl2JEvVxxK+V/ECauTx1xChENU5Ge0WQ
    UCfobbk6zAb3vwOEpEJebPFL8Loc8FR4frpdeuRh9jrdcQNqMZp+k2YBMSSthX/97Kcq
    HGfw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798830438;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=p+Qoz9S+qSdY+x3x5xdkHCCBsDT7TZSWFLe0y9knjAE=;
    b=ajhi0vnTljR0DfwhFSdxDvm1z/zBi3EuQ8Rkko0FC+P3I/vyFSawYxeVbeEhuAVrrR
    JIHYRIsBnur+ROmyNaBQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from vivo.lan
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d301J7IchL
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 1 Jan 2027 20:07:18 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
To: amd-gfx@lists.freedesktop.org
Cc: ray.wu@amd.com,
	alexander.deucher@amd.com,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH] Revert "drm/amd/display: Enable Replay timing sync by default"
Date: Fri,  1 Jan 2027 20:07:07 +0100
Message-ID: <20270101190707.4299-1-socketcan@hartkopp.net>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain; charset="us-ascii"

This reverts commit b0b4928e1b282017be0bb7049768d078d01e7816.

Since this commit, an ASUS Vivobook 18 (Ryzen 7 260 / Radeon 780M)
freezes shortly after the XFCE4 desktop starts and has to be powered
off:

  Workqueue: amdgpu_dm_irq dm_irq_work_func [amdgpu]
  RIP: 0010:dmub_replay_enable+0xea/0x100 [amdgpu]
   edp_set_replay_allow_active+0x169/0x1a0 [amdgpu]
   dp_handle_hpd_rx_irq+0x4e7/0x720 [amdgpu]
   handle_hpd_rx_irq+0xed/0x3b0 [amdgpu]

Disabling PSR and Replay with amdgpu.dcdebugmask=0x410 avoids the
freeze. v7.4 and f2ff61f518c3, the mainline parent of the drm merge
361e242db296, are stable without it. Reverting this commit makes the
machine stable again without the parameter.

Fixes: b0b4928e1b28 ("drm/amd/display: Enable Replay timing sync by default")
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
Panel: AUO B180UAN01.2 (model 0xa3b2), 48-144 Hz
DMUB firmware: 0x08006500
Tested with the revert on AC power only.

Possibly related, same laptop model and DMUB firmware but a BOE panel:
https://gitlab.freedesktop.org/drm/amd/-/issues/6175

 drivers/gpu/drm/amd/display/modules/power/power_replay.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/modules/power/power_replay.c b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
index 6b1955ff2109..8e2fab1db13c 100644
--- a/drivers/gpu/drm/amd/display/modules/power/power_replay.c
+++ b/drivers/gpu/drm/amd/display/modules/power/power_replay.c
@@ -160,11 +160,11 @@ static bool mod_power_update_replay_active_status(unsigned int active_replay_eve
 
 	*coasting_vtotal = link->replay_settings.coasting_vtotal_table[PR_COASTING_TYPE_NOM];
 	ASSERT(link->replay_settings.frame_skip_number_table[PR_COASTING_TYPE_NOM] <= 0xFFFF);
 	*frame_skip_number = (uint16_t)link->replay_settings.frame_skip_number_table[PR_COASTING_TYPE_NOM];
 
-	link->replay_settings.config.replay_timing_sync_supported = true;
+	link->replay_settings.config.replay_timing_sync_supported = false;
 
 	*is_full_screen_video = false;
 
 	*is_ultra_sleep_mode = false;
 
-- 
2.53.0

