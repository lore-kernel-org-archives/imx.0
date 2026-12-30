Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621297;
	b=x3fSvSeVEk0M/u6cbA7EKm/lQ6yA4h3VCWRykY2t7CFqN1uMX1tla4J81rWgjvnhYT7X
	 pr4zplKCRivxsDhqfYYJhgr7w9HmJXyUAOEoTWrjPb/ThGXr5UPPOtWpnozNLdalUs7cO
	 G7KhJTVmyxdd90MnI9U/ZmuG93oEaY+E7d+F25lBS19y9mOZF0LBICi1NKZscBtC98R5z
	 83QzeOfelSnPs1APdspvlCaEfrAHEgBSRlTWKvSI+kG4pNE95geLARzJKiubgdH226i+B
	 3OthRfQmRIAF6KTCW/G4eVDHOd15svGLTxDWib40vDvelRTQZHeVCzYldEyvnnGtmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621297;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
	b=QhEq/WqyjllSJ6OvBdUzm0PghIDpQXFqO1Asfb4L2L0JFw5wF6COsgYxPw2zAtnI3/WV
	 lO8ReqPx3yuMQCakQYS9JrqIQH/CRS/rS+EUSW+YU03B0XgRL6uBYMm7BbTRuqs+jeweB
	 /Dc5p8a/A1cF9dWW6dv085r9ADiUOlFD1D4y5vH1+WuNc+YKYQvlWBXomij3divJLXEUO
	 tpGtpBznZJw2ME+DMmf6D9KJN/PKddYjvusMrQlMXijSNZ+A21YO9RGQXYFXx0VHo7Bat
	 gcmmMtfk0TPMCdnz5Ac2EfyLvB4QZ26+Gw2IjFv8p7KlhCWGrlhoeL5IvYPwrstDryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE8C606A31F
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 09:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 899BC1A1C8D;
	Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 47E3B604C9;
	Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B74ED11550051;
	Wed, 30 Dec 2026 10:01:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798621292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
	b=GEAuu8nsmH+yLaqu7j7+paRhTxdAhBOYK83a9r+8GX1yNzwNegpmQlTO70yaAXBclL31LE
	H5bZQ2qUh3QpS83rYHFhJp6yPcypVqYx9o1TCNNAY+oKFI+KujFB1kQgzSCEAOBx5BRNK+
	+KhzH8rGVhRvCfbqJ2ZwjTQXWt585XStD8hZGrjGsKs42bkuwxoZGiGr+ttLWy/D9E6znH
	sMbP/iYa7Ywer2VhhcFlFL4rriSwXP9zn+np5rhHrNxCnf/3HFykUgVkWQPNgdFz9x9/dS
	g6qDWTN+6NzPDnamJRhrslxg+xz34y+Ziro/eKo/Q3AyUkNf3S/q2jFKahOvLQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
Message-Id: <179862128435.463734.16315461013915590874.b4-ty@b4>
Date: Wed, 30 Dec 2026 10:01:24 +0100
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
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: bridge: samsung-dsim: Add platform-specific data for the imx7d soc
      commit: f29e86608869f1f784b3572221dfd01fff8a64e8

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


