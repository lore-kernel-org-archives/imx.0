Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644914;
	b=41I5P/z0Mmfn90yMuXW7noZMS6R5bDAvBgwvXqg3mZQbXgD1yFhZ1aXAJ2YQyfML26wj
	 6/jk2547J9jBUVkfNjzzQsR7V2x8t/XjR9mNE9ObOAALj07dPyf9v/rBGy0JJ9yguY5eq
	 /dW+PTvQWBoCYRVUBIxvvQDCRc6flOY0zhHcDuBgHIQezAR8Qh4/Lu33N0e5i0o5yA5bJ
	 FA5mPFfhTgSOsvJi7Evpl4HfsQas6Y5PMtEx9wj8HpQFzEn2R+XTdy+TRPp15kgxYfbd3
	 AGL7eMRtKY9pEbNA1PHOYdyY1PHRsUbfLB6Yl4sHPCMXQLCx/Qnjn/3HKmGcdK5Kfcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644914;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=;
	b=4AdEQ2g2NsRNFbz1yfbG2zr56PirmxgXiUpSWPSUNFBq8xNqX/4imjUxrjpjD/SS0mBj
	 XwkxOMAyDjLvT4q/d+UBZT5Dy1z+O7JFEreJTvdk+fwJ4bTWkILs54DSpujwCailxe5qR
	 49tAiyCIlpbiq6Kk0blnKnDiHuyCcH9OSbptJadmROomwEBVvabPOLKZyYacZhZtJf21g
	 Yh+iXgQ8rZMRnc7w61DnpDcnxGe7GBopWA1/EW9zMLpJ+ukNvJK0cKTLDx0W6lZbc4mUh
	 wHYzDqpe3ntPn6g9+FmViDxcOaYtT9Vdf1b/P8ImmdlnI9CaDGm2keacvEVAlry9HhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA3D606A31F;
	Wed, 30 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osaz4qk0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941641F000DE;
	Wed, 30 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644914;
	bh=r/nVWyo7ugMJa4iZKEcTRZfnjHQJn1ZewCKcjxKzh5o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Osaz4qk0B5No0B+lSQM+KjtfpIcVEWpDGmtUFKr3ynrQa8zL4l1Q1MhALgCfIZLt7
	 UXWDxm3mVayL6yGzP3yd5xv4NKwdqDU3pnpzUJ3l17QRwo8cGYTvh+a3WuyYrgY541
	 WBqNjuqBNSb+Ub5tIW0/Qxjk6xFMjdLe+lVffztwEU6rhb1iMrbCvcjfY+0pPklOS6
	 JvhL3X0NSFL0gbSY98GfhY6QS8YTS0Us0LmZeprzQaD/5KFFEF11H//sESpiq9hYcY
	 RYhyAaxI7NcbqOGeE9lnkGwrpRfhYPqtOUt7WjYS7fqfJKZj3JBrghaSs0zufoH5OT
	 s7Awk3PAIS03A==
Date: Wed, 30 Dec 2026 07:35:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Marek Vasut <marex@nabladev.com>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>, Andrew Lunn
 <andrew@lunn.ch>, Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil
 <claudiu.manoil@nxp.com>, Conor Dooley <conor+dt@kernel.org>, Eric Dumazet
 <edumazet@kernel.org>, Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, UNGLinuxDriver@microchip.com, Vladimir Oltean
 <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document
 optional MDIO clock
Message-ID: <20261230073512.5be05b96@kernel.org>
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 15:56:59 +0100 Marek Vasut wrote:
> Document optional MDIO reference clock and clock-frequency property
> which allows configuring of the MDIO bus MDC clock from DT.

tree's closed, unfortunately, and a cover letter please.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

