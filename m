Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930559;
	b=HcOMY39zdo/ComuJ+z99gUqgiQ4YBc37miQrMPgx3a+2BYjFIPxMZjcpS/pKVHFPO3CG
	 75NcrcAuqJKcAqcmh3zQCJw0/+aVUbSD/j9RsxwgZ0q9o2/NYtbvbLHn903SQ0foz1YSC
	 pzJPxN0Fc0UlVl5TT/gU7Yl2zfycdASnklbswv8QNR8HZSuOkkQ9LUXHDnB82bSsjyEkr
	 5gjeFkegF9HOQcGufmePf7Tcsb2SJWUxueMMysmf47OIENVAFDRtfIfnvAI070UHou+kQ
	 DEfd2o/f3uHTsJXBiJHSpyUIjVjDQwzXyV5kHQ/wJ1h2Sch+PojP6A8dJlQINpUsrYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930559;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=te38pLEyneUzH8z+0Dr5FEnSABKB66ArRui0i/+vcxM=;
	b=vWUQ/en1TFa2NfnbibOOGu7XOhZj1hUoiOJFQs2D6ht85pOuQmpv7WPdysGijGcRAHxx
	 3q/IlefZP0Npj3gyd2OGqtSfW1IftKjkAvwWGryQpwyZj1EPOkfAdM/Gsm3RPPFGPDwvB
	 aOQ5F05kXhExsT4TG83JMS87NG8/9jcFIbK0zKPwmIIWOORIxAnW5QwXkC/dLrvwOt6n+
	 MyIS7OsZfAOu60PGDm/fUSb5PfEKNGGXmjmEWtrbOFRZrQC+aL8wLI4447rm48aDRHv0i
	 nZ+6jHQk1qiJ8HbcAeUoq3cP2/W5JG6e/bWYSIGFxLB4JNAAJtWxUu+X5PadoxMkNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2W7XweQP;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CF2606A334
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 09:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CF2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2W7XweQP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9FBCD1A1BA7;
	Tue, 22 Dec 2026 09:09:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70289602E5;
	Tue, 22 Dec 2026 09:09:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CC52E103C2048;
	Tue, 22 Dec 2026 10:09:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797930555; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=te38pLEyneUzH8z+0Dr5FEnSABKB66ArRui0i/+vcxM=;
	b=2W7XweQPEwVh/5cizOPJ91tKjEj/KVf4/NN/u+0JRU4vhp3re80AHazngeLCMqLGdWkM87
	lZ7O8wbDFfpV1fHelahhg7VVinN4GzB3p1wixbjJpoa+Nk71PZR+Db3/VdO0f3gB6nvvHm
	0uAOs6F8RWSHorbIFjfPrZlEPizCEqK9avCTUVuFEmzmf5qwz+p1DuHEBaduyc35ENURoz
	5LrtrFf9qi4ZJZoRj7tUj09bumIJQ0cO8lCQkypWTijWgRE7eapkhiQv2JXVGNdGcsp4ev
	wS7n6nCEcnBwMlzqmVuu6PXXn2OeM51mbR3wA1AXki4I5vGsSosOfJmtsV4ccA==
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-1-jan.kuliga@camlingroup.com>
 <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Date: Tue, 22 Dec 2026 10:09:03 +0100
Message-Id: <179793054351.362218.17167319402517637515.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga <jan.kuliga@camlingroup.com> wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

