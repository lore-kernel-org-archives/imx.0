Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651216;
	b=jhd5H7juEUia6TbnMbxbc/9ZLmafjCa7sd7Gco2gwwYN241tiJntiiWwFQLo4m8kQ4NF
	 n8fz6LqzhYi8TAivks2mmQ5V7c9olGg9yFUMAZO7JqOj6/5PHk8W02W15bkL7i/SABt/C
	 dxab1fMlUQeCbf6YndI2ZQdqLa4e24saT0ir2JDSXnbiUZrytLFiKwypybKWWmprdlh1D
	 IDgGlnVbhR1+VGvzhNHumiWhjUV1YH3vAcYyadJZ3/vXhRe5yoXj6cUyqltq1M+HKkw2X
	 kVBA6m2KlUwLZkUQbdTevwFAQUPi8gAR0AeVNvYKjVZSmGRvMd5pwN0SeZ76QSmJjXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=lEgTTL3TGxrSdPvC/+Q5a7dkE8fncU7JZ4wjjVTPAEo=;
	b=xZ/ciJhT4Fj0VA96fPv56pCl3vCcumx4jUedW0hjLgPEYjdvBPYEUtDL1f5tEzs05ovT
	 dwUxQdFBieyihwzcyozBv3oaPHAPhSZF6peKoUGJ1ie51XcYZTqPOXy98itIFfN6DoJQG
	 XshJg5Sy9NINZxbxrxMfsDtT5+Cl8Nv730S4lNnuSTMkdloSiU5cHZk2SYSd8rq9e9XS0
	 ybBKNVa3ipOI7IaJlGfo9C+EoIe5rmjWgE+osIgNJZYc/qbRshaaUMk9JokLGVR9CSduK
	 dfRIjgEDqqD6kKNIYdTMEWQkQ461B0BZd/5TOddQhlJDQbtNIcbs3P1WkKuARlbdl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/2g1+CJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C47606A684;
	Wed, 30 Dec 2026 17:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/2g1+CJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9E61F00A02;
	Wed, 30 Dec 2026 17:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651216;
	bh=lEgTTL3TGxrSdPvC/+Q5a7dkE8fncU7JZ4wjjVTPAEo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q/2g1+CJ5vMRzTs0xBwGfhl/ntwSTms7E42BsOOE1GOcFxRA96iyl8qVbgL2kU4HX
	 rMsTkdtLjyNMO3Ov2dnCDGyI7p1/Ro95FUq759B1vzWrPStqnMSzRd/l+U2hNnDpKu
	 aO20ASwC22tflJPAHh4qv0KcP9VR8rP8LvndVKFhp9PD3J3dfTHXgPSfgZlG1l3Oyn
	 FWeXr+0A+2Dt13FskXLa5k6PYNbVbgmNGOUpaH3YDj4NF2AK5QS3tKXc81xUeOf8zI
	 j0jBv+/4K7jC7lBDQU8IN+0XfEh1wgQs3VRTFUXvfsFWVYfZOHMUm1F+rjVCGEtT+X
	 YSOnKimLEGBZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D0E380820F;
	Wed, 30 Dec 2026 17:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865121453.3595695.18225952351443379411.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:14 +0000
References: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
In-Reply-To: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
To: Wei Fang (OSS) <wei.fang@oss.nxp.com>
Cc: frank.li@nxp.com, shenwei.wang@nxp.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 wei.fang@nxp.com, imx@lists.linux.dev, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 15:07:23 +0800 you wrote:
> From: Wei Fang <wei.fang@nxp.com>
> 
> If mapping a TX fragment fails, the scatter-gather error path unmaps
> previous fragments but leaves their descriptors marked READY. A later
> packet that uses fewer descriptors can expose those stale entries to
> the MAC, which can DMA from an unmapped buffer.
> 
> [...]

Here is the summary with links:
  - [net] net: fec: clear staged TX descriptors on SG DMA mapping failure
    https://git.kernel.org/netdev/net/c/8ac758508305

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


