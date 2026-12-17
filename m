Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512406;
	b=Lto+GaVpRrnV3NTCyb0vXTjaRh7yWmJ+N2GgIpMhnSdcdMcMu/E+pDMEKryuNHSmMkuz
	 c4pO6UKN0tixhKN0nozIBlHtgjW+GKX7qCuDVe1Q1aaz+oskPhLkRonlc0OWONiTQ+n/t
	 6NcSQGZgKZCTV2PqmCWWESMTqgg4hV4kNH6lK0RCJ4kMrm6J7sR1qeULZHMr+huOnHI+S
	 431pt+ouzu/a0NBgS0dvgTXa2RgzivwtaMqRc2rMxoXrdt9NXMNr3b8XmUskrI8cWhzo5
	 B3D/g0B2TY87jRDf6KH/Cl8xmJJMCPXC0Y4TvsNVra6oVRIU8b2TyI4HsjZdKs8oSwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HYW1fS+Wt93tEcpc0elLSeUY5g9WGvycwJU3eYHtOZQ=;
	b=V+8aESCTM3Kn7tApLmYNnZX5qbbsLfCti56eptu2Sey0P9PDiUPLfDu5zSIiAV0IleIU
	 mmvmWK0mj7zb1BCV9ml8e1smOyDFRn8BjpTSTNXrqMcAQ31n/ZfhMqvn4P54tNN0Kb5uI
	 0dX+8PXBIv0O6Ot6LK8SwyZHDjPo0RSXX6XZdz7gDkFb39kCHmW54AkvahakH1DCwIQLq
	 0v6rd0HqrgPRjt26KaF4Y9/6dQi3Oi+fIxksYJjTIkkosJf3V0oyESy9l18Y/4ZlDPRaM
	 EGwqYOVcidyKDaCVXlaUqBzr0TB0mTWukIS+T9LaxmFCv0/jENyYzzHJwbjM+okpXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogne9hKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E923E606A31D;
	Thu, 17 Dec 2026 13:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogne9hKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1651F00936;
	Thu, 17 Dec 2026 13:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512405;
	bh=HYW1fS+Wt93tEcpc0elLSeUY5g9WGvycwJU3eYHtOZQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ogne9hKpVS6KxfbZPzCRe0pu4SFP3P8/5rLgvGqQzkRZYVGNCn/3ssLgvmeak2isC
	 vlSlPGSfsdf4fSkaHPEPv7e8jGCn3HdC3C6SrynT/bjwymbGWwo/itqygp8T3Zf+co
	 WDmA/w7itPHngmTYJSNbH+o978F9nCbTtocF/guDwuTS13w9tGDNLzofS9pwi6CoZW
	 +jtyhstxnGOTbxHktjOrcBIQykZtjKp0r/QN3ArMGPDhPKehjyEcCW63U24sa8QII/
	 vE41RFHG3biPoVL9biD5uiPe4awDx1mbEc3WClbyh0dJ6htwgzbzf8sr2inO7qGiqh
	 OprmIHz/XA9BA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6F676380AADF;
	Thu, 17 Dec 2026 13:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: netc: Hide multicast entries from FDB dump
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179751240434.2384495.5452715211409445495.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 13:00:04 +0000
References: <179707892888.2591688.1855358136182186576@gmail.com>
In-Reply-To: <179707892888.2591688.1855358136182186576@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: wei.fang@nxp.com, xiaoning.wang@nxp.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, imx@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 12 Dec 2026 12:35:28 +0000 you wrote:
> The NETC switch keeps FDB and MDB entries in the same hardware FDB
> table: netc_port_mdb_add() simply calls netc_port_fdb_add().
> netc_port_fdb_dump() walks the table for the port and reports every
> entry it finds to the DSA dump callback, so groups added with "bridge
> mdb add" (or by snooping) show up in "bridge fdb show" as static FDB
> entries of the port.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: netc: Hide multicast entries from FDB dump
    https://git.kernel.org/netdev/net-next/c/06497eda6e95

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


