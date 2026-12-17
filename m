Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500000;
	b=0ROSxqjCw6oV7anaMhsq0Nu80zV3ACZ9wzOsHqtI3TrVsA+w+OHT4plric7Fl+jbFw9I
	 uE92zqgyUn1TFnQcw08fKbRt/CDkdGwxB8OHv97do5e7YmIe/GhQgnC0QsP3SJZKJsi1e
	 0wufupu5kFWlo8TvWsK1aYO7G8/n2Y5L+oWJqTkblKFAgj09VOoo5W66TdCalmVcKg9N0
	 CUZ2dr1vAj/g3he8SijH/hhA72Gp5CJRb0VTiYrDLNj83xjMdnBDMe9hOoh2bpKWh+8Y3
	 nqMJhTBWtDlwGYjDRZvWAS7E7chCPcZhvp+O1goKQmIy+CAjJVebgZOGNGBGeiYQs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
	b=MAT09hD52BsDMysmm70l3JSDTOilkNHnl4CHlomTVPSbJqW1TxBwZVMKvnN9NcFxclkS
	 0nT6UKNyXVDkWgs31reSPxK5BRmk7Pc2R3W+/LUXfeNSblz2jTKM1D56gFtQtGSX67WdB
	 jlc7HtWiO589fP3MO6cD24NA2WfkZ9EysmrRbzckWmBqnkg51dijmK7r8DwRFpNdlM3E5
	 HvNqsr7yAomlIPhP20P41x0mG887JDdr4W1M/mNA+H22FsEm6fXjxkRGv7GjfIdDRh2L4
	 KXHcVf60H7LnTX5ilEKHgqmMqTqag4erxrk2MPuSTsr1vpeQJJowRR/phR5tvLChvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1DkAREG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1932606A334
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1932606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1DkAREG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cHLp2773097
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=; b=hGx39sPBVGjpHwuS
	GDn1DwpcZ1ds0hCVT5Xd1VU7L8KpPWMrSd6CoNHPMpeDQiVQ8B2bDxPNLdN4iHED
	yPzLX9+sDr1vHGXShRcxGql+NG7wRvyqrH4tksGUavYvLbHBnef9jxjnpOa+cuSV
	nT5nSJptf+wMpTUS63iAftOWSpWBUVrE03EN84uVH9dhS6EJWKvaZ0ncwvEsMVI4
	cNpG/OoyuxhhyeuiRS2KMqLgnkUFPrLw41jy3WMDRwg3D4HTXxR1Ddao+KfSqNc4
	m8QTQfj4NoOkyREtCaPKbkbF9XDmJr8TwLRtAiULWShTjlYoNPEyLpPbHVBCT5Us
	nXyZmw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e370j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 09:33:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so713611cf.2
        for <regressions@lists.linux.dev>; Thu, 17 Dec 2026 01:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499998; x=1798104798; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=i1DkAREGfo7vbfDZSZ8dyfYmyw+LEPyLes4esedzbgq9qMWcggu+4W834mWqoV8ruu
         OpSQ3K37/mDQvEZWLJgxLh+6H/s4c+jiE4VNBljbQdV8w6OmVGP3ZWyVaeLB7YWf36jA
         FVfUZhBzzegUJpOcEgtw58AGgNfiV8pxgrIgBUuUrK7XOksBnzh6R+vauImUumgs8okO
         j191Mb1npBDz3vNcwL3Kva3Ekbk35mQpUrMVUEJt1ke8Wz9/UeQYt0v5BWLgDa95Y5e/
         +MYdCPvrtR2Dsl/CA0Yorbsqh6unjosl2qccreg6KeCx2RJAQyin6vp3Ykc8gFVmi1V7
         bh6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499998; x=1798104798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=lsfzC9aGfzLDqI/50vvquADRBGbQoZtgg3wmDStYtgXHRIUDeg33a4fEK3CbnzyR0p
         fGoy91kOfa/VggwyUm8fYLOi99utNqrdzvi851JTRwfRpLC2Rm1GIH+T2eclIxr4NyhP
         IrhL2olKKUILCy5qHQiNyt2U1o9qFMH9cem8QTlVE759udIwM4i8vvVYx8deIywQyduk
         snvSC8520SMCWwFtWa9y79Bn5T7Co/AAmKk9NeAYKFPRWwISGjE5XTyqTBdu4wngP7hI
         DIytCNsAw2nbag5ObnZx/4edUoMMOzDjiY2qbpkAwWXyv20O+IdWTB2ljchEHl/P1b5o
         WlKA==
X-Forwarded-Encrypted: i=1; AL+hErGLKEuJ9tplJSD8+wpAIPr8d5zC4T+uwkBUaofn38BYY1JInhTkgeX+J5gRpdnj4wS+CV2DX1braYGv9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFOOH1YbxoI9pn1Kk+xdUHfgudik9yywJivnW6VY/V3tl8GMWHe
	r6H/xK1yeH4cID8pvxJo+Wg4lGYvZqBiYpPC5P2H/jmbnbxHG5LSynvhP+VonhraMM9UPGBOhF7
	csXliTyKrrGppg83S5o7fKN5AmeI40O34BnFei5Y0e2xR54IbNkY1OkxMS+vtReTrXQ==
