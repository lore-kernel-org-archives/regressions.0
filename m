Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996218;
	b=XVu+fbb+Z+8I5K+74y6kZMic/MYZNSPc4ZnXlddtPSB3uQ/dU8xyLY8sXG3GIGlYw2NG
	 /rPeq46134+n78iicBvs+8IlDaY5JC84sfMwjixPzz4Xg9gY35cd4vnTnI4P6keZM7MIr
	 goSsa+l7+QmHQUeGAVk2XcRJHKPJMZ3KyvpwIJ05fWBVRh9yinvMAoE16kN3ivezfUXPj
	 /f59A+lfzcWSRabkB3cy/FCe9oq+GVJj+Kk4NAHVnBMxEgqYbH/leLPWOmv5HH4mCW61q
	 3BXMhzxJr3FoKrxt/HqteWQG+kuAENCq0lzuu3DaQrsBgiRvKgTtd5xEWn/vZdDoZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996218;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=VovGAjh5bckJs3WureR9sHI9KnTzxdNubA1seCqKblA=;
	b=etaSQNn/nNCwcYEPiqZ0RbRBcvDc02t5gZ9JY0h4MgJQUZv2TiER2dfAEbFIbqqfKFis
	 3l4IWar+TieBZTtaGhEbCclTheBt00TZoixF4unplasjqyd0v3bHvtTWoX594G01jpAZR
	 Le/1OJ+gRer3G7HYQoIuwER5OVDiGzWTT/QWZaHX+WcrBbMOVWwHx13j19nxkimOqILBH
	 daSN7z5/j0ak5a7M4dfE3Oaub0jCajsLwOiNmcE8ByMeJnSwH7bfT0FR7A5YVBb6BM2i/
	 ALLINfdWocwYEnk0vnk57dz5AYpaJFRDrsaae6MML7oX6idlldRUxFR6TkZdjGD0IXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KLwgGF9c;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ABF606A31D
	for <regressions@lists.linux.dev>; Fri, 11 Dec 2026 13:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ABF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=KLwgGF9c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796996208; bh=VovGAjh5bckJs3WureR9sHI9KnTzxdNubA1seCqKblA=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=KLwgGF9cGy9oFOg7PyUkT+fdYgA+MBXGaQKCZO8/44JD6GDpbxAI05HELM8MNZlHl
	 D6IigNejtzHM8zjo1Lbl+Ri/4xmaHHND5JYmZkBmxe7N++AA9yycxsipRJfEy7kzUT
	 VZu8w4fU6f5o0k1+GGlPYuSETIAg7XjzGFDSS/is=
