Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713278;
	b=dBiW5vi/EjEtsX4B+eROUwgtEfjdlsuwbmN7bPGi3jPaFA3UzOfg26rAIcvHeM1odQhW
	 IAeAo8cVJy+J9P54wCrpvYYhktc+EqV92Wu5qTofzECyg+dSHGZtPgAGOdhlkK3BeB+C8
	 BfKQhRgvNTLsCwp24wBQFpmZDipOxOM9RHlPb1pNGfK/DgD4LMpfE5bDaEthWv5IWxFky
	 Fn7bDcgBK7uNZU9JugKlcnJSkHf5YWGNAPbeg/5nRze0Rzh+X4htX3mFcppE86LJHHRjk
	 /FHf8xzbSJ+UJeym97wLJglkTifpmM1eSUgN5Pi1GHzS7FqW40PixIXIvb9k9rofMDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CrwIHZT9yfdVmmfUtceYkDa5zfBVZlEnlN3vAhsx7vA=;
	b=orP+5YDfikgMk1XSLLmYUmS0PWfht7njr4CZ5VgEpMLTweyon8q49u3C1i3ZL2MWD6AS
	 PYoBPO+cPqtiWjR8foTuimtVgvlIguwavGq8P6A1ZZsGiIiL3OgW6dRXVjvom8RfPAMqb
	 dMxrX9YDzCcohCo5zhIyOiAgQk6DIs3yrCZKgMhhg7ntnl0JaUWK8PjCQPYePALRJk/ii
	 YbqCIahWKp6RBmFy4fhEWyshL1kB2xl5vloK9e5wk4BuObhn0kvkBXj8F9JjErjJKPXBo
	 EKsFS8Zxs1iVEOI+wfAcqNN4xeLWEwnQpPwkuy0jAboC56/SLeg1RYAlGr2qrKDy33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9GpoT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17591606A683;
	Thu, 31 Dec 2026 10:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg9GpoT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF1671F000DA;
	Thu, 31 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713277;
	bh=CrwIHZT9yfdVmmfUtceYkDa5zfBVZlEnlN3vAhsx7vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lg9GpoT4X8LUMNgWvod0N2kstQF+A4+3np/LHYG5BkmU1bEoYxipih07T9Z+pMoa2
	 rCqhAUswkhTgyK2GqIstBvWz02Dvg/WzYqWQJ8MHvyCx+Mno9c8/A67f7z+z8qp76k
	 Kl/w36zz9SPpY/2ayjaMqDqlZMTuwe0owufmmt4CxMFP1pArNbqLqz8EkicwtXIYYF
	 vH2EY47ZQ9dSyTV39DMGajyXbCnag9EP1OSn4mI2I4gWicWoAefEk8GsxfgA73km0U
	 58cZP7mwsr2cRRalFgPW3VLBEcQes6hC/XPRyPbCtHRc5VvWL0FP3PdyySKmp8znJa
	 3/cZvYyFk55Bg==
Date: Thu, 31 Dec 2026 11:34:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, 
	pierluigi.p@variscite.com, Rob Herring <robh@kernel.org>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Conor Dooley <conor+dt@kernel.org>, Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Maud Spierings <maudspierings@gocontroll.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	Josua Mayer <josua@solid-run.com>, devicetree@vger.kernel.org, Shawn Guo <shawnguo@kernel.org>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Stefano Radaelli <stefano.r@variscite.com>, 
	linux-arm-kernel@lists.infradead.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Fabio Estevam <festevam@gmail.com>, 
	Joseph Guo <qijian.guo@nxp.com>, Benjamin Hahn <B.Hahn@phytec.de>
Subject: Re: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952
 Boards
Message-ID: <20261231-delicate-cornflower-wolf-fe664d@quoll>
References: <cover.1798555375.git.stefano.r@variscite.com>
 <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>


On Wed, 30 Dec 2026 17:51:47 +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
> 
> Add DT compatible strings for the Variscite DART-MX952 SoM and the
> Sonata carrier board.
> 
> Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
> Link: https://variscite.com/carrier-boards/sonata-board/
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
>  Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




