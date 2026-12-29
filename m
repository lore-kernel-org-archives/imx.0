Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504511;
	b=DASCLcHzguTK7mFjFOL2eVEAJ7XwSeqfawfIe+wpQsPNgx8p45I6rDY54Te0W6tYOaCf
	 nEWI5xgvlYCMbsUCZ6YvLN7UCZ8tol6W9xl9g+NJ6FajrZlOdaSKVmdSLEw5VYLgClkxL
	 odvM0gJ8VSpmWYHVy2Aie5XAUxZ6wLgq2xD/HTtNrkexUPzQWV9j0k/AJPSPf+NGbnhXc
	 NKwn6nb5l9MICUu/1Q9/wUZj+NY67naUy+Dopihvs1KhcSTEhjaACyqFyWsFN5cfKnSh/
	 FDKn7d9BxoPNju5+qulwcs3cfTLrOeChQSEuwlB33OwCNajOdI1hpaUijxqoHt74r5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504511;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=;
	b=TxBaHCKxumqkuPOSei08VP0nUuSbnRVhuvxbbdadZ9hhdKleZwxQ8dgD6xtZFgUosLdz
	 aB9JPGJowxtCjzTBD0IHZVSz/ccJR+msrTj+j4Jw9nrcx6wJPDK6wWv3b+P4/ENdl/f9O
	 NYZQEmYbACz1iXXK2/7VJ04TYUgTaZN6w0f2vfjd9ooiwqABtVF7zoFEn6UFRT+VoyaIM
	 pho1hv9cFTbAH6G+K3eR0MJrC9pbhRVDkaC+tqtzTj0EL6Q9vFE+SqCRu6buL+OVKBL07
	 YW5R/URmqIGEmqz6ADWgL5R0nDERJvTnjwLiD8GJLykjHudGUYxJ1RGZ7k2mzSD7lmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMpXGSQt;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA425606A682
	for <imx@lists.linux.dev>; Tue, 29 Dec 2026 00:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA425606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMpXGSQt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BD7C71A1C8B;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C037608A6;
	Tue, 29 Dec 2026 00:35:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7DDC311550051;
	Tue, 29 Dec 2026 01:35:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504508; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ehlOdow96dshwl0GqVvmAgiD/r1fvoVqLB4L+7oNFMU=;
	b=BMpXGSQtext/xqMZUY+fpwc8QlE96C8rJc7VDo56Wy2EQT2/cORxHwZtF/sz7rWMSKWh/G
	hgw0nIHxRvlYja1cbzPkaugNgCWGngfbEL5Rss7dc+mYNbJpfg3On1K33j2ZP78OA3JLxa
	HKrafGrEYhhDs/JTZGF8ZZAcYqU7UwO0/XHpScTvkx5YJh2R3pOpbPMdMMSehYEbhUr9U9
	E0FT51k3w6EFZisBowhs0c+KdEgH4XBrFWWFRYKJj4ks/DvxnZHpjdQzvwZQlvggw3LfHF
	gFeUpkgaotzv/FireDIgLhRwXHwaia7T5HN11JnjHG+jclA9fY4RlJMSCjhAHQ==
Date: Tue, 29 Dec 2026 01:35:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix wake IRQ leak on probe failure and
 remove()
Message-ID: <179850444196.2685085.157272606703961288.b4-ty@b4>
References: <20260918155429.2549137-1-congnt264@gmail.com>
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
In-Reply-To: <20260918155429.2549137-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 18 Sep 2026 22:54:29 +0700, Cong Nguyen wrote:
> dev_pm_set_wake_irq() in probe has no matching dev_pm_clear_wake_irq()
> anywhere -- not on later probe-failure paths, not in remove(). Switch
> to devm_pm_set_wake_irq(), which registers the clear automatically on
> every exit path.

Applied, thanks!

[1/1] rtc: mxc_v2: fix wake IRQ leak on probe failure and remove()
      https://git.kernel.org/abelloni/c/e3966c2aab5a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
