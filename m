Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343552;
	b=TG0dcxsSimSsibVgqRubPjLy4yALPW9+tW6yE6T/9Vjm87N1fgH4zQ4c5jsR5MIZHzy5
	 1yfpzUErMzG9PFkFNiSTD/mBjP8m6W37SXCv49ehUUnu60X3GLK2ytQ8ZEYiEo1+D8hRE
	 yixC+3cSZj2ri9xZryr9OkjcVoLdVwY0yKqhw4//tiOcYgr++i5KSxp69kRjael0kZzBn
	 FNZIIxNDiA4jQpSzqNlXgNIRk64/dz4deLQ9ueN4f6tozLzKCkWMELu1cQ7IKtiyNzlNC
	 rDS4S3MPBouJCpvktSPUD6N/SHrYQksGLoW10OgcZYvl/9MZtsHTuW+MF3RiGDyxPAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
	b=ZG7X7FkHMKHWW4aMNGEZ2545DOAjum/EAIk0xAKgj38SkIHEGooR1f39/rJwKLm8y2Fq
	 3XwIi7L5J4dynWafHsNwYbxZxegYbIFGwz4McqsQtFWLGemyAOBpiMOnBFAv71EG46ppq
	 KGp+aOdIIIRUliYlaGvcdqT9xNK3F2XtpB6IdzZP63AQl8ymj7ZOO7KEnyU3Cwk4tA+qK
	 3Tq2OeQ8NBTn06aB8LEMPAD18aWsbP9cxo8RMi6oxckLR4CcxOT0/4Jq/lfl2n+s26jVn
	 yAnQ8Vet03TX+lPiLlkzm92fnaPOR/HGyIFFv1w8YcUjsJG41NbpY/h8rPHdr1UTXeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX3ljIpf;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D14606A31A
	for <regressions@lists.linux.dev>; Sun, 27 Dec 2026 03:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oX3ljIpf
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so1413951a91.1
        for <regressions@lists.linux.dev>; Sat, 26 Dec 2026 19:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343551; x=1798948351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=oX3ljIpfq75QaN4CtFTiuq2yI8WITeU3KDDGe8z28HMKLQzffBAwFjK3F6oMGWUO7V
         SsLjNh2i8W3FMDNBhSX8IVwNe6E4IrnsD6H+Bgtg4O6QyaIIV6DkgdvLe49F1obFzuSl
         TgjvCmcUPumDdYRgWXaKQRmyTXKKXzXeaRVzHJHnqnOLxJG0g9hvSV8dPG/qsSpNFCfF
         tswKi6eVUMINot6hpv93AHAGf9ABtcGG2b56CDTlFMF6JW479OqOXZj2Ix1TnrgGqKIu
         XaPZGdxQye73+DsLhR2tl5sPf5iWg/SeSW39T9UwF/JLpi3KIlOrlVPZxKSBPYyQH/RQ
         C8Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343551; x=1798948351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=AV/6JhQ6TXFZkIiCKwFaPET84ojG5i3rWN1/qHJZU50wTAmCtGY39dDGTOZ5MEfzQD
         bCNs4gWc9kUwcMRGpY7hRvynd/dg8L7i68w5Ay8cYYvjNdLAIOd8es5TAvQKGRK33r7g
         OTK6zZFlLhhjrkDo7ULCIxMYvuRbpbaek6nnSRPZm3aoSYv7RRbC1h5hRloSEItJb3dw
         mAFQfY3Ei31MawhjjOVFAPjLhJuo+xCAjRRldI4i8U5hjmgDBrIiS7CwPGc432s6oBUZ
         mGiGMgtAwOJq4jAH1d0tgR+fxrwl1fp7NVq3ROy4gKZzfPWplqjcEcDpmp1zRn0DZ0AM
         8TVw==
