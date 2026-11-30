Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040600;
	b=qB6TcbTpbSC7WGF1HJbFhaG8PdgbHcdFJ06TSBUjM5EmUzDZUI1I/CjxsK6dv2n7FqTj
	 KI3jfMoSCnDiAF6IHAzBjtfNoxAAgXKDxwoU+SJBBMZT5wcSgLPls3aubdZLgFL+EGchD
	 hDcg9PS8B8kN3sJxU5HGs/Qdnj6aH0no2L4kbnBbvrnQglFmxdYqSByr7h1MoSCEJEiYI
	 gmwKOms8rnU01ssCeHKg5wqej0CF321Nao3K5h682rA0bCFBhvXmk5XZJiwm2jvYyT/Lx
	 i1RUs5Ez6ygq3tfAyxkp4+fXvhD4VaMwgnWblSBwG4C5M5OUzBdAO/ryvNGRU2Vd5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=;
	b=r1rNRUlAEScrDoZQAofwQ0nJBBAYXfWUzEhDQwPzN05IE6LChMOribGX/ERyWNXv9oS7
	 4E31ZnGTMgf75cI0q5amnmoxGNuFBoMEdbylazhCekCgXO8Sp/jse5SbKExdyYIDE97GB
	 /9CdvE/ki36LFtrI+4P/HB7onvQSVRjG+BjzycMcXGln3dE6xJ7LHt8QZTDNu+UlSb1Xr
	 /HWW+MYN0O5940EsJ7gh/kYDQu+lRlEXWCFXO0m3nhNiTtBja8ttx2exqmKmJxptbyEvc
	 kW+VcSgPRWhsR7x/LbRo6hWD8g+GCbVt4ieFDFH1TEpE5wN5cl7A+ykUMXoDSUBHxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U7O8qSQp;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D05606A325
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 12:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D05606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U7O8qSQp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040600; x=1827576600;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=;
  b=U7O8qSQpefv76MJCzThOpvW+a0T+AbP6K0GoMXsEknvkSfuVQh4aioFR
   jwwfxLBO9yF8yaH6JMQJUJVfGzkNNoV4Tn/FggFYHTkyTVdhKBOUYndXW
   nWCnmoVEyKYowrRQypV7E4HIVAC9GzxdhHyh4WNLATXAJem9d4EM/JCax
   oP8bIvnlcLRb/TAEKqHtfLSzyioyQMzJe2lxb+12GRWBCL7DKRuJKJWI/
   pVvgk9LHD+Dnr/tDrh30iDshOwPZGdtpMlIuyNaa04nAljHsrBPcoMH4f
   8GNLoUgzFVBhDgNk2HqkD7VUWiLpJldGvXi91BLV4dVL6cCO1Yb+zdn0B
   Q==;
X-CSE-ConnectionGUID: 7GONRCCdRuWg+OhMNzcCXA==
X-CSE-MsgGUID: Jn5sRkVqQdea8zkYqWYMJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4717279"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4717279"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:58 -0800
X-CSE-ConnectionGUID: Np57e2jgT+yN6W4MKZGYmg==
X-CSE-MsgGUID: 5Yb2aGFBSj2w5a3ubHcTmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12916365"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:50 -0800
Date: Mon, 30 Nov 2026 14:09:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>, Vignesh R <vigneshr@ti.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-omap@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2] i2c: Convert to subsys_platform_driver()
Message-ID: <aw1njOD_dy9RH0XC@ashevche-desk.local>
References: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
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
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

...

>  };
> -

Not sure above removal of this blank line (since we have a comment),
but it's not a big deal either.

>  /* I2C may be needed to bring up other drivers */
> +subsys_platform_driver(davinci_i2c_driver);

...


> +++ b/drivers/i2c/busses/i2c-omap.c

> +++ b/drivers/i2c/busses/i2c-pnx.c

Ditto.

-- 
With Best Regards,
Andy Shevchenko