X-QQ-XMRINFO: Nq+8W0+stu50E5ovOQPFe/uTIoY9z4ygxA==
X-QQ-XMAILINFO: N2nZekq4carkei3JzXm9cKjQjKKuLUqW6DQiKfyFwZ4E3x0A9yvIXAq4TosGax
	 MwScOFhaW2XRSK+Z/0FL9B59lE5OLRL3tGbap9PvwCcs6Y77p0TzP7ImeiGkYl1NJitwp8TRYcBoo
	 /pILaEMWw7oqtKixuuPPAlaVlkTe+lTm73TVAcG8IQwMpzg69+rhe1lhmjmG3DtNsOcW3s79efnC0
	 ZOFVnI1qqGP4czFZJepJtCGqPLTHbVGSkOX6i/SS8ddZpnKh2KtqsZ5m5p+g35wwiMDjhACVDo2RT
	 9KD+9ovHwsqDuHPRA6I8erO6X+Xstmr7L0TFDsBYoMlM5vxuK+XPOVijOD1AzLhBpp84DGITjBh1c
	 PFwKf32z2M8x2D2nJRmnGlSEOGx5av9xYOPhkMAX+IgigYc2PklevdbdAKmV8VdCBPtdIn3VFKu/O
	 kOJDt8KEf2BSLfVTQD/v4hNI9zI1ckeJUYwk+rKb4tAM+cBncNZM5DP8gIrctt3Z9ZljYJ0zPyrrd
	 jvAjMLCc7GnRmaJhrhgA3MxcBeuW7KnqL/sDKPKSHUi9XxhxxsIZvbYI6oPOBeA7MlYfSra7eGIsK
	 OP9/NWFcfLY7TBGmlpq36TLfy71Kkrdhg95QMXwbZWV5/AWvIMcqbSe6BT91vZUBw5HGQAvrfMPm2
	 1MIQq5hGl605REWl3XgLXXlAV/yQHSTswiWnwnfs0QQ11mLkqD1sFXol4fqJcXi+WJcqW/sG+7tn3
	 XLPjuTL/gj77fLdXYISZAaV7EJmrA6snO7moKgG3ny10nVtOsJNhilp2MAms2bKspQnIyxYRyTBF2
	 8DZ2M7BuwPshKkj+3FVk4dH9eSYH0W/MRin96nWk6Ym74VFtw5NYatBfMzN4uqZwCDzDtf0dujkNf
	 hwvm6XDdiY89rHyaIR5NQH97838XEE7il4FGWoJU4L7zPtjzHW6y2V7Y1t8ZQ7Xe/H2y2Wt0E372x
	 7TzuEZhnoYpA+1nCwp9cvjTlb5mQWnP8QuQTzbDwxB0SwKcOt0WnZORaSqDFsYzQatb/clvB84IVE
	 0P8s6M7qXTs0tPiSiSNZrW9ydfmKmcznEmSMdcYL35n7HyPX7VjafK7p6pA==
From: "=?utf-8?B?VGlsdW1hWW9pa3Vh?=" <1156520991@qq.com>
To: "=?utf-8?B?UGluZy1LZSBTaGlo?=" <pkshih@realtek.com>, "=?utf-8?B?bGludXgtd2lyZWxlc3M=?=" <linux-wireless@vger.kernel.org>
Cc: "=?utf-8?B?cmVncmVzc2lvbnM=?=" <regressions@lists.linux.dev>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>
Subject: RE: [REGRESSION] wifi: rtw89: RTL8852CE rate stuck at 6Mbps and firmware PS failure on 7.3.7
X-Mailing-List: regressions@lists.linux.dev
List-Id: <regressions.lists.linux.dev>
List-Post: <mailto:regressions@lists.linux.dev>
List-Help: <mailto:regressions+help@lists.linux.dev>
List-Subscribe: <mailto:regressions+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:regressions+unsubscribe@lists.linux.dev>
List-Owner: <mailto:regressions+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Fri, 11 Dec 2026 21:36:46 +0800
X-Priority: 3
Message-ID: <tencent_21EF069E25D68E23B8A93580C2F51AE53509@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <tencent_362295FA19684BCF565EEF6EE0596F6D3C05@qq.com>
	<27e63000d7bd4a3381a3b116268a3cc7@realtek.com>
In-Reply-To: <27e63000d7bd4a3381a3b116268a3cc7@realtek.com>
X-QQ-mid: xmsezc52-1t1796996206tcsznfoz7