X-Gm-Gg: AZFdTZdctxP6dU6GoAAu3IbgQ3dj7rsT/RuLvACAAh/jpipd60aPp8V+GKsP+75tyfa
	oUQmDltpWXv1Oo33MM8+mUjozumVaLd7fGCUmdYx6syzLAjJpJ8FKmsI9Kx5GNrC3UmFJoMKy4r
	iv7zexj30NtKqF6y70+1AXS+eIywxxRcjPhRtH6xOEURZRlRopbblbtovQFqGmF2z/QBByMk6cE
	tH52234NDsXDCrihPzv0Dz34GLYhhrekaHQMHu6k774DPuGYkttOG10EEAi4lVqWf5lWPxVa9B9
	6B8gDhvf/2OhACwfz6SoXkwdRK+ZRcu5KPFmT4eiLlM0QL2XDTVNeQkFJ2TmpyorH5dyWwGO08D
	H+bRU0O+8poyyE773VSX1pmA7ZmFxpBWID03dooFX0q9g7H4fl+sYaG3IEzvKLDOCGj2sczMCXE
	edcsiaeg==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925951cf.1.1797499998145;
        Thu, 17 Dec 2026 01:33:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925451cf.1.1797499997477;
        Thu, 17 Dec 2026 01:33:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm53604066b.23.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:33:16 -0800 (PST)
Message-ID: <77006048-bbd9-44a7-a468-89b4a97b534b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:33:14 +0100
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before
 sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <rob.clark@oss.qualcomm.com>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
        Konrad Dybcio <konradybcio@kernel.org>
References: <20261021080517.2161-1-okerixx@gmail.com>
 <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23ac5f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=uzq87I_vzesIHzksNa0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 79OZAWvGOLOL8YLXWUyC2zyS0ydeyr1G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX10dQWI0/SZgm
 /qQk9Od6h9l3r8zI8q+IZvXahGgbmbYXHaE/a4Nq/CPusa2jWzC/LNW8XYbXS50jKebFcxTS+/Y
 fqRUu8lv4RUwDgqfw+Pql+ZrQ4KuhTM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/qfTeBlbHS4o
 YDWEW+1jFOSMCGh4iN2j+y4zx+U4cvL5JbutHQ79xSnFk4OqUMdf+bMv4zegHQ8HIblUjuTHBJd
 BEgUfDXRifP7V+ji9lkAmdoLwY7J88hqcpU3tfMPF9z/nTG3QBibulBHfHBWBsIKrP9fyzY1w9w
 t6e3EmBfFUHIFKOu721kaFpeKWPGuCJZD/kn62j1Lhynngm+X1noIQ8QJ6poPe6sUu9OY218GSF
 cnEykquTH1LCmM81bewYvnrrYpM3XQeNtGJI/P53QB8O3RY+ErpeoentYtSz54AiouqkgEzokwd
 ZIFJkl8KaQLV+OlO77UqwC/gyS5SA/YLk7LAQeRJjpQC4HbnhEBrwWyy+HptfEpR4Ewrd4a8IDx
 r8MMKloM1hYHt6pOoICZMBNmEY9Dgod/zV6NHTgF/MsviESio0daVDUR3cfe8F3b8Kxu6rfsoIq
 QRiaTC251C1ZiRXSafA==
X-Proofpoint-ORIG-GUID: 79OZAWvGOLOL8YLXWUyC2zyS0ydeyr1G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1011 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 11/13/26 6:48 PM, Ulf Hansson wrote:
> On Wed, Oct 21, 2026 at 10:05 AM Oleg Keri <okerixx@gmail.com> wrote:
>>
>> Until rpmhpd's sync_state every vote is clamped to the highest corner,
>> so that hardware the bootloader left running keeps the rail level it
>> needs until its driver takes over.  Nothing the bootloader leaves behind
>> runs on the GPU rails, but the clamp hits them anyway: the GPU clock
>> controller's probe runtime-resumes and suspends its GFX and GMXC
>> domains, and from then on both rails are pinned at their highest corner
>> until sync_state.
>>
>> On Glymur gfx.lvl has 14 levels and the clamp holds the rail at the top
>> one, 0x1d0, while the GMU's own performance table ends at level 11,
>> 0x1c4.  With the GPU driver and firmware built in, the GMU boots long
>> before sync_state, and its CLX DCVS calibration does not survive a gfx
>> rail held that high: the firmware gives up with HFI_F2H_MSG_ERROR
>> 0x007306c7 (ResMgrCalibrateDcvsLvl), the first HFI_H2F_MSG_GX_BW_PERF_VOTE
>> times out and the first GPU init fails.  On the Lenovo Yoga Slim 7x
>> Gen 11 this means the compositor cannot start at first login.  Pinning
>> gfx at level 11 or 12 instead fails the same way, level 10 and below
>> boot fine, and pinning gmxc alone has no effect.
>>
>> Leave gfx and gmxc out of the clamp: they have no bootloader-configured
>> consumer to protect, and the GMU votes them through its own RSC.
>>
>> Fixes: 93b6c8d10fad ("drm/msm/a8xx: Enable CLX feature on Adreno X2-85")
>> Link: https://lore.kernel.org/r/179248663855.32151.9955864156939592299@gmail.com
>> Acked-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> 
> Applied for fixes and by adding a stable tag, thanks!
> 
> @Konrad, can you please confirm this makes sense, at least short term wise?

Sorry for the late reply.

Unfortunately, it seems like it does. I'm really unhappy about it,
but it seems like there's not much else we can do.

Konrad
