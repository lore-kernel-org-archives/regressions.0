Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255574;
	b=L0UfBaGiwVyUXpsojv/JiLz6NsiKZt/+GaGYijwzil0jO2X0AC1GxjaIfdoeyxsrZbdU
	 OBQHvELRVjan5S5/+tuqL7steRF92AsgyH0y1/alMKNBzBq8KpleRUW+Etw5NBAWTgQfo
	 jygxNLZb+Wlg9k/aBYJsAZhUfKnxYsNCvlvVRnGWUM/06PiPFxbSpt6JxLSWtQDTaHFtD
	 tgUFEo+obVg45Jy1LEX9W+PGhiNXrDZaxPlh1ZikqA//yX5JecTNlSBMZfnBSCE8Kj1qw
	 5k6mo2SNi2sNOczjGKzXC9ltT3sv9Qz+XaZQW6YF3gaL1N/QVkDkuo2rtb7DCLtnHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
	b=iUucA09VJQITUFa0hC18+kduKi7jqdgxc1Z+Es0jvhLwVJ71YApyl6sBzV+CxVw3fc0+
	 vgUHXeXL9RBB1/Uc/xbMNz+mr//+PvaInuO84lMLrh8hc9YWaxbYsQbxTD1y7D14XJWr7
	 +EgFs1WY8b0RqfqX0Jnv1u+cb81PXu7LAMNoHaf4D6f9LVh/giwdgnwhI3OFYqLhw1hun
	 VmpXenVQt9LzlBrCK4xpRXhGjYeXf18hL4Ne0uzl6LqUUUopWd1Z2PlakwSD6+bU+90Kb
	 LPV6UttHA4aKIzBVE6F1WGuk1qG7Z73QoezdtHg79ZfuMcTffO5Nh9C3RrUyyNJKY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCm9ttBW;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2577E606A320
	for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 03:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2577E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCm9ttBW
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f776e574d7so33913725ad.2
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 19:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255573; x=1798860373; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
        b=aCm9ttBW9q+/JvytZnNW5LDECjfIrxSFKTROPay3JiC0ifXeYfeYIpQiw4xH97jg2R
         I4vBQbYmo4vadUWZDmbAtlj+u9ctFXTUuXCrsLdwpQDEo+zVI3FemUIM7UC8pJEwvitj
         y9c15EpV3uugaazQsC4MzMBSe775ipFwcGYaN+1tpqtipX7P7aJlW4Xj4dI1jsZdbjgJ
         7SlVm/CRJwihGOM24w40cAZNbBGkVcM7CVuubDOsiHVfWz0uI0+pmnMLL7BpV8ILuRfk
         +JKzbevnUgORZgs3midVI3/AAVvL2HF56qfDF3cCOQeEEZoamKsT38HmJ1Mp++Mx4K7j
         ZU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255573; x=1798860373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
        b=m5aAnDsMckcxwpgM3XFhuSZQOHz+BdrNDIR7CUxlrOUwfXUA5QGO5qj9WIHQ/Tu+/H
         kyZVaHoDcXHU88x8hVQlcljumqaQWo17IvjZHjPGmfkZ0lFW9vS3IL4yRBAxHupThIeZ
         cPcX38jGRvuxUchrHcd1SlAuaB3EYBj5Kal2O02aCCB3vymsU/C0jAlQh0dNEkGf5XiK
         O5pLKK0XSasbW/3raaq+DTQE15eSPxCL5iytKmogG+qru7LRw9g/7EL/TlbECt28IZgn
         sq5DVW9aat/Q5mhDdlIW9keX9/w+p1y1ryaZiy86obYpLjws3fr4opyWFngcUjMTt1zx
         +80A==
