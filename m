Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360414;
	b=ykvd2HvDzb/0MMY0S1q9OVxwlXe8HH7M0b0d4ewRO3RUdNbOGTq00scyysXA37B7pd/P
	 owkQoxwcmURbpvBYarZvDdFEglnj/89Z+jGJe3twoa0QWXlRWHSMhws2QPUHnZApE+h/l
	 zxabZ3elw2BoVNXhDEpbZOt9kbOygNRae9A1O0zpVjzjlr82p1Hu8idScxbSLlbcgZIwq
	 akutSxOgikSTrLK5Vk+UyucFx/hEqvLjquSEu7knWubckgd7791t5/+FKPS54OqzpERqY
	 gSaFNaQZCYA4Dx3UzJ4gFTKyjAONVfxkRNRGkVkTuYPdYTCIK3GN7wMOgJ0mR4dBHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360414;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/XiP3zYJHxMr++xH8s+RAp+2aHv0LvUiGNFvpXhl3v0=;
	b=n0CQVWnY3HzXX1kUArmq1cbi7ih+RmhWkOE4czDUwCRUs82/e/CyE/U3AyIWf1p2oGL0
	 Uco5NIR38RGchZops19P55TDNsq+JlmWCBxpAh2/IfpVakO/b8T153VPuLbHVBIu/nU6z
	 Gtcuwdt4VdH6j3uUOy0QilxtH/LW6WKpAPpj/6cpagbsv5U3cDGXTPU0AX0piUDuoZC4C
	 zuE+Jb1qDgo2TTWt2Ki5ijbHLsDRcYMA42OHiI2UzKsaOInPcJ0b6bwwGicv0kvmwTFdI
	 XYR3k/eB0kPLAX/eu14S5Fhgh/YIgq/xz2KS4ugJLGz/crHsw/cEi//ZfHCEiEXWsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH7eNq6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D7A606A33B;
	Fri,  4 Dec 2026 05:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH7eNq6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262201F000C2;
	Fri,  4 Dec 2026 05:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360414;
	bh=/XiP3zYJHxMr++xH8s+RAp+2aHv0LvUiGNFvpXhl3v0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UH7eNq6iC21S5DYHkFBFHRKneIN2Nw5NW8hmUOx8YOpA/Yyhjpbw4Nw3jZKdDUuOX
	 ze5iFTnAPIa9CbJwWXL7Gb1xK+ZmnvJCG1suL7FWrb3M+Ots3yWue3dqAiG3wu8Mwp
	 oUAduQLVp207OjR6d/hpssedCNd1qFCT4L9e8fJKgRowRSfAS2aG9a2UduIcOs/119
	 Ej+zw7ljoPJBx8W4HOvAaPTAIVi5rIoLhQQQG1ag52Jz1jTOks5+l+9D2P4s8bUiX1
	 6bxvUdS/qOEC+Vn1aeMlVQ/tHlVPlrvobElEokddiuSqhnzxPGAItsA3K8kpSabsab
	 QbERAX+nXEyDA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9383924A7A;
	Fri,  4 Dec 2026 05:00:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: dsa: tag_netc: improve log printing in
 netc_rcv()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636041264.834438.2818250252962088460.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:12 +0000
References: <20261130070919.2250959-1-wei.fang@oss.nxp.com>
In-Reply-To: <20261130070919.2250959-1-wei.fang@oss.nxp.com>
To: Wei Fang (OSS) <wei.fang@oss.nxp.com>
Cc: xiaoning.wang@nxp.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, wei.fang@nxp.com, imx@lists.linux.dev,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 15:09:19 +0800 you wrote:
> From: Wei Fang <wei.fang@nxp.com>
> 
> When ENETC VFs are enabled, VFs send some broadcast frames, which are
> forwarded back to the CPU via the NETC switch. However, the VEPA switch
> are not currently supported, so these broadcast frames are dropped and
> a related log is printed. Continuously printing the log is pointless and
> can be annoying to users, so the log is changed to output only once.
> 
> [...]

Here is the summary with links:
  - [net-next] net: dsa: tag_netc: improve log printing in netc_rcv()
    https://git.kernel.org/netdev/net-next/c/4d1af9c75976

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


