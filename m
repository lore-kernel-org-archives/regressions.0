Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620676;
	b=e6NQZhqsYmQELb4iF+ZE2cXhgBKpq80Uui7AxaaV4f1FvhP8pfyQRvdiD9TvqiLlGvsr
	 9ZUoaV+1WRqJOYHiK6k3owR2ZBj7nHzj+XeNWB1RiENPlqWSKcXRfweA/2iNEOD8K11cn
	 KaQcYnZXkYNCd3IAIzDOOqUHDo4a/0AxFpObPLEcXU/pcccT9n+/WsJRgKkBNXIDauT7x
	 WU53BM7fI0Ssp/JNvZkDueiGk8UszZMgZRe5PHoJOz77koM2TR/AE9KVGa3Awrgwbf160
	 O3Uh+2kEdqpEFD4a69wAN55NQYQqF+VgEeInMtaYaGBt+34Z+6Wcf5m1kBpOmPwE2Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
	b=lw064YXyn6LJVmBAqF6miEEbAvvah3amIMh7N44MJaFmIKk2uDpif/lwAUbcJGehuL7o
	 t7GJZKfUqYkpysnedfRmN1dekwYywdRtdqIQwX2JgV755T6owMeTR+fqXJX85RmK3jWXF
	 GhmuhGt2aIDydDNYjAAP2JZgfGa3mpKJohB8PIjIgixP1Sjj561UlrvcEWPdL9x+T7EUz
	 /0Qjvv2Ssxx1NqL/BCzujiWE79B6H8tRHzCgORSvUqaVlBU8UGZBHDb/Jpw3IDZE/2Ie4
	 PpuzSnkLpL+j4J4E2rbmeiFw264Zkj1HWkzsvvQZuOD4bxzEp6+CElxzXiVUz7gzJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTdJwV1p;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB48B606A69F
	for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 19:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB48B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTdJwV1p
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2877579a12.0
        for <regressions@lists.linux.dev>; Fri, 18 Dec 2026 11:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620674; x=1798225474; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=sTdJwV1p5CvWzSR7qDO/0Okuv0NbVPRez5JMFJzEEU5G7VXS9p3/++xLoUrDqd52Ik
         tKqclzArXNJ2kzcCBpSrZ1LBWe9YHPsUCRwedLq7h/OSDXhAudgw5d2G+FFIb2BOpCZq
         FrEEU6ycu0nyrzQ4mA1u1XmD4h32iHAadUEC72QXXbEnoHne6SN28e7YLx6k0h9q0xAD
         Yl5mz6/JSNYbAVVI56INcouI1wpPaL2kt/V275k28VmacDy2AraKd3O2jUhDH5YhPlzk
         e+qjksUTYdTfL/K6I3FTEGxE1zgbQh3LJCWxfSoI3/gHyVFpKd0+C3RD34fhwADz+xMf
         kCPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620674; x=1798225474;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=MQiEUakS85WLrYxVgz5nPEg975GwDmTdilG3lk8r/pWgPtxG1s9ejKOuGyXAYdowaB
         mrFSTukgfy8uhthDBaP+DSnOnQQypPERA2egJvP9GMFkze/timTpXv38rF3h93wZd2uX
         3i2N10w8+bgaZp8ACid3hCWak0B8ZFbh1aKEePpOjTKYy8yfURyqZuSn6J/YhmcCUvpZ
         PvV+CuUNjDdW56/wzVIAkl7oXxL9ZTrX3j9wd89XFMnsbWarbBjGWReHT+ipUGe7sItd
         XHMCg9Sfz64btZM32Mx3qtXhuZR3Jn/nuMW5fTdsnRDXYKyp5GZdrVvDtVk5eRsiCWKs
         55CQ==
