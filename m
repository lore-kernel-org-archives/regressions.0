Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220791;
	b=XTQgPGQJX+ts9WbDsSIcn5uPwmUvSJoSOnUZ9nm7W3fbid0VNHM0hZYia6ttv8LmEkFC
	 gcFmv9yc2Mjb9+qKh7x8/ypFtk0SIRye7hj/9yZUBsTb+ud1PaT+58Ajdv+QNLjp9xlkf
	 /ahrMe86ytjAVSSG5/QGVk04ZBvfvoQItq++2/x56SVyTMTeJEEGkGfw1PrNgBCLj1Fvh
	 mpURzLN5ohHmal2FHDQpi8qWvDchb9L+hjUin78OlBmc2P+bRf+F5XWW1rs+X3011qUYz
	 3AfTKbA5qBteMKduOcdIOgtVmqAjmruu8C/ogJ4F1j6hUCe68c/zii22K7Pq6MDzzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
	b=tca4DjRx2i1GqltOvCmRFcZBkWUNvPcP5whIZ5n6aaa/TyRovYhO0GG58XYU0vzuj8q6
	 GPj4lyRZP8UV+hA0h3mtUZbba7x70J5KlLSRKWwWUqITGh2KABj8OfI+QO1G4S2QjrXtr
	 wpAtdqqvVFDekU6lYtVzJ/kyeaV4FJahnihJHo+We9HXbgHUj6DwS94OmHWTfH9QQGZG/
	 ARwtEFB/uI0SN25LYh5eyFs5OHJ6e0EAQL2K4YoiAasJYK+lxByuEi4wtKkKFlBwjo5Ak
	 90WDZqDTESLTS72dN4GUkhHND3t1sUdyPg0WSDnUroCU3fbHRSoxc2BC6K5FQ/nvShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=imlYIQJt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSkS9z1k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08122606A334
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08122606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=imlYIQJt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSkS9z1k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f2Aj2286831
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=; b=imlYIQJt5rFO8Xkt
	VlD1xRND8rT6QSLzasw0BfYrGYN+oowsjVHXV2RsKnaHT4JhcvADuOcAtyQglF9k
	dg2oclUEgegklXOSXaa9ROn033HZnIFAiUgHwnYgMQfzXItFcj/Q1WQNBANPtjen
	2XlGwH2T+pxQAYfhNN5CF+VeGVugES43IleAruopQUJmpeS9jVG2ogr9j1S7Z+/g
	+01x5uYcaHpsI+7UBQ1MmhjbcmW6SbQMLpWMXoLAr22QrFQ4kWTtK2/xlp6Eu/UM
	Lzn3se7ZyamKkKOUg/2a/2FGqtxsAgKyybBI5UmVmK3b3/p0x6t9AzBbve4pk+lo
	Cztycw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq49ak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Mon, 14 Dec 2026 03:59:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-313c7315becso345138eec.2
        for <regressions@lists.linux.dev>; Sun, 13 Dec 2026 19:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797220788; x=1797825588; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=fSkS9z1knd2UQBigiNFAtMDIT93Ge3vl9tERc6KeyoCZfvv/PG+h3laXbQnVFxpDZQ
         7HjnsIGOfFKTlB+Y0KFCyrSI76hzMpphxQPO2gpeP3HHo4XexUYx04vvCeEcQQsTjOo7
         QXL+lKd8XA6uDVSJ1C7PhcxUkWCDVrZAuvirmvUYc5S+KWu4YZWNMk09YvljFleMVQNY
         n+z7I+xQA40xVGKz0k3vtjBG9C8uNvUGssSuMW6G2Q2hDTqMHXWu86L4X3UNSKjpY16r
         hJkmyd0Zzet/WWDtrxHeVMRHCDiVkFkWTkmnXrYeXWR44P2g9ZtJcNv7o9B5qK4A+taP
         KBcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220789; x=1797825589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y4EZ4DZURUSFnCQKOsU0d45GVnTvTo6rPervk4IRANY=;
        b=2Fcy3eLoA2UQC3it6DJu+Gzt8eG6bxV6EuPDCy/p2sfEIgZ4QULRJ8jknagKruEmzR
         HdoVewYPdXHaldbRESUAvXHQPIb8XgL4s98/8dED7wiDqLGzQouXopGwhYipYYepL2QJ
         wotIGAnBUJsIlUizsM/VH9yKMGnEgLap10PDRPSMBmnVYW1XFNMaTzL/vq6+8x10rAVY
         JCxZdpjHkJN/iOcmLGMA5oWGYt/ngRs+7xrpHb9rYzdL8VuLof8ETjpxax7Lv/oqIbTN
         p7yMdwiGYbEC17GafFBud75hV2QAPB6pS9Xt8p1iYjr3KuAc52owuH+ZdvGOfTUqpUYa
         AAhw==