U3ViamVjdDrCoFJlOiBbUkVHUkVTU0lPTl0gd2lmaTogcnR3ODk6IFJUTDg4NTJDRSByYXRl
IHN0dWNrIGF0IDYgTWJpdC9zIGFuZCBmaXJtd2FyZSBmYWlscyB0byBsZWF2ZSBQUyBtb2Rl
IG9uIDcuMy43CgpIaSBQaW5nLUtlLAoKVGhhbmtzIGZvciB0aGUgcXVpY2sgZGlhZ25vc2lz
LiBUaGF0IGV4cGxhaW5zIGl0IOKAlCBJJ2xsIHdhaXQgZm9yCnYwLjI3LjEzOC4zIHRvIGxh
bmQgaW4gbGludXgtZmlybXdhcmUgYW5kIHRoZW4gcmUtdGVzdCBvbiA3LjMuNy4KCkknbGwg
Zm9sbG93IHVwIG9uIHRoaXMgdGhyZWFkIGlmIEkgc3RpbGwgc2VlIHRoZSBpc3N1ZSBhZnRl
ciB1cGRhdGluZy4KClRoYW5rcywKVGlsdW1hIFlvaWt1YQoKCgoKCuWOn+Wni+mCruS7tgrl
j5Hku7bkurrvvJpQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4K5Y+R5Lu25pe2
6Ze077yaMjAyNuW5tDEy5pyIMTHml6UgMDg6MjkK5pS25Lu25Lq677yaVGlsdW1hWW9pa3Vh
IDwxMTU2NTIwOTkxQHFxLmNvbT4sIGxpbnV4LXdpcmVsZXNzIDxsaW51eC13aXJlbGVzc0B2
Z2VyLmtlcm5lbC5vcmc+CuaKhOmAge+8mnJlZ3Jlc3Npb25zIDxyZWdyZXNzaW9uc0BsaXN0
cy5saW51eC5kZXY+LCBsaW51eC1rZXJuZWwgPGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
cmc+CuS4u+mimO+8mlJFOiBbUkVHUkVTU0lPTl0gd2lmaTogcnR3ODk6IFJUTDg4NTJDRSBy
YXRlIHN0dWNrIGF0IDZNYnBzIGFuZCBmaXJtd2FyZSBQUyBmYWlsdXJlIG9uIDcuMy43CgoK
VGlsdW1hWW9pa3VhwqA8MTE1NjUyMDk5MUBxcS5jb20+wqB3cm90ZToKPsKgW8KgODQ1LjAw
NTc1MF3CoHJ0dzg5Xzg4NTJjZcKgMDAwMDo2MjowMC4wOsKgU0VSwqBjYXRjaGVzwqBlcnJv
cjrCoDB4NDAwMAo+wqBbwqA4NDUuMTAzNDA1XcKgcnR3ODlfODg1MmNlwqAwMDAwOjYyOjAw
LjA6wqBmaXJtd2FyZcKgZmFpbGVkwqB0b8KgYWNrwqBmb3LCoGxlYXZpbmfCoHBzwqBtb2Rl
Cj7CoFvCoDg0NS4xMDM0MDhdwqBydHc4OV84ODUyY2XCoDAwMDA6NjI6MDAuMDrCoFNFUsKg
Y2F0Y2hlc8KgZXJyb3I6wqAweDQwMDAKPsKgW8KgODQ1LjEyMDQzNl3CoHJ0dzg5Xzg4NTJj
ZcKgMDAwMDo2MjowMC4wOsKgYzJowqByZWfCoHRpbWVvdXQKPsKgW8KgODQ1LjE3OTEwN13C
oHJ0dzg5Xzg4NTJjZcKgMDAwMDo2MjowMC4wOsKgcnR3ODk6wqBmYWlsZWTCoHRvwqBsZWF2
ZcKgbHBzwqBzdGF0ZQoKScKgdGhpbmvCoHRoZcKgY2F1c2XCoGlzwqBmaXJtd2FyZcKgdjAu
MjcuMTM4LjEuwqBUaGXCoG5ld8KgZmlybXdhcmXCoHYwLjI3LjEzOC4zwqAKaXPCoFsxXS7C
oEnCoHdpbGzCoHNlbmTCoGl0wqB0b8KgbGludXgtZmlybXdhcmXCoHNvb24uCgpbMV3CoGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LXdpcmVsZXNzLzZhZDVhMmNlZWIyODQxMTE4
MThhZjZjMTY2ZDQ2NGViQHJlYWx0ZWsuY29tLwoKUGluZy1LZQoKCgoKCg==

