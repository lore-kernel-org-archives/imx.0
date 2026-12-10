Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904333;
	b=AQXMKQBuIXKbRgqadqLqraiK+x6Vr+GZfw+LOUakG+NGtsGe1k9eAcCJ6vtRd0bXoOX8
	 hKhnE9M5wJiz/rGVdsW57o1DnT1juSNnXWiTon2VU0ugECTn/h+ISfbm0hRT7MJiTcczj
	 RD8gmP3LYua1xb+x3eXQ85ij4ji70G4iJQE2s1HxM2//G3ET9DkL10slfw1IUVKgB7tfK
	 qB6olAB2oTJB7hNjAyWNiZH+75chC8lFF61Z3v9pGcuNOQwe+8m6t1ssOtRT2R8V1RuTA
	 5QbMaytD6GspQbC1dU4Um3YWKhiCLLYTqRQtUuIo4oLbY6jKNaItgmroUJSrtUzIyaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/CVTjUT+g4qTOYFV/kJ0iQQJQ2y3Y4VQLp+Vzn9Myjw=;
	b=oi1lr7ocTIKQb/K8KMW+tSuwEun+cGkbj5lp8RB2HLqlsYeo8DhkhRSGPymY46ytmM4a
	 HqQ3vBhtXC0vg4IMHYpigCP/SyDaAUzXdEylirfSYiFPEa6mLO/6lQVU6Y8wVCuqZdmY4
	 e7E+bNBqoU7J7E2+87zHwgVCOmCExXbdeyNWtsm7EtvZvHFEfixMR3BRsgdSqG1cb8nm9
	 lfXvUpp6xbh6ouWmibQnyI2WJnYb0lfGDtwJcoR8c0jUfIUsDjO3c+TJE4Bsjf3U4REhE
	 tGLbZbVm8R8dAhLS6DYGQMGg5xFYG58InRbFevbszbADix1t+Acc9DK4pGrR2dmLgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3dofThu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC86606A323;
	Thu, 10 Dec 2026 12:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3dofThu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A789F1F00A1C;
	Thu, 10 Dec 2026 12:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904332;
	bh=/CVTjUT+g4qTOYFV/kJ0iQQJQ2y3Y4VQLp+Vzn9Myjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3dofThufQKqtC0t07GM7QJ4G+NE9vl84A+aHCYkwvjRyezYRAnmwSXswhmnOjjhV
	 v8aShJnrF3b/iat+ok68tw6vQgLb3jcOKl8OhNMFQWp48u6wGY2ZMcjAnpWixR8Kpc
	 jh0gVrHGqcHVr0gw4B6v0pbGnDrPBd3H3IfZeEf6VbYbWSa9KxLYypiQyy41KmIEIq
	 hMlXzKrvFM3kn9mx6Nkh8DBJooeNsqfya8X/wX+a1aOaoJJyaaAe0q2zqwftcKJEXB
	 I70XvDyWKI5UG2lBKJGjYMM2QYED9a/e8kRz2RytKhaoOzRJJ7O0tEyHO4LMQgoNV+
	 oXXcJ6vrh1t2g==
Message-ID: <sashiko-outbox-260982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] dt-bindings: mailbox: Add NXP S32N79 MRU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-1-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-1-1a6a67d990c8@oss.nxp.com>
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
Date: Thu, 10 Dec 2026 12:05:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: mailbox: dual-role MSI reparenting drops
  required #mbox-cells
- [Low] dt-bindings: mailbox: interrupts listed before clocks in
  nxp,s32n79-mru.yaml
--

commit 01dd99506b433f1731347b6c6a2a7f0724b90cb7
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

dt-bindings: mailbox: Add NXP S32N79 MRU

This commit adds the Devicetree binding schema for the NXP S32N79
Message Receive Unit (MRU), describing its registers, interrupt, clock,
and optional #mbox-cells property.

> diff --git a/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yam=
l b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
> new file mode 100644
> index 0000000000000..8ab3c912ec4de
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
> @@ -0,0 +1,70 @@

[ ... ]

> +  An MRU instance is used either as a mailbox controller or, as a child =
of
> +  an nxp,s32n79-mru-msi node, as an MSI frame.

[Severity: Medium]
Should an independent MMIO MRU block be reparented under a synthetic
nxp,s32n79-mru-msi node just to select its MSI-frame role?

This encodes software role into the DT bus hierarchy rather than
describing the hardware.  In commit "arm64: dts: s32n79: add the MRU MSI
controller", the same MRU block changes parent, unit-address, and reg
offset under a synthetic msi-controller spanning a 15 MiB gap.

Because the MSI binding reuses this schema for child frames and forbids
#mbox-cells, #mbox-cells is left out of required here.  Standalone
mailbox controller nodes can therefore omit #mbox-cells and still pass
dtbs_check.

Keeping MRU nodes on their physical bus with #mbox-cells required, and
having the MSI controller reference them via phandles or use its own
compatible instead of reparenting mailbox nodes, would avoid both
issues.

[ ... ]

> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-names:
> +    const: ipg

[Severity: Low]
Should clocks and clock-names come before interrupts here and in the
example node?  The canonical Devicetree property order places clocks and
clock-names after reg and before interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-s32n79-=
mru-msi-v2-0-1a6a67d990c8@oss.nxp.com?part=3D1
