Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780576;
	b=BFvQZkqpI7gMx5Y5VxEK4R49TySaYGtoN+cqXQbYh2Y8HuIhR7QEYW9Jc6SMr2k+g7vc
	 hguXWpeIr7/2qy/Ry5DjKYF5meokEEC0lQu4LKQsSTSYd6x5RVKLKm3HedItYawoBIJ0T
	 yr/SDppIEPwhPTZawhp8T1JNx4sXi85EJaug7P5S7yXdprqqQxZYD/5Q7nnYHfwwjpTrx
	 SwLZQlYVOBfgfjyhz0MV+K6L6fb/HR350+jLEgksf1FSX1uib+72gEQWI8VJYBjizZd/u
	 oOw9GY9vuIAnZYBbPOQGkYXWF/H+VJeDO4XkZ/nsiirr1L7GGoxAPFiI910Kqnc6+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=;
	b=eaJq9HAn0pAVmJIAO43UU7xVGzVtWOtdytdrzsRWW2peeOtNxXh37REgc9LPArO2xoUY
	 6KfnvgJaLJ4imyOlMI32u56GeuwxmYc8YRpBSka+Urk6o0C0mexgNhjmaqCj9GW58olar
	 OoMPcfttz1CoCGgdNDvYvAoDwHnULioDi8Pvi/tnoDew7RSAdpiEm+K1ptyD/6pJ1d7C3
	 6rvAwB2yX/hOSCJg5L5twGABTPDBkKjaoOCYVKNqay7NQmWD+N0R+fQAF+w5vd1tv95Wm
	 xQmIe6hLVIuO1mmSH+QE1LL7nRByOt/vBupaPOfBSp64KM8hwMggrDfhXULcpoHck1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36C3606A31A;
	Sun, 20 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IS8F6tmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386D41F000D9;
	Sun, 20 Dec 2026 15:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780575;
	bh=ko7lga++Wv6i9spY3WvFUh8bzc9en8SUmH5drZ5SFug=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IS8F6tmwQMZV82fZdhpbC7clYwMiFx9cn5bV9xJkDvmCImYiWj21pwpq96ZTBhgC7
	 S+e/+07QUm1qvPEljkuGBz4worjFM23iNtrMTN7KZZMVp22ctO4fU6DbYzUAuE+ONd
	 +vRyIGf5WxfDSsc1vnfgxcsM5UWMNwtDU/Xyik00F5h9IrMfQushpAUrSvpWUmPAxQ
	 C3uw6fCe4S0Ec4lK2dh82U3gWeG+ti0tzWNTGGK9JPUma875VIFE+GfPxtOH3gPgZM
	 Zzykihh0eup7P23mP4dtVrOvYNPxR3En9n3Od+hf+1WkrVDZWKSKRbbfDeynCJ+6+0
	 LY14EFHtwd/GQ==
Date: Sun, 20 Dec 2026 07:29:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: wei.fang@oss.nxp.com
Cc: xiaoning.wang@nxp.com, claudiu.manoil@nxp.com, vladimir.oltean@nxp.com,
 andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, pabeni@redhat.com, chleroy@kernel.org,
 richardcochran@gmail.com, andrew+netdev@lunn.ch, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v5 net-next 00/14] net: enetc: refactor NTMP table
 handling and add generic helpers
Message-ID: <20261220072934.40f97469@kernel.org>
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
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

On Fri, 18 Dec 2026 11:08:27 +0800 wei.fang@oss.nxp.com wrote:
> This series refactors the NTMP infrastructure to improve maintainability
> and future-proof the driver.

Didn't get to reading this in time for 7.5, please repost after the
merge window, sorry.
-- 
pw-bot: defer
