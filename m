Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248713;
	b=TozKA9M5ltd3wMQ3Bh1BzrG8lCx+oBPFddr+al5bKJctJOkgC4ixplQCckGRFB6Pjum5
	 cZTQcNCmN/lvi7cht+pRQ7+gTddscEy3LfMY54fQNAaVCUs5+UxGfR3Rtr7iJFSvcQcm/
	 svcp4Xyc8eMYXERQmyX47tFImuhd3lX7GDAuqaFF77AlBbPeVOVRzDqISk6MQxnyHwKsd
	 GsVYUQXzZCcfoJS7+9lzmPW7CBFzsgTW60D/gJoQPjvFhbLLYTZRK/Q3FwpY0h/T7yCz0
	 QduEUPtqEdO7VAV6ml9bAgQZMESqZQDJHrzLEFJn289pLfIPcC/3XDIYsoYbXpf53KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248713;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=c0NiT9onkTe8BLVg9leL6IzuAwnQLs6utQ+e8ZOqQEk=;
	b=TN0nzNP1EAWg7Vs7qMtHJdv9x+fSyFKjR7WbdtLPXxyxanvkalJ2i4go/UV69dtCUHes
	 iOhe8W3peHSJbuqdJ6BXapTIPS6eHZxFL8PZp7KyjKz12kX/U49i85csHNYjo+fxLLm2C
	 tQSOf2Qqj/Z5IiFvWPXCdw+2tMnCOYFudRhOco6esn0SqlDCQ5WBSRs8azUYSp+MSktFL
	 c+3NU9ARexQk8fVbDqhoQbAcXOEFlopCVv7RVWWC5fc15nbJQBGcSzFLhBCEYHKYCSP6Q
	 ahuG8grH7legpHNcHzYHNuQx8qoAp9ROCyirIZOKDSwph2Hz4z6ze+ZcfRKPDw/8mrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zbg7NoCT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D0F606A333
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 21:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D0F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zbg7NoCT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1ECAF4E41850;
	Wed,  2 Dec 2026 21:58:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C92B96075F;
	Wed,  2 Dec 2026 21:58:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BC0CB11EA1DF7;
	Wed, 02 Dec 2026 22:58:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248705; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=c0NiT9onkTe8BLVg9leL6IzuAwnQLs6utQ+e8ZOqQEk=;
	b=Zbg7NoCT0VOE1PHWjaGtxd7Dctv/CIWsVv2ftRzYQefDrsDFJCvVVdCaaxp2NqNb/KGvqR
	tVXXzKNYRTECvPQjclGXMDjd0mUTwtzF0+2Ue6L3qjWZd8OoLr0nrz+xzcfapJUpXArlFV
	HLthmKGgaMkY4JtnjjmvrStczfMlNZz49kC/QwUQ4zHfKjqr5q1gX83T4JilDYrRKcX1KA
	vqk8sOw2xzuVM/CPeIe+7jVWxvpv4ojcLmfU4V/wfDyceBGzodvqmVeNoBkWmfPycpp5FQ
	b6GQSkgLBfzmS4thzUgJGubfau6QDf4sOX4JgidM9qoiK7BIWzkBXI2IBjtz6g==
Date: Wed, 2 Dec 2026 22:58:21 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Junyi Zhao <junyi.zhao@amlogic.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-hardening@vger.kernel.org, xianwei.zhao@amlogic.com,
	Kelvin.Zhang@amlogic.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] Add Amlogic A9 I3C support
Message-ID: <179624868258.684967.7710688403578141754.b4-ty@b4>
References: <20261119-a9_i3c-v5-0-6ec51f8fb59d@amlogic.com>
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
In-Reply-To: <20261119-a9_i3c-v5-0-6ec51f8fb59d@amlogic.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 19 Nov 2026 12:22:45 +0800, Junyi Zhao wrote:
> Amlogic A9 SoCs integrate the Silvaco I3C IP, but their peripheral
> clock setup differs from the original implementation: the EE-domain
> controller (amlogic,a9-i3c) takes two clocks, "pclk" and "fast_clk",
> while the AO-domain controller (amlogic,a9-ao-i3c) exposes only
> "pclk" and derives its bus clock from an internal divider inside the
> controller's own register region.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: i3c: silvaco,i3c-master: Add Amlogic A9 support
      https://git.kernel.org/i3c/c/184d81af48ee
[2/2] i3c: master: svc: Add amlogic a9 support
      https://git.kernel.org/i3c/c/35ea0f2c13bf

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
