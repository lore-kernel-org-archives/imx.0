Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504505;
	b=2Xa4tY9bMvVZpbuYInjqzu4fGIVvgM+UysIiKoDSBe6LVef6kqdhqHNtJDP5Iq7kw9zS
	 og5hUs72vC6ToTesXD4pVrlp+x6JbFcXbIF1GUGpvII37D+ghaTZHvNqxTYlOqmuqA6Q/
	 7iMSffjcOV9MuIjxE88YnjD/DyaTOEhE0xWSdyvbm0auGKFUStHLjaWk/CrgrKaWLf3sr
	 4bUvonr72MGRHWW4C9DLvDpodCCVDK1karKq6Fvoqwp0rvb4+j94UHlGg/tnwqdi8sMNH
	 zhh6TKQcxqWA9DDpn6E8ZB7t7ojwMLIAsbWS0vtaja1NH3VZNh8tErje7KDanvNVUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504505;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=ZuIOq/KihyQLc7dXzHH3Q/VeDLbHQ91QdvLvdsWreLYhn5ZYJNaaeKBC1MgbCyRSDnoZ
	 tgUaxnWCho0NZKJrrfZTHsw6LKi19RT8+Q373hiMhJX9YMXRlcx9VsufRLf9W2/cJP3I3
	 HB7Xpgnh0OZ5Q5T3FPDhLpTa/j+8p1+vMFK7xn3cn/Oxy8jDQyWVqZm49CQW+0EtaN+DM
	 O6YNBeRLqJP46tJu+Hjapc555UenhjgB3SXXNMhbhcUDv/qYKzdDNIKMbs0IhC1CY68/m
	 wvhjifHPQoiQ+I6tpV0Q/AXM7RhHjHEEVuxXPaikas9rMd+A/y0Cth097JEtke//qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83981606A683
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 00:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83981606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4B598C12D6C;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4367608A6;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D27111550051;
	Tue, 29 Dec 2026 01:34:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504502; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=2KdwbsEVuR4SC4e5SQzwh3B6VIgoVpdqGJEv3T2Qk0y3xm7kzbbBYigWU4dDvzqdPE2q30
	ziKHhqcMxIbfMOVB0tqBVZDZ6Oz/LrbZZbZ6DNa5+3Q2ZufwASJ40MxqUNXEWFHihmazOI
	skpIZmknAE/4zPcksfakGc6rJuJTKkvsCz7ubbxSq0cb1a434OhP1JAdptXhFYXwFHrj2U
	BgAl6Mj8/TebsYRF9hwP1yaPUQxE2mWuXyCh720wMMBCzADB1ZecmtQgqYann6ziUpbeHE
	z+N6XhOCfwBu0pTZbddq1PrGpqNjDA8tR+cydIdN4NWc54HW145KMU588R+FaA==
Date: Tue, 29 Dec 2026 01:34:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix clk enable-count underflow warning in
 remove()
Message-ID: <179850444193.2685085.290342511370898065.b4-ty@b4>
References: <20260914132505.2356970-1-congnt264@gmail.com>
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
In-Reply-To: <20260914132505.2356970-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 20:25:05 +0700, Cong Nguyen wrote:
> After probe, pdata->clk is left prepared but disabled -- every RTC
> callback enables/disables it transiently around register access.
> mxc_rtc_remove() calls clk_disable_unprepare(), which disables it
> again and hits clk_core_disable()'s "already disabled" WARN().
> 
> Use plain clk_unprepare() instead, matching the probe-failure paths
> which already do this correctly.
> 
> [...]

Applied, thanks!

[1/1] rtc: mxc_v2: fix clk enable-count underflow warning in remove()
      https://git.kernel.org/abelloni/c/17d76ce69b70

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
