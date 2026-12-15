Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416826;
	b=4eMt1lSM10LYxRLBKMLoZRY4LsIZJLdQlgERsftK6jAk9qs19QHq6ojpjly1u4RssYVw
	 TDKSBnuVbwCLfhU8/8/z4EkhLaFsLq1eOnl7uk4TqdYUUhIqGe51fswe7xHtak3+Ira5T
	 JZmNpDwX6eqjxMCGJo3mRTfXD1Di3sE2ST1OGlofaTRm9TCMh02gM7kQB2Bi56TSipjE8
	 y5mLgNgVqicuyFG0VerEP1LHmGWGob/260v2f2UERr7WzZag2/Ebrj2ai55fKNsvc3Ull
	 z26AKRmMgqe9Ck9eZ/YJbU3fZLkHb5rLY9hqqwUBtCugBYqrcAIZRqQ7+uXaD7+KUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416826;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=;
	b=O3LtlCrHO5g3oLeVK82yv0b7oCN7ugVFp5KEdvduYDkFRdgAsxvngyjfeQZpva+PPHV0
	 Ipa5f836/UWrSLLXJKkTqNHtlkMHbUDLzOns2S6NQvPSmsTPmgF4YbUub0+X6flpx21/J
	 tKmeWY63gY29qwqM/qgZnht+uoQsrjlAQZKznFs/Jpyoze5yKX55XDMlhCaLDefTuv9b0
	 KllyAqmTgKK63Ei3S5VyfUmqvZKiL2BxHy5f+Nl4i/AEbovVn68qR9EvvNBef5v/6wnOp
	 KloGJoJnDN70ldtXnmbZ7MpzkpuUAbyfAXxXf9W4nhP0rb0+lRcTf4SE2dyohIOMeFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875D4606A320;
	Wed, 16 Dec 2026 10:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iwdojq41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F4E1F00936;
	Wed, 16 Dec 2026 10:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416826;
	bh=ZjwRRisA7SKTLEeEPZSgN7BZOmzyAN94NJ4gDVIExG8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Iwdojq41W4MUfC/gXVF3GzXUHOMeJJ9RJ6YKc4GgOYpq9yVxnoD4nUewHLhhNelPm
	 r6scJMaho2LwIDYr8P3ufUuwr2suZxUk4hj8olhCVYF5BGqa5O6acVItS8YY0vhw5k
	 Hv31a0y2J6YSDXy/LKMqba3pgfm87q0p/VJJW1J5NGGinGEa9xjR27HKZcVGHPldW5
	 oSh2E0zXZfVEJr24eGDX2ZOYT1KXtzMzD6DihKV8ubOOKbSL9FzT+N6CiRm2GHkUH9
	 3Fba4HO496qKdpVk5XJ2At5JB0wtNHru6glS9YU9EH8/gyCKs/qE//HyKNn+7HzjjQ
	 giZIn1BidXaMg==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Adrian Alonso <adrian.alonso@nxp.com>, Mihai Serban <mihai.serban@nxp.com>, 
 Viorel Suman <viorel.suman@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
References: <20261215092317.3027652-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH linux-next] ASoC: imx-card: Release DAI link node
 references on teardown
Message-Id: <179734874674.5619.8789027787340221702.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:32:26 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1151; i=broonie@kernel.org;
 h=from:subject:message-id; bh=63LJDywrdLcRohdHr1+pRm6l0Ez6v6v9viW8hPQB6AA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKV0ksU+FctCmKK2y/FVqPXNr1b8YUpx9bGp/c9eNbvT
 HWesNi+o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPxzWL4K57Z9ko1pMXxbcKe
 hUWL8synFBW7u595or58jib38UaleQx/hf7xLJqTrBLbLfXEtmn5m0Re77cH+A75Fa93eOT053E
 MFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 17:23:16 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: imx-card: Release DAI link node references on teardown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: imx-card: Release DAI link node references on teardown
      https://git.kernel.org/broonie/sound/c/c70ce28c7a90

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

