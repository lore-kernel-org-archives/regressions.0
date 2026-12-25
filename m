Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222749;
	b=hzKFXW8F55gai5DsJECvTEsAMN4cBKI2rHE8YQg/KGBFe+hqiEENdoLHVh8lj4mMr1Eh
	 TmstaL2vNIWepJgK50RiShXlp124toc21oeg9sWe8Oi0kjdsTGZ+XnCNch7/CG+qgmXwo
	 skKiQxiKPkG7kMCHJwOeNuP8DPn0GiCKdb/4qMdUGGCLLLHyf2MLoL7VqlK5kfFLn4V4b
	 z2NLTF3I6YCH6Id62zGcDZTb+4Bb5KXK4bTCiS13sIM/VXRVHYvmk5MMIpDuujedemhO4
	 90vINAC5wkta8S/MO+nNhi7J1wJUcDPP13WDvuCTlAJTdhTjucEEh2J4ZxLYEw56mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
	b=O2cAMwtAazEfNejvTkc8rYlHVGvkot6ojJKbUGFSSQ+m34YIMw+WJaDPJCt4Tt7Oij2C
	 gBLEAssA+NlXRKqfsxc7rSddMVIwGhlc7xqfxI0gMdzUw+a9vLBADoC/hmBjcow8SVjmf
	 ZmEzAMYLkhRSNrTWcLfwJAVtsH3d3BX7+oi3GXFGh6oqLB7pOTsRGn7Pik2pAWvWtwCzc
	 7CsmGxDxaLm6QjimwewKWD8smMmZ3ILW2u1ANti+Wxcr8vdxI4Iv18joIc0dXDL8Qj8N8
	 FQeiMVm8V5BYSO9dJ80xgdLMmuAn8pey2fUlIdlnP0y9Ssqf9zE+GXpI0hhpa+2yW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZOBIWsZg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A54A606A31F
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A54A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZOBIWsZg
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1HEh2519255
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 18:19:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KLqqJUoQioKM3Bx6kavIr6C4
	9cNmDoae8Mec/7IEuJ8=; b=gTWSlBPHc6Rn7PgWTe/1sbIKEve0frEXfoe+zD7D
	/GDWVKJVYCBtvLwKeiAfjTAaram5Ow7OiW+amIULrhTn60nPdPeL37bfrCqu+tUv
	pBR4wJEMHI9psYRiOemhgDXsa1rUXn5Q8ADXoDuM25sLsySUJf8DbO3yYcvwzDDI
	/DLl2PqRG8lW3F0g+kCnTNZY/Pe+ZYQNdqZg9TeDN7dFjDldmEuDFUS2Wj7mXZEC
	UUXxm+1/XXzUWRtV2HS7TNFmc8JgnytTesg9uZRNl/LmULhk4Gn+psTeE6Ab9CzD
	KB6k6xJvP8r+npRPO6187hFXWH3VSBo1XFPHw/7iKQz48Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v1amg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 18:19:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so14459885a.1
        for <regressions@lists.linux.dev>; Fri, 25 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222747; x=1798827547; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=ZOBIWsZgs980D78vbnBmrmrsS5Y+OYDObAz9CIMUyZovlBNQ+6f7fuUncNq+exT3nC
         RyOzbW/+qgJg/LZbidmL+lGeA0i9q9hsIK60iO6AczadPmPuU7bkp5jaP711plYIud/g
         Yw2uXlNwy0n9Iyl3s5U7Cj0Es1GHXI4uLXvYwHZZe+E6/fI+guhj5b8kpI0alkR0uzew
         MYDtb7034lRqzujZ06CtL3kOBcLc8gR7X+sMW76qks7IPMi900/m6mamlk6OP0XR4rnQ
         K5RmRONc13d0cgDS/ZqXLW323r+Rr74teR5mGnlhlH1tsPhgjpCFxMydnvh2WZwzIh29
         v9Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222747; x=1798827547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=thfOZYzCh2v7aFF/zGR7rz+jjlphKPXXx6MG/20F6OvfJfr87OtRsAkZDrtQ/O4fQc
         qh/+uwRRTU8dHVBHodyLmBoHAC1wBCm3wel+UasQSDEj9FNGyM25FC2vcA8I4zH7oMJf
         l3yjX9mxRIBwWnczhYYljwa+0m0wtWM2UX1pLYXBXKbjvWqa+tO72XPl2SpK3uR632Uo
         38a21fYz+5dWTASGphuWX/kplKL7oxS/0Zc4ME86IiFgJ39nNjmPm4URLjeo4jyaV/IP
         4RGJKLbnoiZgVECcZLzh+uT/C3EtPo1XXlYFb0Wj9mxbCrvCej14TPf/gslZC06o6tRL
         rQfg==
