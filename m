Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641205;
	b=mthNdg3vIJvurhieUgElRPr5zn74WldBttG/xE0v/jYqBQNGsbmR5rrT9B/qitm7hHNY
	 sS/Jb/Ykb9zNgC4BIzXwFRaGmxCpQSdRZMMOVu0HvfycyJnKhRzY4v8fkIAiO93AVreDe
	 bBHtFe1bgoG6++fE34lZ0EzafZ/Ao91/v6X7JNDS28iNKt00Z0xrKoffGodB5f0By9O1r
	 r8ud0Pblux+J4XSVoHM/Dlz7rZA6kfltWFlD74mz1i0wvbbXEqRv4vdOsqcsryoYFY0Hq
	 Tng08dMlLwFtq3CrkQXWCfrjyNDl/T1SGiXcnFGQgxicUMciStX7fxWi6GpwrOmYQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yDxQZTp4S6CO/fMzrUxxO4+pc5E7eWZoxG1gTu1hkE8=;
	b=RbL4Ea9tvuRXSUCT+HBamo4ho4vCALhuarYHXhzKpAHpRzwZ6WppekZwkRAnu+MjIPUx
	 CaoMyN0qPAOkazsAexDzEBREcX1ZjSd6repFexZXezQimGj1KKQeVtQ9j735Nu4ZEcr7I
	 DXwM1BjX2IsZ3JCMtkLvDv3tgg4NQ3LZjozyQvERyfYAtIk81c8plt9hVWqIYIwhHWjxI
	 FahOkkSf6NNYozb0AWYiX5qhaP5brPIqLPNwUg4oiFNIKGwr+JuarUNJKOALaDtJZjgws
	 mBKRnLG2yfytWVCApoId70mkmM9mR3eg7IjJwH0NJRYAyQlwEtROxqxnsFoSikmMNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH3poevc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCECC606A31D;
	Mon,  7 Dec 2026 11:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH3poevc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A290C1F00936;
	Mon,  7 Dec 2026 11:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641205;
	bh=yDxQZTp4S6CO/fMzrUxxO4+pc5E7eWZoxG1gTu1hkE8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KH3poevcI4xwwhlyDQP+WbgVI8CntcNTI1aPgglzjYaZtV7PoR/T4QSbpNeQxi2Qs
	 LKQHlCyykxwEP/C40gmkMmeFjUB7mAXauzkBpdKm1Y/gLtgN5AcJgBkjzBMVy2vyHa
	 xLXBDD66FJhC3KIkxLvb2ZWWVrs7aeu78IXZf71G5n4C6QmV/raMEneBVa5JhMM6aX
	 rUhiaLxgVYotqmwyY1gG+k91kEkZR236voQQBDq4ChBAbVxAZEyv84jlp2bNXuFP3S
	 FH/QV05YLktU29ZnIjTJZ+LGjLnUz3tVy/kzQ9PwA+DiprSOLigGwLIlW3IaWQ39kg
	 hh6jIlBSHOtgg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C083808236;
	Mon,  7 Dec 2026 11:00:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: fec: fix TSO DMA mapping failure handling
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664120417.3573913.16318417340932832621.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 11:00:04 +0000
References: <20261128120520.20974-1-tkdkei@outlook.jp>
In-Reply-To: <20261128120520.20974-1-tkdkei@outlook.jp>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: netdev@vger.kernel.org, wei.fang@nxp.com, frank.li@nxp.com,
 shenwei.wang@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, imx@lists.linux.dev,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 28 Nov 2026 12:05:24 +0000 you wrote:
> From: Keisuke Tsukuda <tkdkei@outlook.jp>
> 
> The TSO descriptor helpers free the skb and return NETDEV_TX_OK when
> dma_map_single() fails. As this is zero, fec_enet_txq_submit_tso()
> continues after the failure. A failed data mapping then reaches
> tso_build_data() with the freed skb, causing a use-after-free.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: fec: fix TSO DMA mapping failure handling
    https://git.kernel.org/netdev/net/c/ca35739fb53e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


