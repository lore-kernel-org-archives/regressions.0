Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109918;
	b=3tjNnfUCONLDqbJNd6Apb2ab6z3PswXVkQ3AYviLF08i62XhOUdQQ2ErGhnm/QSjS5TV
	 HkU6OquOnJ0Wcs1mmC+xvJkyVLXdfAP5yXnVRPQ8rRSHlN9AQXWlxnoE0t+HfDzVmyLul
	 iM2oJOz1ZFLXY8wRW/TmprF7xTGRZO+TrK+WOnDT+90mLXOCpYg5xPems+YVRM399BTbi
	 Lu+intOC3OgLhoEJqavRgjAFNgFqYE6l+594oTeoJEfFXK03cz2HRd7zu4YT0qrYubQff
	 IOnpofhAM4lF2tZhSCh5RzeRpJjzYqgrUKyfnG9PHqdq/Ir33KVc88094VbQij5zT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
	b=x/CKZRwubshhLU03Afc21WPj53cv4+cLrAxIXv8lG1RBfcBf2GVg8UiewPIypZQ8S36O
	 RJWMyhsbtXPaFHJe3T0fuT6Oqu+qFBUdTtxx7XjEMXttnH0P1pxC66e0IQ55mrW6X6OGA
	 xgXHJAOYtN8V4lBhTAhDXGt+ZPQv0OStP68hpT5s5nS/CEukY4fxUkOcDamhOn8dpUxH/
	 Ik/XgDmSzk+HJ4Fo2X551TYib8crxUEUhkC/qZPWcsGUlLxsmiqH6ysLGJBsSAMM8CMlQ
	 RuDmQk86+jxSHfc5BpQ3nLvM77oV7VDIXO69VN+/9/xPHzAkUUM7AVtm6yi1JXglG1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igWNo5cR;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B34606A31F
	for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 10:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igWNo5cR
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso983959a91.3
        for <regressions@lists.linux.dev>; Thu, 24 Dec 2026 02:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109918; x=1798714718; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
        b=igWNo5cRGIaJbyuE92JN32fb/rVVTZr37SMge6Majw9nt5u7eY7tJkhrAbrvcyaAeu
         aTdcAzU1vy8hi3IClLzLf9GXODgWxZto8ZTeZOV7EXFnmcZ3AMmEDrtWyBBNc09i6c4Y
         5zWyfr1H8kYZB8f/jqbgKNSfWP1UFqKITU5Go9wU1nBJu+R2NJbjF/fJMu1Emez2YFMA
         VxWGkbMUjlclZIQy8yuIN4lpqWFV7eMF8EsdpxeHUnfteWYxjrW9jcUuTE6dxGx2+Z4k
         1LGCtciiffmOvsBu2bWg9aDC7SEdRnRM3e6gJGs9h3RTLwrSXqDjqEhCZJkxW9gk/Lrm
         iqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109918; x=1798714718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
        b=PmW7fGr4UPfhqsf1S6jQJAoO8Ri1mmNxuhnZ2E/pvcb0dvn/v96E4fF4ulKizE+18Y
         mpowaLySeKaNGC5FN7a4p4rIbh3SrK3mKSukTnJmyE+jjUZ+bQuu+ZVvsV99KoruoSeE
         Wjm6GSm/AZqwpiYyNVv/ucwYKcq/BOC569Rue1utuCjM5WuGkDQR9LRh1Rgn8FYxyXLR
         vjHQemaYIrdDDN3DWhDWPHm65Flp4yHQ1O6+3T2sYpj3PjdgOTOHC7RIsGgpb89t2hiH
         JdFwlG2uGLm9bgkIWTDMWjzH0XxkbKY+60jmcE6KRwPfkFT/XoGwMQsxqUlM+Kx/btZW
         +ePg==
X-Forwarded-Encrypted: i=1; AL+hErHqR4d5C0neY3Ruyo7y7qVDDkv8Pld/kT9/i9lBiw3j1x5Q6NroXffnmpVqXeoAEaqdEl0FRJ0piRxhtg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8m9XNYdaW0Uu3SZpYTLpk5f7IIC9sf6fGET3o6PNY31m51vlE
	xHCoC8qK3rAbJMWDCUC9WO42IAatjbqwZns2qrPAL9t6EPsPcAYdfSR/
