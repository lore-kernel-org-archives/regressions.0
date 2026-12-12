Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117460;
	b=1xrqY/1l0Pp+vLu1/oBz2EAYA3gboJZRajmsC05Ulv0MQY+kEXLC3LTnNDB1BDUZw5sm
	 fiJ+Oa30vg4cM8UdoKXeBZR+OumfSLc3tfV7Yfd4YJf0hjz8/0nWZ1gkvNgaKkimGTsqm
	 cPwLR5pgAI2VHlsxYqpBXntoXlOGTUScd7/XocEFQVQl4B6/26qxt6TZyYPjBdZ42QB6E
	 EmSiVnRGjptBEJj4/sDbkIHxNyAiBdKi//mNT/BM964FEuuPa+ZDOK/CvHOym3spaYNG5
	 u65jYqIfT9LhvM7nXNqW93FOPSQvFO5bui74IQpQ0KsQKhQP7BditaR6PdqXDiST8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
	b=v+/CO9+kefsXV69nnubTJgHLT/W6cVVVkfOyDQnZ2HHlWnms7eldYXZXI54zIWR1nZP3
	 6ZlwCwMmNOOglWJZrMli/DAyu45UBOfrFLhAEIkVsY/rE8dq1Aeckj+Z34TEiqTS2vu+/
	 Vpcpa5tIMlCual06iMEVU5v8Yu+rF2b3bV0IIe0st+bLInic8vaG4wVoAItAt4O/sGi0b
	 2wpe+r0g7lfrZR/zpP0HqBjNFZFSSqbIqxDq2Qyy5Yj4q3ra4x9xHdE4q5pnQvvGPC8R5
	 FdEID6Tdyz6ZYhm73wXAKHnki6i2r+HAkYXYdHBqVjuO+Clk8hKIh70nGeb/mZxPR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W53x4oJP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106A7606A31D
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 23:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W53x4oJP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTk23101184
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 23:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=; b=BflPAd9Om65/T06f
	tyMHIR8mjT7K59i0a2MZLDNBFEHPgCVvl8Y6QhPJaRJsd+RKaGCw+LsnaIxHe7PX
	6QfJME8w4JUL6Ch824wIqrzJcqfk0t7rYMqEVBDtShJKMeJ8bbCJQG5SrRcXI/KU
	4adyNf4SqBCpC895jBskNandsBw4IKBNqbSSyi4V1b9J9LgdRhZnQAfRVEBonU4Z
	VQd0BoNabkCzJI5qM+ezfqL8qWDctfBU77w3LyS2IMkNFeiJiuZI9QgkCcHnPVSa
	OgO27hW1nsn0wHV8J/dXJSmWjf7dJ3nSMcbS5A/qH+iQxTnDquyXj79Bc6p1+BFt
	+Qe/iw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsmra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 23:17:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso53895885a.1
        for <regressions@lists.linux.dev>; Sat, 12 Dec 2026 15:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117458; x=1797722258; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=W53x4oJPd6or6QPEfxx8o4Vb3xsOIW8C/ImWQDswAdAzevROUpENL5AUHKlpRDsd4/
         3JGw6uZm2rZG7MknorH+PX6AdRGyenV5GMlOchPLvwgFvYWs5o3y+OacbUGWPLPtQWzh
         xOTfEm9F+R1+R17w9kC6l6rI1O+lbqHjzwrHgp1fo01zGBBhS8B89mDFVKdaH4GKdBUB
         cUUQ3u8d0qHOFNS7W6CvD9VMFwcTD9OTTh9iLrBHJh7pojLDhbNka/GhK835NBnXSwbH
         tFBWGdenNMY9sWCce8N3esEtnROaLv+N3dwf9tYMxjUf7gt7qf7/sFosxoZDWDUWucsx
         /osw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117458; x=1797722258;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=sB3vYqdqb1JqE2wCWO7aiKdj9S1CMYjCbgysyTBNvu4F6J85gQl9NACLL1EXthBCze
         GbILlm1cvDoSzsZor//+URtvtUrSxRKl9sx87VaVxpGpB2ODhopcZp11iK/2lC6c9Gga
         /bSwslDihaSPuVl8RSC678+Dh+eRMWudCSm3HkJ82uXKay4QPY0iExuc+vwJJ4/hRPvd
         r4665VvJmXG8Fx6h6oAf1YGKRq4oPqWgEQpMv22V7Dhx+qxKPaevXsTkaW6UQsENQHd+
         E2jOKSSqR/LBDJqek/is3z20VpJSms3Jg5fGoIbj96z8to6ANSd6NXFGH6fYlfSiSnYZ
         10kg==
