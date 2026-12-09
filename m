Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850075;
	b=MmKyDLyS0k3wSCFBsdtVJ+RsqXnwkFd11Ju0tJejAEac7lklWphXaSnKI+iQzcN4rhtM
	 9876jNzKwH8y6HwEn2bYZCF8fAqAsqnH0ct9Bh6z/Tt3Gxp4hyofB2bbmLSg9hg5672Hr
	 thk8Bd5s1nFnBU8c7f0UNL7GaFcuOjpxCTWbwmawAR/gI5Acb/RFYn++AjtAK5/sqOBsl
	 u+PcQ7VruYEZU7USGTKLzttf6YtS1AhuxVIzf6lYhyClxjJA/hdygDUMt0AztdEJ3r3dQ
	 bBOAe5BaBss2EICYru84igwR/y4lIHW9nfl4ehRVkIdXVFCpaCSAwGuw0iiZUj9Cd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FgLzMEy0oiTxqgl3u7mxjh+zS6Kh87bghumwJBL+g24=;
	b=oqt5gBoDIOzAoRjWZZWZnUau3/v3nvBG/Wi+47aPCKQmevjJ0IhYp5bvg4yqm3/cZw8G
	 yNJlteOStfzjS0tL3NXp5ilx/0oDRXQ92AgtTY5D/7A5XqlIr16GO/4/z6YpGzjTjnqZh
	 Kd5WpGT0ooAG6erS7wZHdjfev6RE/sRqU2l+DIGPgk9xJTwK+ZMhVuKd3Wu3rvjyE7Oqr
	 e5jaQoPfv8f3tjwEXWpngXlA7CFDqgBE/5A8eYNX4FuI3RXpFSlS8D7ifNnnQudcurqBP
	 znboY0uWTvTCkmn0SLeQd8t9XfmJeZgjAImU3bAIrhyQANMYS8gypDqmS+SMCsHKQkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgI6Pe3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B624F606A327;
	Wed,  9 Dec 2026 21:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HgI6Pe3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B881F0092B;
	Wed,  9 Dec 2026 21:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850075;
	bh=FgLzMEy0oiTxqgl3u7mxjh+zS6Kh87bghumwJBL+g24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HgI6Pe3W2q+MEXp4OX9PtJzORto+56HFcviFq9mwwPzwKeeVv6mg4U+bEJ0PxNDAr
	 kSw+a4pUMJLHR9msFUByjrucCmOIdE/X8kWMXLYwZjUiz+UWe4pgrXRVEyNAXsgeJP
	 yKUs07CVB/3Gcv1lcqZAPJklGUKIGnmvXY3pIFXZSv6p2FydnZoi3IpFx7S79dHyQs
	 Z3qNOjSumXwlqqeRQxCVPNqJyfJkAkUz0dnqHGtbgMgLMxQIupDEfmozZmm6cTYbV/
	 yf9b8TNIqmrOH/LfYMoPR0uPMiiDNc42VsIJyq+3LpLuWCLrJImFWlwmpI/af02Z0R
	 Vg6ftkx7vMrFw==
Message-ID: <sashiko-outbox-259679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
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
Date: Wed, 09 Dec 2026 21:01:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: timer: fsl,imxgpt: mutually exclusive per/32k
  breaks DT ABI
--

commit 0f79b9b4644f56016fc1863eb440b09bfbd1bd8b
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input

This commit updates the i.MX GPT binding so the second clock entry can be
named either "per" or "32k" instead of always being "per".

> diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Do=
cumentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> index 6d41fb1203793..df4e28c27f531 100644
> --- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> +++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
> @@ -53,14 +53,16 @@ properties:
>      minItems: 2
>      items:
>        - description: SoC GPT ipg clock
> -      - description: SoC GPT per clock
> +      - description: SoC GPT per or 32k clock
>        - description: SoC GPT osc per clock
> =20
>    clock-names:
>      minItems: 2
>      items:
>        - const: ipg
> -      - const: per
> +      - enum:
> +          - per
> +          - 32k
>        - const: osc_per
> =20
>  required:

[Severity: Medium]
Does replacing "const: per" with an enum of "per" or "32k" break DT ABI
backwards compatibility?

mxc_timer_init_dt() in drivers/clocksource/timer-imx-gpt.c looks up
"osc_per" and falls back strictly to "per", and _mxc_timer_init() aborts
timer initialization when that lookup fails.  Any DTB that omits "per" in
favor of "32k" will fail to initialize the GPT timer on existing kernels.

The peripheral clock and 32 kHz clock are also separate physical inputs
wired to the timer block simultaneously, so making them mutually exclusive
prevents describing both in DT and encodes clock-selection policy in the
binding.

Combined with the allOf rule allowing a third "osc_per" clock on
fsl,imx6dl-gpt and fsl,imx6q-gpt, this also permits ["ipg", "32k",
"osc_per"] while forbidding ["ipg", "per", "32k"] on all compatibles.

Should "ipg" and "per" remain required, with "32k" added as an optional
additional clock entry as commit 2e6fc0b81555 ("dt-bindings: timer:
fsl,imxgpt: Add optional osc_per clock") did for "osc_per"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-imx6-idles=
top-v3-0-802ae284208c@kemnade.info?part=3D3
