Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463885;
	b=M0CxHh2JWpBuHX35mUfrO4Uor7HZ2at2MNKIknMOYr3rGJ3I1dx5t9RP5npuSLbTpkKG
	 ncYTvBjTtyNV/T41Vvbco0LQY/CxotZ6iPi/Kqhr7oNdjhPCQoG/0mwx5dgUJM4pJgcFa
	 kbGj/9mIIBNFNTylElVlN0XwEN05Sc17PduNda9O+u+OiS1jum7cm7MEQllGqGeytYNK4
	 LOQ/qAyGC8ib1Y64GtBrqOJytaaW8gRCNk608D2xppXaKh3BEIOOdgZFFmNjBxLFKmZmo
	 Qh0rRhGXpjcnipHqkUR/3Ln79zF8ItAbbPGuYjdSFsSplr8OD4kI8GRNKicQyV2Icrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OmQjZXVojY7exGGwVZs6V1N+BdzoCYg0H/oBntbUB0Q=;
	b=T9gbMrFcDpQhOqilMzfbRuBTPn8M7Jbs17w4UOqVM2GMOwXl13UCHnPtoqliEUIKXcXl
	 H8Ve1+O8FNKqzuH+aIpvbL5RMAG6r5Kh1baWvQkPLWPDaNmun5RkAYmg0tdfq5ir6n929
	 0C80axE//DTFJXsXvnr/bpWYQHJQ/0UtxFcDhvW5uft32YIrSNi9tMD3hfmoy7N7s5QS9
	 mEMmeB/FZiBilvJKfHTm4hGh6YNeLRmGbb8M9+Wo4sQ0wGlv3XZGL8JcDsZsyuLuTWO4h
	 UmMSMG4JBIsuc1bkJ0ztwxbTxESUuHMwK+sE43yzLwZRRA6uLvfTd55nHlaAVg3FZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq+0QOzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15472606A31D;
	Wed, 16 Dec 2026 23:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq+0QOzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E3371F00936;
	Wed, 16 Dec 2026 23:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463884;
	bh=OmQjZXVojY7exGGwVZs6V1N+BdzoCYg0H/oBntbUB0Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Yq+0QOzRcR08ZC6p+D4t9BpU4WCaKeCzBlIdOQckjvwi7Doj3DQzQ9TTZbqtwNeIh
	 9QDxZqtLtwUlOnayjb62xuIGmKT4IkzrebvYO5SzqDBuwD1Af6asGBJByhvw1atHN8
	 vvM6j3e7V2ACfqIFVXj2tNjLZ9ehZgn+kBF/pvJ83WSyOsGLcNE8yrrFs7ldfqXVms
	 UXx99OiMsBH411JNHE8XJMhvtYWeXWZ7eihIO1aHMB27Zta4PFR+op8QBriFpgcGtp
	 zXEDHeWBxsqAIiGKFmabKhxU+KbAepPla1As470xGL93VWAXJgvvbb9raejCo11V8p
	 Qxuk0ptgJjh4A==
Date: Wed, 16 Dec 2026 15:31:23 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Wei
 Fang <wei.fang@nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, Ioana Ciornei
 <ioana.ciornei@nxp.com>, Willem de Bruijn
 <willemdebruijn.kernel@gmail.com>, imx@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 net 0/4] ENETC GSO fixes
Message-ID: <20261216153123.77422c1b@kernel.org>
In-Reply-To: <20261118235055.1225115-1-vladimir.oltean@nxp.com>
References: <20261118235055.1225115-1-vladimir.oltean@nxp.com>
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

On Thu, 19 Nov 2026 01:50:51 +0200 Vladimir Oltean wrote:
> Subject: [PATCH v2 net 0/4] ENETC GSO fixes

Looks like this was missed due to combination of maintainer vacations
and aggressive cleanup of patchwork queue. I'm going to queue these
to net-next, given how close we are to final. Applied, thanks!
