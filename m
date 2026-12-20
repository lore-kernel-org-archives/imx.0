Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768225;
	b=YxVxsJjdsBikHTcBN3DKsqOOyAb+HjTop5mCihR2xnkAK9wzSfRVgZgc7IsQ/nvdnlb6
	 Mc25NkjGjRbfqA7NnuNLx8faPXNPlxw0tJdFL8xnycW4oq9noysx48b4XFwKw7GLjNpzz
	 shvTFE4nBjZAYGQcImud28avlQVl0yDxwCrtOX7UNsfzs/VsVhQ2Rru24icamTgUAp2ow
	 Tp+yQiWEU81GUWtphP7NAyN6LRC8ZVes7l5GvVPeUAp1eEso1csIBrxLfq0pOjvdU3HsG
	 NNM2eAupB+ii/fn97Xr8SszEHjjEmLMsIZm2pX5doYMGe1U++EyfW9m3NeT7qA9eVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768225;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jz9/KxS8s57e51SXrY4dcc6OEjsOHqjr5zfv/R50VOI=;
	b=DYNRO3sdRqqzbzeqBXfxgcK4tEP/1vc/IhbMK+TQv4NOOQY011BTbrO4wBii9oNBnjXa
	 BGDf99VVuXlZqRVLscjNM2T7VfxbByHjxUXN4Md8zV/l2WG9cqNdlVvhzMVcKGGRHLCLW
	 DnpShW0k1KaKeK3hyf/L7Zw5AnJaEYeF5MM34UU5+yBdg2y6wH56AkKHxMC628QeNTZjQ
	 4JpgzB+X3G4gSjICVdlpOljd2gvOXFh3tam7QJX0BvmxETig/XgwKaXTBaJS8PBPYIazB
	 SPPiSnaWZ3TKDO148ElsRv+lnW+FkQbvc406XIFSPMUbFw8hPxgXZfOp8CySFl+lUlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRUo5Ve1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA430606A31A;
	Sun, 20 Dec 2026 12:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRUo5Ve1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FF31F000D9;
	Sun, 20 Dec 2026 12:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797768225;
	bh=Jz9/KxS8s57e51SXrY4dcc6OEjsOHqjr5zfv/R50VOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fRUo5Ve1MDVtE5BfcEQGlw02zowu7k7ZJpDpCYhptqeKkcM99fiSv+fIoYoWcwdiA
	 vJXp0tTgSIO+Kv8S1PzlSWmFdmm4v6Aj8u/6+dAAKdwn2bu27NjFvt1bGlu2ij1Mej
	 08oVhbQ2D+zBQkMtCorZE9JzOph6jT5r++N2gB0a3Q5Oo6Qghj8h/LYvBpkMOeuFWy
	 A1tYz+IHyL7bS272A1HAsjnoFbexlnWA4vFmdcsIiuI2mKIG1AoDEvEKV4I5PRtaZX
	 F+dHGAUR6uRQVWObYXFK386IXP5dHJlf9w4BMhFxCOTMD7otPr+ylOHut80psornG2
	 XV6MzNbAyMmyg==
Message-ID: <sashiko-outbox-280322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: simple-card-utils: honour the port number of a
 single endpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>, linux-sound@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220114857.420512-1-stefan.ghetu@nxp.com>
References: <20261220114857.420512-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:03:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: commit message omits imx91-9x9-qsb.dts as affected single
  port@1 user
--

commit 830f7b0ec9dfdd9d90a9e730480dc2ea0ca37cd3
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

ASoC: simple-card-utils: honour the port number of a single endpoint

This commit changes graph_util_parse_dai() to pass the DAI id to
snd_soc_get_dlc() and clear the single-link flag whenever the endpoint
has a non-zero port or endpoint number, even if it is the node's only
endpoint.

> The only other in-tree user, the i.MX9 MQS overlay (lone SAI1 port@1),
> now binds the TX only "sai-tx" DAI that fsl,sai.yaml documents for
> port@1, instead of "sai-tx-rx".

[Severity: Low]
Is the i.MX9 MQS overlay the only other in-tree user?

arch/arm64/boot/dts/freescale/imx91-9x9-qsb.dts also has an
audio-graph-card2 node (sound-wm8524) linked to a lone sai1 port@1
(sai1_port1), so it will similarly switch from "sai-tx-rx" to "sai-tx".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220114857.4205=
12-1-stefan.ghetu@nxp.com?part=3D1