X-Forwarded-Encrypted: i=1; AL+hErHsvpb5jYo39E+TaN+gDmNTpIvKD7RnsM2k0d7ReasGmsqC34nJ65rb5iUyBO4PHMWl9vWtXgv/hYZ2vg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH/Z7mbeel02Dw89FGBWA5qpfGT6DlL6fSrwAsXrmC1bJqUD+b+
	u3/DiXzom0jSpk5EObDCRVN0KGQXipCvBxJkY+leJf898x7DSiEG4qVXH4B+Cy+hzbvheM4KVg0
	FuWlWQfY4xot2Ns7HuIWf+5rNjZJAha1VzQ4kBQkCtX57j7pWYlt+zyFHANttcue6lQ==
X-Gm-Gg: AZFdTZdrUeM+GiD2wI2xvceL5XNbtxov88aqjrbZKJZXRp6M1He6XldJYYYubf8sXJQ
	mLxIDTQKUJotlqqGqwBC0b/SsIQvWtkxBGuvNGJLJigch1CecaryFChTq2lNTvhG5UaioGsCFyW
	8Yk3Ix/eDYgAUidGa4/2PKJXPjhY5EcC8PbvNWsT16Kj/rvGuFBm80+XIlveZxyEDJ7YA6W55Ke
	tHHM5pTltjm6rM59MZqvRKhFjxwRAhaOha7r3i2ZjgDIyWOm6ykzH13j8DuVcDAGmb6thNfpGay
	CXKor9b3b9nt0WwTHca7gQlYIi/vRS/u8ZMTjXk8N3RY7ZWs3KBku2p6wCMEEskqzZKmlCUoJNx
	d2TEER1FldjmQJ9ylajY5fDxIyISYMlu5folSsvsOlhUILAgaZjDvMTEpL+TVm26pdJEuuOyXQL
	rQHBZ40CrMeUQqh0VMdpQl398cufpOEQaL2Ys8ZAR7D9smCHEQpMN6W9jC8arZ/Ax773WL6+wO
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388960485a.81.1798222747570;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388955885a.81.1798222747143;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2557cf846sm25698761fa.23.2026.12.25.10.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:19:04 -0800 (PST)
Date: Fri, 25 Dec 2026 20:19:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates <burke.cates@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, robin.clark@oss.qualcomm.com,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
        Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <3jhunpvvr44j5ubthy56j2yktvgbodhyibcrz65expluomeli4@sqlk65pwhkko>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
 <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXwXhep2iygfQQ
 3OFJCOCJ55SYHJA1OEw/er2VuAS46YYLOTf3XeXHTrbtTb7SDp7Y9NI2AlGOOJe3U8DAPtKO/He
 8yA7Zf6K1O+V5Y+ZhaglUdi5NPSrGOc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX+188s2c+2s7A
 xjlJv/wSyfY5B/6BHc7YJY8XEcNvnrd4qLjqkrBVVkdO/3FbfxTKXT4UoxqOj0EgJiJg804yuWZ
 /M4e0246TE997076q+tCGcIaMhksgLyWzeqsfJAZ8KUhQI4ow9I6IPsBEXo5OqiacDenCoBdCoL
 3CcGKN26rMlhdOlE9PpaiCXeEagvS/9mGJrp9nB2xIvPvlIu6wsWAUrRmei++SqOw3e95gc3ayP
 KtCvp/UhPFtiC0Ar/w7irSLRyJuChk3S5GfafcsIHQtCWDCKXPBXxW1XILyfUSqCihCbjvHHcB+
 742EVRmuBuXBi8M7ar4/NzDmmDWp2PcmQXjZSCjFjMsAiJ/eEVC/24F5z1eNTETT4E1hlPCRaT8
 87OsMVgv8LYFNk4LtiVM8WbhVMlWLkfP7B8+6MK3Ojn1ISnn8/ifLeI/bPaQ2yFwi5i/qGpQIn1
 6gLg7tHYu6ySoG1OYlA==
X-Proofpoint-ORIG-GUID: 3Y8Oc6ivX2nKP3QI_MRIo0M__MQKWLWh
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2eb39c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KOsBq0R2AAAA:8
 a=edmAom6DnboRwdwsD7UA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-GUID: 3Y8Oc6ivX2nKP3QI_MRIo0M__MQKWLWh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Fri, Dec 25, 2026 at 10:19:25AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 00:28, Liviu Nicoara wrote:
> > On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> >> A Tested-by would help if you find the time.
> > 
> > Following up on my earlier status note: the organic
> > disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> > patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> > [...]
> > Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>
> 
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

It should head to stable once it is merged to Linus's tree.

-- 
With best wishes
Dmitry