X-Gm-Gg: AZFdTZcLYmE1KcdWlatPeMdmRR3mC9D6nFeJ2Dmgr2OT+8DWsW6LR6xfmqxnH6qkmFy
	QoVB9wecNU7Y+vE0z+ZhiQcNVhW2B9bhnnFURIX2Kj8uDoxC65K4U2be6+hSzzmLKJOF4BEveQf
	rRHt+8Okx4eqpfgdiRp661G3TcIXdtc7clBOwT8jRQKIfXNM7WKDxNEg1Grlf6DDmpqV1/Xzuko
	ej16C/qthDe3w2girrHVVylYrF8kAA1VIwYsFt+9G9eMNY4atMArRAyV2IBI2HvDjW/0ZelY+cx
	+OCjOvW5T6IAgTqZZjx37AnCGSsRKLiSt/yW4GPreDGlxHry35tyqJOQWog6shpmNtiigXz6gHA
	BE0anNfJ10pGNTbHVPrkDUzlfVGOI3twEVPxMEEjazbIqxlVnBySyJgRnsGzJV62crSbbr+wVW2
	LB2Jd4Pi0DBxfQazBaP6Dd3a1BUALtW0dVpEUqfvZmrEPHW/vehPuZK/urb4NNRJ/IhOt6iJFTY
	dyQIKadz5A8f7Cf4pbiAvvb4tBQnMgLilbk7SfqMwDkyObWOc+laoHY05K0RvO1qF0xixa4D+ZF
	rdyjl5HNWIOrFssoqmiHnFDPE2Cbi5BgvEMo5aj+DpQWMa0cBKTlULlKl3VbeiY3vzXClA+Y1Vs
	e91zYCj9p7Thc
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr6830123a91.52.1798109917564;
        Thu, 24 Dec 2026 02:58:37 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm18322200a91.4.2026.12.24.02.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:58:36 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Gal Pressman <gal@nvidia.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Phan Son <sonunix@gmail.com>,
	kernel-team@meta.com,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Thu, 24 Dec 2026 16:28:26 +0530
Message-ID: <20261224105826.501365-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
wrong checksum and get dropped. The reporter sees this with QUIC from a
VM on a host with an ixgbe NIC.

The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
to cover the whole skb, like for TCP. Since the commits below it only
covers one segment. Intel NICs and fbnic then send a wrong inner
checksum. For NICs that calculate that one themselves, the outer
checksum is wrong.

Cover the whole skb again, and keep only uh->len at one segment. mpnic
relies on the changed checksum, so adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    b10b446ce7ad, which the report names, still works. It breaks with
    5f17ae0f595a.
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each
    over VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns
    over VXLAN:
    - Before: only the 120 packets that are not segmented by the NIC arrive.
      Same when the NIC ignores the inner checksum from the driver, because
      then the outer one is wrong.
    - After: all arrive in both cases. TCP over VXLAN and plain UDP work
      before and after.
    
    I also ran the TSO functions of ixgbe, i40e, ice, fbnic and mpnic on such
    skbs, and the inner checksum they prepare is now correct in all five.
    udpgso.sh passes.
    
    Not tested on real hardware. Son, could you try it on your ixgbe host?
    
    VXLAN packets that are segmented a second time in software, after
    GSO_PARTIAL, have a wrong outer checksum with and without this patch.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++----
 net/ipv4/udp_offload.c                       | 20 +++++++++++++++++---
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index c5b606e39090..b3ec16421b80 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,
 	struct skb_shared_info *shinfo;
 	unsigned int l4len, hdrlen;
 	unsigned char *l4hdr;
+	__be16 payload_len;
 
 	if (skb_cow_head(skb, 0))
 		return true;
 
 	shinfo = skb_shinfo(skb);
 	l4hdr = skb_checksum_start(skb);
+	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));
 
 	if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
 		struct tcphdr *tcph = (struct tcphdr *)l4hdr;
-		__be16 payload_len;
 
 		l4len = __tcp_hdrlen(tcph);
-		payload_len = cpu_to_be16(skb->len -
-					  skb_checksum_start_offset(skb));
 		csum_replace_by_diff(&tcph->check, (__force __wsum)payload_len);
 	} else {
 		struct udphdr *udph = (struct udphdr *)l4hdr;
 
 		l4len = sizeof(*udph);
-		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
+		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);
 	}
 
 	*meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..5823a8f768f8 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int mss;
 	bool copy_dtor;
 	__sum16 check;
+	__be16 oldlen;
 	int ret = 0;
 	u16 newlen;
+	u16 len;
 
 	mss = skb_shinfo(gso_skb)->gso_size;
 	if (gso_skb->len <= sizeof(*uh) + mss)
@@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
+	 * checksum covers the whole skb.
+	 */
+	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
+		oldlen = htons(gso_skb->len);
+	else
+		oldlen = udp_hdr(gso_skb)->len;
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	check = csum16_add(csum16_sub(uh->check, oldlen),
+			   htons(sizeof(*uh) + mss));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
 	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+		newlen = len;
+	check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

