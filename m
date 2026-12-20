Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794977;
	b=K9EwRAk/1sHmEmoaayEL4KAx8FkohaqY5gVkVGsMMAd0uE1oyDKqhE/yHV1+W7kBljVG
	 2zCV/SnsHH/udQtASSSqKp6fEduxzEJk5zTf2JWEMOcYGWgwalftp8ILqkix7CqpFxIKc
	 vw5Gr4acec1U5T7cDx2N7rWCCCgPLZ91k+KHCgk9vASDF2VgA5dAwoZz5QNViyHjMP81M
	 LEykIn2imcRVshGPDbzOHHyGkixHlKMUO8w/7bn5QoC3ZMF1t4X1OeXHkpSKycKGv8NeU
	 c0P6pysml5DNJXVHqkVhHf+kIV2NOeHCBCB6BI7oWZCa/Dkp77aEr89fXx1lSTbX4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nxs6TIijH2EWLmuSb8yqi6VRSHt/kQwFLZ5F1BNKg7M=;
	b=d92aMsm8yscm/xnqv3zrjd4ElcaBwfxPLUjZJCsyGwbiMFevKPNkCdkfGNRG4fzw4lVg
	 +zWNQOc9ghHP/xL8uje/W7BUa4zYt1AO2rGqBNpTqDD/fMazl0nyl/+IGpYs0vTuS7QsG
	 1FoHPcYySGx7KJj/kJdApV/F/ls9Z6L0vdCow+JXkflYyznB2GDkpCjahAoF5PS+j3zKY
	 hk6/+g1yEyRJkKN3Z2HoRKSPKa/l0w22dpaGoGIBZZOo+t/E4l/QoQ7Nw/8KfMCLT+piY
	 qMib+wUXyVdOGsJSqxRh4Ha+gipimMlGkBnAAc+l+t1kvTMcfSPeqsCu5Ibuj1JS5wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HlvK74W6;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B458606A32F;
	Sun, 20 Dec 2026 19:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B458606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HlvK74W6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797794976; x=1829330976;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nxs6TIijH2EWLmuSb8yqi6VRSHt/kQwFLZ5F1BNKg7M=;
  b=HlvK74W6Q52Atw/jrudCZK1nqp8gTj2i6YvKi+h0uOwuM2ggIht+v5YL
   BkeYXkfbTSNNaMpbg3VL0NVmG1jArefRjCi4gBjebMWUW2JjpD+5e+gef
   g+4hPMugsSLXoZeaXJQ5pRq2Ehh0gKiCBmnwn0hYNSZJTVIMwfgxcdiYT
   l65+aZkgEK0Fz0uoixknxciTVbXfxDU6sSi8gwIq3ztwHQZthHuk9oI7X
   U7OVohxfzTtf3JjPXTA7YVqL9iyYzgiy799pMeywk+JKUXEqBLoxBksDX
   ztEbM+r6endf7EOkfHjdJSJKdpYXszbquaWqLIxTpGR/14udyc7hOf6da
   Q==;
X-CSE-ConnectionGUID: koxgDbuJSKq4yJU/phfqZA==
X-CSE-MsgGUID: 7IYyAHKeShWP9XyFymSTMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6930755"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6930755"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 11:29:36 -0800
X-CSE-ConnectionGUID: Bo47cAmSRVaDEiDQBpNkeQ==
X-CSE-MsgGUID: l133AapNT86GlsCB8r3NEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18430372"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 20 Dec 2026 11:29:34 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfMb5-000000000rX-0yTX;
	Sun, 20 Dec 2026 19:29:31 +0000
Date: Mon, 21 Dec 2026 03:29:30 +0800
From: kernel test robot <lkp@intel.com>
To: Fredrik =?iso-8859-1?Q?S=F6derstr=F6m?= <tirithen@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>
Cc: oe-kbuild-all@lists.linux.dev, Benjamin Berg <benjamin.berg@intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to
 prevent mac80211 drops
Message-ID: <20261221032239.X81QOCNA-lkp@intel.com>
References: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>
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
In-Reply-To: <ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68@gmail.com>

Hi Fredrik,

kernel test robot noticed the following build errors:

