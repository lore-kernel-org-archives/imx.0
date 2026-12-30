Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646756;
	b=OHyTnHb2vk5cT3sJzdFyeZfUmAa6h+PnVKFcERH+ae349mR2pQy+QufZaiXO1ftv/F3V
	 JueKqfXRWCtUf9tpNjav+xTk7/rFLhU4Ia/fOHN4J3SLn6klWo8NrZdKUfJVpkQxw9Iw/
	 4zOlCAj2nxHP6czAzrDnLWBqQqIiaucQYos7I1FRvFmw15H3I6dGNt39T9dYwj84jUSC4
	 dp29JIYvDM2lS6lvkMZ9NOZNIn8qw5eK5cJWv037CEUyPGFjSLO0QKGwzky9mKWRLW2PM
	 BycwBawC40ccl/zlUAQUbxoeIrYIBDrFGy/f52JGVFtGTFzYXR238cL6rp2x6e2ieag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646756;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=rnKl3t2JisSecgJZD9fAM/MDWw2BG0XR+wTM1GokT8k=;
	b=GxffSQJuzOnNxwwbH2X4N0dtYXG5AjiJ2eWhg9HiEJd//9y7pIG5f8WMsRNWYH7aLQWi
	 G/0YBHuZOqtO/WVXKMJ7ZrCjJiX5svISsHg0CAJ/toflu1IIhuqVJiJ6s1y99L5rxLvU/
	 Cu4mLhvO1vZ+cDfAknJHoY3w7IThW3PyKhCRWErbfywJQ/RqFy0kznNnZMAO6xR0fKDNA
	 6DXpHa1y/S/W7ZKs/yRtqdLWWthoFDOvLMMByKf9eLHIhOsiyQGBq+z3ASOWuGpH7A6sV
	 V+PPLfdQ7f9nZTyv3v0WtuvTBZ7YQY8IHwCFUq/4JFMA11IT2k3pasx4CDOB6X4ythA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XrKLJ2ce;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DBC606A68D;
	Wed, 30 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DBC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XrKLJ2ce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=rnKl3t2JisSecgJZD9fAM/MDWw2BG0XR+wTM1GokT8k=; b=XrKLJ2cerhPmRYru9t5SmLnzAq
	1NLwPipyQfS9odnGndLllDVYcB5zDoU0EG5ZEPTvstUgXOC+k1M7KmLPlZUt7fOvGYKmrjZSM5WwR
	y/2cO6/PJGAmTWA+vzkbRO6uyu63ybTYMlm63cDrhs3GIJ4+Grd1a0Q/yAvBrT3p92Ag=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiwBF-007chK-Tp; Wed, 30 Dec 2026 17:05:37 +0100
Date: Wed, 30 Dec 2026 17:05:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Marek Vasut <marex@nabladev.com>
Cc: netdev@vger.kernel.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com, Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Message-ID: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
References: <20261230145707.213850-1-marex@nabladev.com>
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
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>

> +  clocks:
> +    items:
> +      - description: MDIO reference clock.
> +
> +  clock-names:
> +    items:
> +      - const: ref
> +
> +  clock-frequency:
> +    description: MDIO MDC output frequency.
> +

mdio.yaml has:

  clock-frequency:
    description:
      Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
      defined 2.5MHz should only be used when all devices on the bus support
      the given clock speed.

Why is that not sufficient?

Maybe add clocks and clock-names to mdio.yaml? They are generic
properties which other MDIO bus drivers might need in the future.

      Andrew