X-Forwarded-Encrypted: i=1; AL+hErFCGu2/8gEVdLRwQ+6ecbGw1BYNr5lVUUpCs9q03jxwqiTsvDXwFZ3uaq2vU7LQdVC/CVTYqjXkR0MhrQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFD8gYbC7Yx5EWbDqepSdPptvZfMXPsJEtALFTPs4ym6xvt1hqD
	da7o9fBUz2TfQH7dIT0uM+EDpEjQ4RM1ex5n5amlvjUwu6+VZYhLIyIPIlQHDqahqlI=
X-Gm-Gg: AZFdTZdwcD2AluujO9f4n1aesi+VV35LjRwq09z2NPOzdiJ8uNxSOZwrWNuoETqZoWf
	6/3srNky+STE43DSr9YeFk0TeIjFCOuQZnIWYT4YkyujvYXmBeLBAimJEkCEzDUnJ1nmP4vIWGg
	XoGbMyuIu6wifz6CX7P3XiOaWbCpgn6AmU17HUEZ3lX6xAVqImlpbgYK7F2xeZvDfHbw0IppUK6
	cIb5QVT+ruhmiD/aGKaa6ZFz/da1Y3WnZ7Ra2awGJ28BV39eAqwYP7Xz/Kd40IVUGWzZblFWvOq
	2uCN0fVaB9L8a2ZyAOYjJUMrdAKIteNTPjqDUNjfJVe6HCsusxJyiP0+CnOEDLGPFUbW/DQUaMd
	z4hPsXlZ7BKjqi3Yz19gGDCdqRZupCXMLPJIsYlT8G3qluVvpFy79+csy+wIA6ozCUV/15XN6iV
	NDxfolw7fBmmbFRK/crrryk/Ba1oqK0cQAzxCHP/P6CWf4xiw4jlNVt6wL1BoIXI+iSEPclCGKh
	EMOBBRV4/28CZv7YCKTjax4bf05lusbyELLrqMwhRSAWYH5N6wsKCV45JTNKIEzkSRh8ONfnVkM
	K3eENf8VvHzJcpFFRHvH90egaR0ntk10qBH65Nw/Q/CdjMb6HEaBw6z59CCk4eAC/SKj75LaMMi
	ysM03laN1pZLYA4Q1U7Pa2+jFMrcIEMS9oA==
X-Received: by 2002:a17:902:f550:b0:2f7:1c9f:1318 with SMTP id d9443c01a7336-2f77210de00mr128502215ad.16.1798255573242;
        Fri, 25 Dec 2026 19:26:13 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm69666125ad.33.2026.12.25.19.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:26:12 -0800 (PST)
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
Subject: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sat, 26 Dec 2026 08:56:03 +0530
Message-ID: <20261226032603.36997-1-danishkhateeb03@gmail.com>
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

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment. This also fixes nested
tunnels, and packets over 64K.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2:
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Gal: I didn't mean nested tunnels in the v1 notes, but VXLAN packets that
    a device passes on after GSO_PARTIAL, and that are then segmented again in
    software. Their outer checksum is still wrong, with and without this
    patch. I only saw that with a test driver.
    
    Son: Thanks for testing v1. The code has changed, so I didn't add your
    Tested-by. Could you test this version too?
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each:
    - VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns over
      VXLAN: all arrive, also when the NIC ignores the inner checksum from the
      driver.
    - VXLAN in VXLAN over veth, with tx-gso-partial on: 120 arrive before, all
      after.
    TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
    
    The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic and
    mpnic prepare is correct in all five. I tested the frag_list and over 64K
    cases with skbs built in a test module.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++---
 net/ipv4/udp_offload.c                       | 23 +++++++++++++++-----
 2 files changed, 21 insertions(+), 9 deletions(-)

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
index 8c77f6f95fb1..efd69bf2836a 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int sum_truesize = 0;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
+	unsigned int mss, len;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
 	u16 newlen;
@@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
+	 * the length of one segment.
+	 */
+	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
+			   (__force __wsum)htonl(gso_skb->len));
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	len = sizeof(*uh) + mss;
+	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
-	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
+	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

