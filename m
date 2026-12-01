Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106919;
	b=PXe1L3XY4euaaqi9U+0GqZx3l5wRVyhVDtM2kDPcIM5Q0ZyLDZfFYXK6Z2Wd+y5wVZj4
	 0jC46WZi6mKMkVZvHZjkWoeZrTlMpq5aAbB66lqiPD/jobjmnn7bbDvXoKY7gaq5J78P1
	 paV4dfCh0Ev/Ks38RyQ0T5Hvjmm64VDTwGeJBHT+F3iWpyufbEoaq4KuWXA/f6Zz9xxg6
	 LaFKUbaCR/xwQbgW1NPhsqr9j1FnjwR/XrCJ8cf/OpJ1so0ebRH/3nJuprcTbZ6Ud6wlQ
	 4o8TWDyJoAmo3j91r53FG4pxD22qt96CL6ZvGbKZv/BG3lEq5gAoyfHpxkVjMyaZwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hJi9Sb5oH82OEUjh6gwTdFfjgZSCD9AtxPlp6Q3QneM=;
	b=ihPCTRDOLLs8Pz3P1NAVDAjhL67vqBHMmo3LApo1pywK5mQQYUPUTzpigropnMRnQdvc
	 KFBEp+gHM5C8PNF41bS4MP+YHuxKerxvrjcOHk09qSNmzUusRrJ0J/i0sL14XbRfJndg1
	 61Teh4cZSlaF8lPiSMeDmEybUnsE2ET4lEz7GJQLiicCfh06SPP19dYY3F8LihCe3gnIh
	 6aT7b4IkeZ2HXsbWwpCuz0zRMyG5f5jadrf910Wq09IOBpnBwyh/x62VZN9aZkuoealF5
	 Kzy64Xl/vvyc3/s2BOB4YuhMfsCrYR0UH8W8N5H+IcmEOxu1gbV2+xwxahkrJVD0Smw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0WTznD9;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673C1606A325;
	Tue,  1 Dec 2026 06:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H0WTznD9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796106919; x=1827642919;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hJi9Sb5oH82OEUjh6gwTdFfjgZSCD9AtxPlp6Q3QneM=;
  b=H0WTznD9uEJWjaTa7TDeN7VDHv6l12/HxGHiyD9deBIGw5fra0Ai6jTy
   IyTrzP8KKaY2GJilGVewJ8i9uosyTHh9jnaWTFCXr7I2qDg5j9hdEILkC
   +NYr724zaBEeX0osKmy82JkdtH3PvuG7cv1DhlQPIAPuf8079gKoeMfES
   NftYwpB0wyxBvVo1XejlfLZ23G902dsiK14h+oITbra8LfXSQ28dX+UHg
   W8YJnQcmvber79bBldgwrAAt2xNOt1+BB8jJv54zGPB1Z/8VuLEa+2Z5+
   RINmwftid92ImMNkhfaTcKzTio+9mjOEP9tbi85GUXUwnodlExAUaYnJe
   Q==;
X-CSE-ConnectionGUID: x0fM7rQzSXGzTkeVyUseog==
X-CSE-MsgGUID: JIwS+U6lSpG0MmnfO41p+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4820937"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4820937"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:35:18 -0800
X-CSE-ConnectionGUID: NmFI3Q1bSoOfRuN+9kCadQ==
X-CSE-MsgGUID: zAFnsaZ4QZaGVC3QR3cHvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13449089"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 22:35:12 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYHSH-00000001cHd-0TUh;
	Tue, 01 Dec 2026 06:35:09 +0000
Date: Tue, 1 Dec 2026 14:35:06 +0800
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>, Lee Jones <lee@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261201142448.WLRU9hnS-lkp@intel.com>
References: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-leds-backlight-Add-Awinic-AW99703-backlight/20261130-200807
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261130-bl-aw99703-upstr-v1-2-986a15505ad7%40kemnade.info
patch subject: [PATCH 2/4] video: backlight: Add Awinic AW99703
config: sparc-randconfig-1000-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201142448.WLRU9hnS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201142448.WLRU9hnS-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/video/backlight/aw99703.c:419:12: warning: 'aw99703_runtime_resume' defined but not used [-Wunused-function]
    static int aw99703_runtime_resume(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/video/backlight/aw99703.c:399:12: warning: 'aw99703_runtime_suspend' defined but not used [-Wunused-function]
    static int aw99703_runtime_suspend(struct device *dev)
               ^~~~~~~~~~~~~~~~~~~~~~~


vim +/aw99703_runtime_resume +419 drivers/video/backlight/aw99703.c

   398	
 > 399	static int aw99703_runtime_suspend(struct device *dev)
   400	{
   401		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   402		int ret;
   403	
   404		aw99703_set_work_mode(drvdata, 0);
   405	
   406		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
   407		if (ret < 0)
   408			return ret;
   409	
   410		ret = regulator_disable(drvdata->vin);
   411		if (ret < 0) {
   412			ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   413			return ret;
   414		}
   415	
   416		return 0;
   417	}
   418	
 > 419	static int aw99703_runtime_resume(struct device *dev)
   420	{
   421		struct aw99703_data *drvdata = dev_get_drvdata(dev);
   422		int ret;
   423	
   424		ret = regulator_enable(drvdata->vin);
   425		if (ret < 0)
   426			return ret;
   427	
   428		ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
   429		if (ret < 0) {
   430			ret = regulator_disable(drvdata->vin);
   431			return ret;
   432		}
   433	
   434		usleep_range(250, 1000);
   435	
   436		aw99703_backlight_init(drvdata);
   437		aw99703_set_brightness(drvdata, drvdata->brightness);
   438		return 0;
   439	}
   440	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