X-Forwarded-Encrypted: i=1; AL+hErG94rr4YG9JXPwHNFEghuo7wJle74r9+Edj5Ae8ZPNkJrdFKriqmcj8IoaIZkkD7UK6ut5k+gQZ8iViGA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGLnlfWR7wsDVj86wkJ7zCIuwGILXOKeVCsaO0h8Ds7pAYF1poS
	sdOl3n40XpZVrNwdxXfNclaN8QE1+3ZkqUsXSZUfl+gqeNCqzJREk/Gs
X-Gm-Gg: AZFdTZdBu408XTKlayUM6JN5bOuU0aqwowR2UYvdQwLUNfJONadTRLhcwo4t9gEoWHI
	pNdd84TFm9SSMfz8rQdn+goSlVbLAotagXZi6ZvUXuPr/YPxd6qs0b445sjTqlVcHkGSI9CXL5i
	NlOz/TPcW/L7Fz6nv02iae/krnFoS0wUwClyTfh4ZWSba30bqTv9eNEs3X/QXN44JZjSHypeVvw
	qRKUuJCXz/sLvxNfIqaHLVRGYYRFN1+cUluFU1Sw/BAlO7HG4NYaKpDXMNpGyRjDGseV3T/pQnH
	NU3KQOYdaLIz50iKmP+xhg1YBSLsB0huMbmEa6GTU7QDqPDmXwFTdg2TDryHr1UuhzNdloX2Zw3
	Qknz2Xx1qGFDkiMR8+M8+AVwFbENrmcQZIeaC2bQfm1S4327IZCBCEjq4WVbCi1LWCWVGzmdDyZ
	opAH6+HtTjmnkw4agIUeuqvjUNvjuhjzkGtawpex2Pw+8YjiNd3lvKqMhLu1EXT7JoY/CnLv7SA
	+jP0HoOJv08EYLZM7pyjzHjXgW1ATljcjl1AtBP6pKsAWqLrEX56mtnyd9XBI9mpnneHnFRbj5p
	zxa5Zk5hwEFsR1tEREcApsl1nwa7+DTgUe7BRQa/tt1e7QNvwxWD8X1A6iNkH0EWwNcOzwKazgo
	lF3Ib0LqwmNSxC+tFfjUwfPmUinvk24Gu9Q==
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr13880351a91.48.1798343550792;
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm850675a91.6.2026.12.26.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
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
Subject: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sun, 27 Dec 2026 09:22:19 +0530
Message-ID: <20261227035219.91079-1-danishkhateeb03@gmail.com>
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
tunnels.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v3:
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    - Don't claim to fix packets over 64K in the commit message, see below.
    - Add Son's Tested-by. No code changes.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Son's mail about v2 isn't on lore. On an X520 with 7.0.14, 750 of 825
    packets over VXLAN are bad without this patch, 75 with it, and none with
    335a0378a755 as well. VXLAN in VXLAN over veth still drops as many as
    without the patch there.
    
    I tested the same on 7.3.11 with an emulated igb. Of 2490 UDP GSO packets
    over VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this
    patch, 2370 with it, and all with 335a0378a755 as well.
    
    On net, with KASAN, all of them arrive. TCP over VXLAN and plain UDP still
    work, and udpgso.sh passes. The inner checksum that the TSO functions of
    ixgbe, i40e, ice, fbnic and mpnic prepare is correct in all five. I tested
    the frag_list and over 64K cases with skbs built in a test module.
    
    Sashiko: uh->len is still cut to 16 bits when a packet is split because of
    its frag_list and each part is over 64K. I left that. I only get such
    packets from a test module, since sendmsg() and GRO stop at 64K for UDP,
    and inet_gso_segment() cuts iph->tot_len the same way.
    
    VXLAN packets that a device passes on after GSO_PARTIAL, and that are then
    segmented again in software, still have a wrong outer checksum, with and
    without this patch. I only saw that with a test driver.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it. I can send the
    backports.
    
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

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