X-Forwarded-Encrypted: i=1; AL+hErG1GRysplwoaedBaa3LNsK4GnqI5hPuGat/2mZEc9IAM0U2AyIVuCksLQ1cgVi0AKaKQl1KeLT229ZG+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHIaF2qTD52FDon+A1bcmcQK+46UWx09cs2LRDqq2sHs9149kdp
	+BoUnUdKZNE/EeLWhlhC7lzotiaWmEg4LaUQdu4jRXZ9pGvKfWQJaqLchrVd9yg/nfiY07uYDqQ
	K29+hSwjd6ULM9X7zQXy1dTbOzST5ONjJU2lIN5RcHKDXEnezqVl2YV4yYblUVmFIEg==
X-Gm-Gg: AZFdTZeboym3+YTGjVILZ/f/MaxwHghVlnDcZ0/Gwp67HSIabTGT8W4VIynPHb7sfTJ
	DD2Has9N+umafJzWrcYcXL+/aFNVYdFWcarWJeqFFV1wYQhFyN/1yqwVMlVuHjUFM8d0deLTVIS
	82zjZyHDo4HRmgcT4Fa8F8P8VufDXy8L58JLaXyiTLE0x4mxRwdusuTq95TZHqgewHQbfGqCCd0
	JqNGiXujWtg+tLikkpB2rMdZJjX/sklQHbdrDvLUtYKJdgBZQBfRiHVXkhVjQGTjhXht/rEdCzR
	zLAYTnO0/Dr8wo31us5I+N9OT9rnomMJO4MWQhMQp8yJNoZ51knU9OcZDgMcwY5FLpeNqfyBTw0
	fIzfPjcbV95LRmNFNMJ2Kzm6Rur7+EJFx8ER/+CB8yMJDHAItdqBH64h80FKGbRFxlgVvfrz32p
	tlSdFohyGG2wGyyLlR0BaJ
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr8825773eec.2.1797220788423;
        Sun, 13 Dec 2026 19:59:48 -0800 (PST)
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr8825746eec.2.1797220787886;
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm41139905eec.18.2026.12.13.19.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:59:47 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 19:59:42 -0800
Subject: [PATCH v2 1/2] Bluetooth: hci_conn: Introduce
 HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fix_hfp-v2-1-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
In-Reply-To: <20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>,
        Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>, stable@vger.kernel.org,
        regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX/lAnUGErWhoU
 o0y5eGhEDURvR5TEbUFg7Y94052W139cvBupZ1IbGv3U2VYgcAJT0DdBdOiKft3Z6bMwbLc7nFT
 o6yjmuSGHnO/+xfzIOSe9neUKUsDICdu6WIbi1fkT947EZIrBaoEPpLOXVy2iv2Ivbud7OO6nRa
 UsSedtL8WBZIA/7zU2vNTakrAUj9FiHWt1LcCOM6Q7x6FtJOuLixzOdiWleF0BvP5/4Y2MeWKMA
 0wTjTjS2ABGt1lV6YO2LTEEu9YDZeQiIM0M9+f29H4tWGGdxnLoTxaumM9aNlI4aOrsW3sQSbps
 5+cSmX8gLr1uKlOJ+EKG5SP8GhImdRmoLsqdi6SLAaJWwOCNnBn+hmdbs4u21ZnYsZqJg8gQHRu
 HQ9TBUSn+dPdJS96GPuqSlZMt6dZ/orSbkdAlCBQU8kZeqpbdPM1oERf7lQ9duDHA/Dxr2qFWXn
 64U8asCF/5eiJml4ORQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX/rsewYmr3n/K
 PkCyErSnW+DS2tiM0YNG49E+MI9qTO/81hy7a9k1aUh3nvXWct4+SmS1lDDbh+lD8/Fe4CE7UH2
 nWetEUHu3C7Ojwh9oKGfI+ZAj2xTJRU=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1f69b5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=vW8Em88gJ0fmBBKWW4cA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: ldQuPAB4o4eU-gXcy44CB1qgU5HXjxqA
X-Proofpoint-GUID: ldQuPAB4o4eU-gXcy44CB1qgU5HXjxqA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140015

