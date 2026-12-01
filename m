Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102392;
	b=4uQ7FlCR9XISE6rr6pUOaaUmiFmgZOpBY0n6IvB21n6EzWwGZGF1D4VoKUC8Pg5caNAt
	 Ub7b6I37eKZXjmaCdB8wi4yluoFe/ymiceYk1IpgYhdyWdJRFBTC2lirc+KbR/LGtKzCN
	 9sbVkDj48zUAazu6tzjV16fA1Igg0Nspw8PDe2soT8gWAd4z3ZbeR0gmQII8WFDcfXSht
	 I3WT4lTMrawLLui9WLDRkcGSjCn1QchLPDAo5ndzdcmdJ+B//qmrd8O7domaC6QI3VVzd
	 a8ddbJqUaC8QDMklQDp/1KV+yvAqGQ2dQdCrJOyNuktuA+bIoQ48gGTzv/r0zktsebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102392;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WDaiDe4HPYs32uBPlOEy3b4gZjxY58vPOXNz+Zac3ZM=;
	b=UVAESXEE0k5IndQiq4XIzMAdarzSilENKIrbpKU4TsFkWGzPdljLu3qBpFOAGHFaHPT9
	 50G9CG+FNEI/IPWFSocG/UAMn4Ud3/tB5y11FQ2piP0g+SY4kpljLqlH/O+T7quc4Wqie
	 Roq4g56zvpSXPDDneVJ0VAy2Hgvp7tpfnHuEK4tEUccv4CaInM9evkNHWCiofRtIvBogF
	 8zDvifUqUoN+rK5YZ62EjQwaubEOPaT3uX0dt6Ny/4dS2t4N1uow/kvMAKwoqNQu+zOwj
	 cmfr+w9HYOux9spM3g8paLPmNrrmBW5S8bKHhMf1f4b6+YwqS9+0REebOSlLvK0OUHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8PkiGF0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D24D606A31A;
	Tue,  1 Dec 2026 05:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8PkiGF0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69DA71F00893;
	Tue,  1 Dec 2026 05:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102392;
	bh=WDaiDe4HPYs32uBPlOEy3b4gZjxY58vPOXNz+Zac3ZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c8PkiGF08VvRWWt6jpFSx0s6n/W/v7bG+poHFwlnIFgqHzQcfPZ+D2cYIPHb8te+/
	 19Vj6Gg8/utKpcKupwIxygiBd0U3XUjO94p+dKx/nP+ohMkdDGKt+9lwoiFc++Xbb4
	 VCbvXnjIsNaSjr0rZYupce0oal9gqWSqXVl1FZA4b8/UJjXtDzhiK0enCd/KiLyLOA
	 Fb5fQWngDIEFkd7sByKtpsDp0WeOUeush8yjuoS5o/7rF4xwEYbUxvvJbeG4xqZdmk
	 zNoRmazgcXiLDu1ZDKi2sB5ysLx0l2CUQLdj+7aGVWNvBlImtp7b8RVAGmWjrsgkaU
	 GhuHO077c8k4Q==
Date: Tue, 1 Dec 2026 06:19:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: dineshkumarv85@gmail.com
Cc: Frank.Li@nxp.com, robh@kernel.org, conor.dooley@microchip.com, 
	s.hauer@pengutronix.de, daniel.baluta@nxp.com, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, kernel@pengutronix.de, 
	festevam@gmail.com
Subject: Re: [PATCH v6 2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
Message-ID: <20261201-lizard-of-radical-pizza-0288de@quoll>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
 <20261130061820.66437-3-dineshkumarv85@gmail.com>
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
In-Reply-To: <20261130061820.66437-3-dineshkumarv85@gmail.com>

On Mon, Nov 30, 2026 at 11:48:19AM +0530, dineshkumarv85@gmail.com wrote:
> From: Dinesh kumar v <dineshkumarv85@gmail.com>
> 
> Document the ADLINK LEC-iMX95 SMARC 2.1 computer-on-module
> based on the NXP i.MX95 application processor.
> 
> The LEC-iMX95 module is mounted on the ADLINK I-Pi SMARC Plus
> carrier board. The compatible string "adlink,lec-imx95-ipi-smarc"
> identifies this module and carrier board combination, while
> "adlink,lec-imx95" identifies the module itself.

Last sentence is redundant.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