[auto build test ERROR on wireless/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Fredrik-S-derstr-m/wifi-rtw89-8852a-correct-reported-RX-freq-to-prevent-mac80211-drops/20261216-234453
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless.git main
patch link:    https://lore.kernel.org/r/ffebe6f4-e8a2-4e5d-918a-d7e27ccddb68%40gmail.com
patch subject: [PATCH wireless] wifi: rtw89: 8852a: correct reported RX freq to prevent mac80211 drops
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261221/20261221032239.X81QOCNA-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221032239.X81QOCNA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221032239.X81QOCNA-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/net/wireless/realtek/rtw89/rtw8852a.c: In function 'rtw8852a_set_channel_bb':
>> drivers/net/wireless/realtek/rtw89/rtw8852a.c:1359:47: error: 'struct rtw89_bb_ctx' has no member named 'chan_idx_code'
    1359 |         struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
         |                                               ^~
>> drivers/net/wireless/realtek/rtw89/rtw8852a.c:1377:13: error: invalid use of undefined type 'struct rtw89_chan_idx_code'
    1377 |         code->center_ch = chan->channel;
         |             ^~
   drivers/net/wireless/realtek/rtw89/rtw8852a.c:1378:13: error: invalid use of undefined type 'struct rtw89_chan_idx_code'
    1378 |         code->primary_ch = chan->primary_channel;
         |             ^~
   drivers/net/wireless/realtek/rtw89/rtw8852a.c: In function 'rtw8852a_fill_freq_with_ppdu':
   drivers/net/wireless/realtek/rtw89/rtw8852a.c:2186:47: error: 'struct rtw89_bb_ctx' has no member named 'chan_idx_code'
    2186 |         struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
         |                                               ^~
   drivers/net/wireless/realtek/rtw89/rtw8852a.c:2193:25: error: invalid use of undefined type 'struct rtw89_chan_idx_code'
    2193 |         if (chan == code->center_ch)
         |                         ^~
   drivers/net/wireless/realtek/rtw89/rtw8852a.c:2194:28: error: invalid use of undefined type 'struct rtw89_chan_idx_code'
    2194 |                 chan = code->primary_ch;
         |                            ^~


vim +1359 drivers/net/wireless/realtek/rtw89/rtw8852a.c

  1353	
  1354	static void rtw8852a_set_channel_bb(struct rtw89_dev *rtwdev,
  1355					    const struct rtw89_chan *chan,
  1356					    enum rtw89_phy_idx phy_idx)
  1357	{
  1358		struct rtw89_bb_ctx *bb = rtw89_get_bb_ctx(rtwdev, phy_idx);
> 1359		struct rtw89_chan_idx_code *code = &bb->chan_idx_code;
  1360		bool cck_en = chan->channel <= 14;
  1361		u8 pri_ch_idx = chan->pri_ch_idx;
  1362	
  1363		if (cck_en)
  1364			rtw8852a_ctrl_sco_cck(rtwdev, chan->channel,
  1365					      chan->primary_channel,
  1366					      chan->band_width);
  1367	
  1368		rtw8852a_ctrl_ch(rtwdev, chan->channel, phy_idx);
  1369		rtw8852a_ctrl_bw(rtwdev, pri_ch_idx, chan->band_width, phy_idx);
  1370		if (cck_en) {
  1371			rtw89_phy_write32_mask(rtwdev, R_RXCCA, B_RXCCA_DIS, 0);
  1372		} else {
  1373			rtw89_phy_write32_mask(rtwdev, R_RXCCA, B_RXCCA_DIS, 1);
  1374			rtw8852a_bbrst_for_rfk(rtwdev, phy_idx);
  1375		}
  1376		rtw8852a_spur_elimination(rtwdev, chan->channel);
> 1377		code->center_ch = chan->channel;
  1378		code->primary_ch = chan->primary_channel;
  1379		rtw89_phy_write32_mask(rtwdev, R_MAC_PIN_SEL, B_CH_IDX_SEG0,
  1380				       chan->primary_channel);
  1381		rtw8852a_bb_reset_all(rtwdev, phy_idx);
  1382	}
  1383	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