Core spec v4.1 introduced HCI_Enhanced_Setup_Synchronous_Connection,
and has had the requirement below for HCI data path since then:

  "The Host shall set the Input_Transport_Unit_Size and
   Output_Transport_Unit_Size to be equal. For HCI Host transport
   the Host shall set them to 0."

But some controllers violate the requirement and reject
HCI_Enhanced_Setup_Synchronous_Connection with "Invalid HCI Command
Parameters".

Introduce the quirk for such controllers. When it is set,
hci_enhanced_setup_sync() does not set [Input|Output]_Transport_Unit_Size
to 0 for HCI data path.

Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
Cc: stable@vger.kernel.org
Cc: regressions@lists.linux.dev
Cc: Kiran K <kiran.k@intel.com>
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 include/net/bluetooth/hci.h | 12 ++++++++++++
 net/bluetooth/hci_conn.c    | 10 +++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..50ba26f77b34 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -266,16 +266,28 @@ enum {
 	 * When this quirk is set, disables the use of
 	 * HCI_OP_ENHANCED_SETUP_SYNC_CONN command to setup SCO connections.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
 	HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN,
 
+	/*
+	 * For HCI_Enhanced_Setup_Synchronous_Connection, its
+	 * [Input|Output]_Transport_Unit_Size shall be set to 0 for HCI data
+	 * path as required by Core spec. But some controllers reject 0 with
+	 * "Invalid HCI Command Parameters". When this quirk is set,
+	 * hci_enhanced_setup_sync() does not set them to 0.
+	 *
+	 * This quirk can be set before hci_register_dev is called or
+	 * during the hdev->setup vendor callback.
+	 */
+	HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE,
+
 	/*
 	 * When this quirk is set, the HCI_OP_LE_SET_EXT_SCAN_ENABLE command is
 	 * disabled. This is required for some Broadcom controllers which
 	 * erroneously claim to support extended scanning.
 	 *
 	 * This quirk can be set before hci_register_dev is called or
 	 * during the hdev->setup vendor callback.
 	 */
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..1556cc3a2cf9 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -277,29 +277,33 @@ static int configure_datapath_sync(struct hci_dev *hdev, struct bt_codec *codec)
 
 static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 {
 	struct conn_handle_t *conn_handle = data;
 	struct hci_conn *conn = conn_handle->conn;
 	__u16 handle = conn_handle->handle;
 	struct hci_cp_enhanced_setup_sync_conn cp;
 	const struct sco_param *param;
+	bool broken_hci_tu_size;
 
 	if (!hci_conn_valid(hdev, conn))
 		return -ECANCELED;
 
 	bt_dev_dbg(hdev, "hcon %p", conn);
 
 	configure_datapath_sync(hdev, &conn->codec);
 
 	conn->state = BT_CONNECT;
 	conn->out = true;
 
 	conn->attempt++;
 
+	broken_hci_tu_size = hci_test_quirk(hdev,
+					    HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
+
 	memset(&cp, 0x00, sizeof(cp));
 
 	cp.handle   = cpu_to_le16(handle);
 
 	cp.tx_bandwidth   = cpu_to_le32(0x00001f40);
 	cp.rx_bandwidth   = cpu_to_le32(0x00001f40);
 
 	hci_dev_lock(hdev);
@@ -322,17 +326,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_TRANSPARENT:
 		if (!find_next_esco_param(conn, esco_param_msbc,
 					  ARRAY_SIZE(esco_param_msbc)))
@@ -350,17 +354,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 1;
 			cp.out_transport_unit_size = 1;
 		}
 		break;
 
 	case BT_CODEC_CVSD:
 		if (conn->parent && lmp_esco_capable(conn->parent)) {
 			if (!find_next_esco_param(conn, esco_param_cvsd,
@@ -383,17 +387,17 @@ static int hci_enhanced_setup_sync(struct hci_dev *hdev, void *data)
 		cp.in_coded_data_size = __cpu_to_le16(16);
 		cp.out_coded_data_size = __cpu_to_le16(16);
 		cp.in_pcm_data_format = 2;
 		cp.out_pcm_data_format = 2;
 		cp.in_pcm_sample_payload_msb_pos = 0;
 		cp.out_pcm_sample_payload_msb_pos = 0;
 		cp.in_data_path = conn->codec.data_path;
 		cp.out_data_path = conn->codec.data_path;
-		if (conn->codec.data_path) {
+		if (conn->codec.data_path || broken_hci_tu_size) {
 			cp.in_transport_unit_size = 16;
 			cp.out_transport_unit_size = 16;
 		}
 		break;
 	default:
 		goto unlock;
 	}
 

-- 
2.34.1

