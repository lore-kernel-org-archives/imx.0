Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212865;
	b=azpRvOFYg74cENdNPzpfAg2lwips9VVxThljgFJW76PRboAzOxSE0U1BdT8Vs5AsNHCI
	 X15efWFXRJ0TFSNWI1WBFISO0J7jVBRp2wcZwHfM0xwZOpnzZtVxRhvnczCBjXEKgFkzE
	 JDz2NVrR7N8uWGxGtQL2+c9hh5Nh06ULZQ2ibRn9ydWl4fbFL8zaQgGBLXRvC3StpNrrH
	 6KsSNhvF0D0dy84r0tr6NUibqvYaoYy8Pan49tct4Z9YD7sH3cd97zLT2ijdAxGB4ambD
	 F8dQXoazdSDKja8dRuVXPq56YFOfwOUcDImJuyGB8s7lSFEndXRyRPI24l17vQ4ibgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ucz1ChEySR9y2b0XcmHa0n3R67TPt0g4bhraBbWmROU=;
	b=MmtsIulYom6MN4LsGxl+5/ZSXXoojiT1qROET4svW/TMKlPQSXxfKunHo7IjtRhwB2Ri
	 FliZtNDD9r8vtbIqHPPr2ftVaVA6In5mMohwP5gfutURTEBwcX1loYOFDl/W+ej99/0Oj
	 un6zo2eDkehiovzL/IBqzzlAeNPMcWA5Pv5agOI1DqZYv7qCIWDpFzK4tw3QFihuNJv1L
	 Sv36TBqtxBxZE95d/xxUJUGRMas0KlO/7bzAB9bXSuYSjadmiEsFN2caJVh1soGc80MaA
	 vf/gV9OzisvU2as54C5ZHDBQ6ydV8D9mdq6oCpURLN1IskV0OwE+JGxWtyIHn5zs7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bQfSEIM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131F606A322;
	Wed,  2 Dec 2026 12:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQfSEIM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9597B1F000C1;
	Wed,  2 Dec 2026 12:01:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796212865;
	bh=ucz1ChEySR9y2b0XcmHa0n3R67TPt0g4bhraBbWmROU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bQfSEIM/yRFwlCRsZmFgOkF6oLzLBjuY8R64SX16FaLH2dpsNCXBLiY5YuHhJrBVq
	 WaQTG1mTrdnaA9zAgH7yQpKQIacTIVDQJAC316qCTSZ8OTGCFooQt4cZxCrTybkSw6
	 BrI0x1uq3WtjGxX6AcfnqD89FVQsQ3RFbVn59AV5AQXmhEWZ3cxA+B7nwtzizUt2Ze
	 h5X1r5TJJoUJNcKZh7pdqeJvS0hP3WI9MAqzYlkOetROaMN4J3r8pGfw4Hc5tCVByu
	 lVNuA1btYadAEdX7nCqGWu9yf7nPe6v6fs8MrD8PgSqOPYnNMGUA1UuIybRhjnvwsP
	 PBN/Mxfg+AmeA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Xu Yang <xu.yang_2@nxp.com>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
 kernel@pengutronix.de, festevam@gmail.com
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 jun.li@nxp.com
Subject: Re: [PATCH v2 1/6] arm64: dts: imx8mp: reorder usb related nodes
In-Reply-To: <20260427082728.3641872-1-xu.yang_2@nxp.com>
References: <20260427082728.3641872-1-xu.yang_2@nxp.com>
Date: Wed, 02 Dec 2026 13:01:02 +0100
Message-ID: <xhkdbfqwf51tt.fsf@mkorpers-koolstof.csb>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Xu,

Thank you for the patch.

On Mon, Apr 27, 2026 at 16:27, Xu Yang <xu.yang_2@nxp.com> wrote:

> Reorder USB related nodes to improve nodes organization.
>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

