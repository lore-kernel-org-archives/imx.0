Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158429;
	b=PuElIwq8OZpJz2O+qkKPJdQ62Tdv7y1OCgQcLxhYZAOZUp4VPk3kPyjaCT19Pts2AgxI
	 qz026Ns4G/jBikYGSnlsGHYnYS/TTA/RO/WMgA03llYt6vLiwIY1d5V+jYavXrTxA2wQU
	 5MOxXjqO5A0c0RQzgpA15nEjxOPZhJ3PxpSeYAQkMP5DLdwoMVWpm5EtuQ4hF4SWVIbZy
	 PM+az26t2MS1K0XQKzvqHBJrNy7CLmFtg84yyMdv+v15W5CnKSre+6lLxOJtVM860Z7Hw
	 g/VqZCG8g9ufTyKxeqTHZJV/MbzrVgyjQiPB1pk9Dal3qxlJvcdxaexFLbDHzCs2BRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158429;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TCwAzLmBHBkPS/9Ye+3Kbfqzu0FLQ04+ileEGo+bEmE=;
	b=apo4NHbi5L9frpCEu85pUH+kevvTZlQn53SlTzGPGB9BNwRk4KOFEnQ9ZYVpUfi6xQVN
	 Qixv+Kluv7VzvDP2wF214+vcRabkV0NzgAjjIWUhjywXyRZdVzHDsGU0Ot5bSKKQGBY9L
	 6QoquP0meZq7Rj+V9V7g5ZNXpedOOIQg8InfXi0dd1isxgCgRS9/2Px9Oc/5cJxsNuZTS
	 H8ajOteK8BNtUqTwCrNW0yTpf+2Yn/UPzocmQLRvse3LaMrlbu4z4BQvoI2mEuFwLmW3Q
	 e66h1NZ+xlIdjAXTEmMZgFhnQDRuhwdiGsrZ1EQkZZn7uG4HLCLEbMblcrvQlHaAG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evaXUYa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E676606A31A;
	Tue,  1 Dec 2026 20:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evaXUYa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E36E1F00893;
	Tue,  1 Dec 2026 20:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158428;
	bh=TCwAzLmBHBkPS/9Ye+3Kbfqzu0FLQ04+ileEGo+bEmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=evaXUYa+5OVlr/Bj+RRd96urXr/oBydqepm41r8XBi0B9T7KUvm4yCZ1N17uFHOKQ
	 U/4V4ckTw0lwvZsSQtBWX6sTVD67gKvZ6wCG/2qNcyd3If5N73+y0l0JjAHm5pBREY
	 V+xscRVCz5GfF/x2BamQWyifqnZKozEZ62wz5aOfmp00Ye8TbFEHnsc7QXJHu4Eyg2
	 WWSpaV/ozb7xrUq83eCSLFrE5CxeNQNJCXI/EkfKdKbtumORfa/9GwYN3jmmgIrIMY
	 9W/s2NasN5f4zjMYXbYQO7uy+FQOCRn1GFMaf2QxlwrYJS0tu92lZ4DI4k0aO5ktLq
	 IWvjAE7paC4gA==
Date: Tue, 1 Dec 2026 14:53:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Joy Zou <joy.zou@oss.nxp.com>
Cc: imx@lists.linux.dev, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, Jacky Bai <ping.bai@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>,
	Ye Li <ye.li@nxp.com>, Peng Fan <peng.fan@nxp.com>,
	linux-arm-kernel@lists.infradead.org,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>
Subject: Re: [PATCH v2 1/3] dt-bindings: arm: fsl: add i.MX937 FRDM board
Message-ID: <179615842234.3869171.12917778925433950083.robh@kernel.org>
References: <20261120-b4-imx937-frdm-v2-0-5e27ceec02df@oss.nxp.com>
 <20261120-b4-imx937-frdm-v2-1-5e27ceec02df@oss.nxp.com>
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
In-Reply-To: <20261120-b4-imx937-frdm-v2-1-5e27ceec02df@oss.nxp.com>


On Fri, 20 Nov 2026 19:09:48 +0800, Joy Zou wrote:
> Add DT compatible string for NXP i.MX937 FRDM board.
> 
> Most software on the i.MX937 is compatible with the i.MX952
> including SCMI and pinctrl.
> 
> Add the fsl,imx952-frdm compatible string to reuse the existing
> support and avoid code duplication.
> 
> Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
> ---
> Changes in v2:
> 1. add description explaining why the i.MX952 compatible string is included.
> 2. remove document for imx952-frdm compatible string.
> ---
>  Documentation/devicetree/bindings/arm/fsl.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