X-Forwarded-Encrypted: i=1; AL+hErGVVTF0gDGuH3nmOGO0/DDDIZQBuOXQmy1T9j511ZTmh0jlCDwsgT2wZe4ond1rVDeEhTDilq+sosELGw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGVYD0jyusFZWA49pSRJOd140s9aW6/hbEDYdxBFKgSD7rP4QaX
	AwUXGi3W0JiMToSNoZ3kfyVCylcigcJpN7zn+kLs+RqhpC+sNQalvh7m
X-Gm-Gg: AZFdTZf8JM2nC6ldKbMpQCiDDlQmPAtztwckLqtWpJiUhK7HGRtHzbZjTlmorYl6qkc
	ams+AJcetQ8UtqwaZt5cXYsvZvwal8c27IXNfyxsJcrsIuGqSgtao80DnZoItjx43x6l1L77Piv
	F7pWMFrdSQdOIvvsM1DVjpfI03N8uFOI4wo+eeqX881MCdYne/Yp83YmMr9vYwlVzSQZ0GoOq6B
	DWEGdxMpnP/6EgwSN+c+fB86V6Q5/+fc6ds1V+1OXpM+KV+mbWHNW2EY20LKja+3mEsdLkhPFmW
	N9/5RLtMAXxHdTng15qjBlBCVvAg0WuiSpE/ed5HwNmgRVGSkLWrfrKqnhUegROvgqZ33iJfIh8
	3CkpO8yKIkRrz4KKEUMGFTEnqhZzjsPlnnTuy/EELhoGc34QlTbT7VeZhnVusUn9XOHpZQT+3ln
	jddkYQ7Duix35mfuTbrOp9m27rl4kuoaL1dtIBlXyHBbXLZvXE/ag1HuB5Tbp7qnQSVOPTwMN+3
	t0qGlznj4Im1nHgxTZl69mvKOVQ+/ySLYx+6QGwxGqPVqY8zqTFlLuANS7ma+7alfmHWxZHreES
	A9uRlZfLEPo0B1grZl2NZrXDcNv5dNlevTvxj9e3LvKypIdUiWB6rZa1BBKnZbC1zI+D1O/anBO
	Fa+G1ND9v+qxxNH7dHP1sxWiQoI2c3+jDg0Tv
X-Received: by 2002:a05:6402:1e88:b0:6b7:d22b:c3ed with SMTP id 4fb4d7f45d1cf-6ccb0133cbemr2015845a12.27.1797620674020;
        Fri, 18 Dec 2026 11:04:34 -0800 (PST)
Received: from maven.tailfd215.ts.net (2e09bc65.bb.online.no. [46.9.188.101])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm4066146a12.6.2026.12.18.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:04:33 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B8rnar=20Snoksrud?= <snoksrud@gmail.com>
To: alexander.duyck@gmail.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	horms@kernel.org,
	kernel-team@meta.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	tactii@gmail.com,
	willemb@google.com,
	joshwash@google.com,
	hramamurthy@google.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [REGRESSION] gve HW-GRO packets dropped when forwarded, since "net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist"
Date: Fri, 18 Dec 2026 20:04:25 +0100
Message-ID: <20261218190426.4108813-1-snoksrud@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
References: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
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

Hi,

Regression report for
https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa

Since 6.18.66, TCP traffic that a GCE host forwards from its gVNIC (gve)
into a bridge is mostly dropped while hardware GRO is on. Downloads in
guests behind the host stall; the host's own traffic is unaffected.
Reverting fdca4b030c78 ("net: Segment CHECKSUM_UNNECESSARY GSO skbs
other than fraglist"), 90428ca0f2c7 in 6.18.y, on top of 6.18.68 fixes
it.

Setup: one GCE c4-highcpu-2 VM, gve in DQO RDA queue format,
rx-gro-hw on (the default). It booted two kernels built from the same
6.18.68 source and config; the only difference is that the second one
has 90428ca0f2c7 reverted. The host routes into a bridge with an IPv4
address, a veth into a netns is a bridge port, and egress is
MASQUERADEd out eth0. The script below sets this up and downloads a
154 MB file over HTTPS in the netns.

kernel           gro-hw  download         br tx   br drops
6.18.68          on      stalled, 0.4 MB  ~120    14-19
6.18.68          off     1.2-1.9 s        ~38k    0
6.18.68 -revert  on      0.9-1.3 s        ~9.5k   0
6.18.68 -revert  off     0.4-0.6 s        18-33k  0

(download: 154 MB, 90 s limit, two runs each; br: bridge tx_packets
and tx_dropped deltas; -revert: 6.18.68 with only 90428ca0f2c7
reverted)

I have not tried mainline. On our staging hosts, where we first saw
this (c4-highcpu-8, also gve DQO), 6.18.64 was fine and 6.18.68 is not.
There the drops are tx_dropped on the bridge device, with none on the
veth port behind it, and a skb:kfree_skb trace puts them in
validate_xmit_skb with reason NOT_SPECIFIED.

gve's RSC path matches what the patch now resegments:
gve_rx_skb_csum() sets CHECKSUM_UNNECESSARY, and gve_rx_complete_rsc()
sets gso_type SKB_GSO_TCPV4/6 and gso_size but leaves gso_segs at 0.
The commit message says IP forwarding and bridging turn LRO off, but
they leave NETIF_F_GRO_HW on, so these aggregates do reach a forwarding
transmit path. With the revert they pass through the bridge unsegmented,
as before (the lower tx packet count above). I have not worked out why
the software segmentation of them fails, so whether the fix belongs in
gve or in the core I'll leave to you. As a workaround we turn rx-gro-hw
off on these hosts.

#regzbot introduced: 90428ca0f2c7

Reproducer (run as root on a gve host; eth0 is the gve uplink):

#!/usr/bin/env bash
# Usage: repro.sh [URL]   (root; eth0 is the gve uplink)
set -uo pipefail
URL=${1:-https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.tar.xz}
HOST=$(echo "$URL" | sed -E 's#https://([^/]+)/.*#\1#')
NAT="-s 10.99.0.0/30 -o eth0 -j MASQUERADE"
cleanup() {
  ip netns del gvr 2>/dev/null
  ip link del br-gvr 2>/dev/null
  iptables -w -t nat -D POSTROUTING $NAT 2>/dev/null
  iptables -w -D FORWARD -i br-gvr -j ACCEPT 2>/dev/null
  iptables -w -D FORWARD -o br-gvr -j ACCEPT 2>/dev/null
}
cleanup
sysctl -qw net.ipv4.ip_forward=1
ip link add br-gvr type bridge
ip addr add 10.99.0.1/30 dev br-gvr
ip link set br-gvr up
ip netns add gvr
ip link add vh-gvr type veth peer name vg netns gvr
ip link set vh-gvr master br-gvr up
ip -n gvr addr add 10.99.0.2/30 dev vg
ip -n gvr link set vg up
ip -n gvr link set lo up
ip -n gvr route add default via 10.99.0.1
iptables -w -t nat -A POSTROUTING $NAT
iptables -w -I FORWARD 1 -i br-gvr -j ACCEPT
iptables -w -I FORWARD 1 -o br-gvr -j ACCEPT
IP=$(getent ahostsv4 "$HOST" | awk 'NR==1{print $1}')
S=/sys/class/net/br-gvr/statistics
d0=$(cat $S/tx_dropped); p0=$(cat $S/tx_packets)
FMT='%{http_code} bytes=%{size_download} secs=%{time_total}'
res=$(ip netns exec gvr curl -s -o /dev/null --max-time 90 \
        --resolve "$HOST:443:$IP" -w "$FMT" "$URL" \
      || echo "curl-exit=$?")
d1=$(cat $S/tx_dropped); p1=$(cat $S/tx_packets)
gro=$(ethtool -k eth0 | awk '/^rx-gro-hw/{print $2}')
echo "kernel=$(uname -r) rx-gro-hw=$gro $res"
echo "bridge_tx=$((p1-p0)) bridge_tx_dropped=$((d1-d0))"
cleanup

Thanks,
Bjørnar