X-Forwarded-Encrypted: i=1; AL+hErEAEe/wzPct5/100eaM39cCitnYJmau+czb8o3eWiSO+nDTc+EMDrZltnAGI8yhszXdmBwZdcz17jXrgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z81mdA3AaVtjEwDCFnnSpBoOa0c4RAJuLsQyqdMgo8JIgXnb63j
	3/CQydg2l7qm6GjvcicQJRQ2t3NygRb4oHNI/ib86L4efY4bzGc4ImbI8IvrfbsBughJNMFE8j7
	G/hLu4Mvg2FNDa8BP22vMIEAyCnYc3IzayKT6khPD92dcU1dsrlAe/SfoPmfQHNxU06T+UHSGhA
	==
X-Gm-Gg: AZFdTZcf2M5HxaogfoGNW8tLRKno70GtZ7GgvoiomlvzrOe2fDFa4ssTV57sietPQcH
	ckVojPAdD0XhBHaQptWzQ280skWunR1To2TkOFeUFR3WGGx4FfPLhu6gHjRZQBPWQXXp2aujkjX
	Osq/UZX1iC8OyyCh+bDr5Qcxc/BZkBa7IL3l2YyW7mfiWA9qSJAUiJ/k6witk37O2AgLn34MTKn
	0SGXDw8gbYf/yqz93kx6bcuhlv6q9U2xXliJ7MycFgyzLDaJei844+yFnIZT5cUMFeeDBBDwv10
	fCZ0ia9gelqM4vDshFQE42to1/a9l+Li8WWGQ42T0c4uGwSk+8iRcFSiWyXkojZGrbIq20cMMOM
	XRvH6gXISWDrviej2Rb/X9bSMWdEvUoXsuVd1FUIyl+P0TG6H04liX8u1TBvlWBfWPSxMiOSZLn
	YzywafLgRzThFmTaldSA2YMt6Q1FF7DVebTFXwkcKu0n63LYCZb69dgKEOswBp4Q==
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611476185a.5.1797117458145;
        Sat, 12 Dec 2026 15:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611472185a.5.1797117457673;
        Sat, 12 Dec 2026 15:17:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Burke Cates <burke.cates@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sun, 13 Dec 2026 01:17:26 +0200
Message-ID: <179711279305.3092400.592821803679941005.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9a5hxHUbOY04
 9E+ZHU/5QKb2U2GrU5RMK2ncpUVce312omTjMRjSy1rHwwT6JzDVTS6KNkCu4Svw8o+en/T9IDM
 acK/iEoN2lf0BtIVywiOp7Tkfq6g8l7zrEVCph60rBlS21eMiYUcsur4sZfe9rRvfJ8xipCaxhK
 N6sXLr5sFVFobiCkZYrnD1jsdlSFW4SHfRmdoiOA/v9nSJIcCiqp2q+ojgYGzfHkAJQWIcpFOd1
 FxN3m1qcZVwibTLpQ4EBulvRR/ZddIbDE8xEgHpVac5YjIEmTO1LSZQsmgps5jO9riBgimwgNlj
 en2Jkl35FSXywnMN13EvSU3UQwyuLtAfxOVlI4cSDe6nsHqA1GjtjXwCxKcRWrpSAH9yRgTSbmk
 EGwiDgNlTmT5rQFOqUn7iByNe5R3XYx11WqftvN/AZYp+IWianQMX3zlULwSU9lW03fdKD6KO5D
 4BOq1HqGCGRqPDksKVw==
X-Proofpoint-GUID: IeA-CJWznVJdyQry8NSv-wjYG7wCGkjn
X-Proofpoint-ORIG-GUID: IeA-CJWznVJdyQry8NSv-wjYG7wCGkjn
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd613 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=M-c3rn-6vUrDj3x2vqEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2zMtVK0zt6QO
 yIYi8alxYpHnzH7+iRDy6ghuhE0v445yhFuJ0BaTLr/xQr7i4bhonN7ndDU2Tm5ldqfvZLwIETj
 g4tD6oblKvx7rxmV02ybxHgS8oDahA8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 03 Nov 2026 23:20:48 -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: skip the link teardown after a failed enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/190629f1cdcd

Best regards,
-- 
With best wishes
Dmitry


