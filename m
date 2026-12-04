Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360431;
	b=DN7gNOMuANffSoBcpD9Vbr2rnt9Phmc1RcPyWPt1onSV+bULTxe0r/JESn+QMxnBAUMS
	 IBMcrYn8uKGCmZ93nKHxm+PW1XpK8n2gMmwXguvhaohqBOVAULl5Giv77cM8rDGaRVi1t
	 Q7HhNsnGKtkeK8Hso/xpyzqMeV+d1VJvQ5kdXzULyeAxtujwSuDX0TNx2JYHA08PIrmX5
	 Q5nvI34h0h33Ahq16IILdbck7+i5sO8jOkacfiNhjQ2woUHYddWlLDJVRJk6BXhpwOrXw
	 mNJfySZHQpH1nZ9dtBS822xEors+dw+tqhhY0gIEc5rz3iv6Ui8Wer48CoIH87JfLCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360431;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XBdE36dJxFFel7vMaqyoRxkOpyWIdutTkj0kRQAwPlw=;
	b=k/iNvF+Zi15FPWf1KDi6NFAwgRdg46iZJzxKwvXmCkzFYtlouSkpYL5DSyqdj7ZvPGdh
	 DlZ53p6ePUEJsLkHQnpUYfTeI5xvhdiT7VCES9Nnm4vHXoycc4cLCk3J00NLwVVN9QYZ+
	 aoqV5G3p/L6PIepRQrRlnG3Mi3o+wNh14eQ0lOL4FzlwddVIO/w/K4LWYPpOigtIsf99t
	 xU+tNd0eN7K5kkKBDPzzKXfR5cpy8vPC3ovWOp+/rvURmiBkrKSIkbfeATo4WQw4CZVMA
	 NDsyg5MQS9uxmyHUlEz9bFBT3J31B/ayUMoTHJ9GcaoXGKyoQKH8KngHGb/Y5xzJpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5ZwOqYI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF06B606A6A3;
	Fri,  4 Dec 2026 05:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5ZwOqYI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30D31F000CE;
	Fri,  4 Dec 2026 05:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360430;
	bh=XBdE36dJxFFel7vMaqyoRxkOpyWIdutTkj0kRQAwPlw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j5ZwOqYIXDpnIyTSVEsO8OuWkDnnRMLX8fiWl6EtJhiqA4d8TA8d/9d6QM7F0AIMc
	 DKlOeRj3IQsDYqm7c/4CanU+nfIrgbSe0WoCiU4XLALFB2wyntEzqavrGWa1S6EA8A
	 GKBwkcoVPiekL40UQTYxttH7XSiYRAdmthAvxIksD5Opf2RUfHszl92YqK8G5OwyLZ
	 4jKV5CNph8NCX63v2mEMz4OKMvkVfeCvB6xvJfs4z6ktpR2hVOWShN/btnPl4UIoPu
	 vndFFkp5++TIOmksRqG2Kflu4O9KcuQHSXu0sAu8+E15rHs+piTWmnwqPuH9BAYZvs
	 iekqEDzOQYcbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BFA3924A7A;
	Fri,  4 Dec 2026 05:00:30 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: dsa: netc: break tstamp_queue walk on first
 non-expired skb
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179636042915.834438.3124009399860321220.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 05:00:29 +0000
References: <20261130082908.3251260-1-wei.fang@oss.nxp.com>
In-Reply-To: <20261130082908.3251260-1-wei.fang@oss.nxp.com>
To: Wei Fang (OSS) <wei.fang@oss.nxp.com>
Cc: xiaoning.wang@nxp.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, wei.fang@nxp.com, imx@lists.linux.dev,
 netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 16:29:08 +0800 you wrote:
> From: Wei Fang <wei.fang@nxp.com>
> 
> Replace the continue with break in netc_port_tstamp_timeout_work().
> 
> The tstamp_queue is a bounded (max 16) skb queue. New SKBs are appended
> at the tail, and each SKB’s ptp_tx_time is later than the timestamps of
> earlier entries. skb_queue_walk_safe() walks from the head, so when the
> first non-expired SKB is reached all following SKBs are guaranteed to be
> non-expired. Normally, the queue rarely contains expired SKBs, stopping
> the walk early avoids unnecessary checks and improves efficiency.
> 
> [...]

Here is the summary with links:
  - [net-next] net: dsa: netc: break tstamp_queue walk on first non-expired skb
    https://git.kernel.org/netdev/net-next/c/503f683265b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


