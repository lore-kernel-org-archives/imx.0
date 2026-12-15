Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336041;
	b=l45NPe+nvyTHxS2Zpo2LYOr/Cwtsfvgr2zPycGPMHKYn00vXdINrIedgIWd3W4TGxls7
	 xIK+VTGmEBsUoCZbEGTRb9HMVEIHdzZpiF/BojoqnahXRv8pxUAU3qcMwImg0z2SLVSla
	 0eOKsNGYEhWZutIyQzAkss6Vb5yAaPogVGNvsFTpECQ5v58snK3943WeWrjYCo36a1sOh
	 s6477YFJHPPM+l29Coqqz4hj9+aap7oQxzNGjkIZRHVsMYBSTmsGMDfUvxiv3RcLcbZE5
	 0mBuqoYfefrJkTpn22r/6B811QHX2y9kv4rzkE5pwrx/hbCwmkcNNXnU8E9UjWP88Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=thx9z1U78y6LenVsp25dhSFq+r2U0U0IlpZaBvOPJdU=;
	b=j9/vNxKvK9PHH/IJsBBuq+29khZ+Suu4jrlCIJ70HWreXfFkkFC0nXRxb5SmQpgvtwPq
	 Y6O1rtt98q4mk36MNDSSNRZGSQFiGdv7/RlY/rORffMkaAOCdT/oXSF9iIssCLrPGOSd5
	 ta3u5H6cSZgp1zc0mjb6lMAAIkIWEUnMdFxTNgzs4U9EmPG3bQ9wBpSBWFQUG+s19c8fK
	 KXQFv2jWKVXnqPTsuV6wy0WwUPaEi6UCwEkc4Q+DaRYNVn9KSk4c9ErIGYrMrL9BbgQBc
	 iPPINuzZrD1B5F4+nYwH02F3tODeNCcNag7L4o7BHptAkghibgSHM77a+dY4TaHT0cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrA63lll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3596F606A321;
	Tue, 15 Dec 2026 12:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrA63lll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB5C1F00936;
	Tue, 15 Dec 2026 12:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336040;
	bh=thx9z1U78y6LenVsp25dhSFq+r2U0U0IlpZaBvOPJdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrA63lll5/25LVblWWOU79Q0AAUjx7Kmss/UgkA4EdV1PZ9A/bM/uJTHU8H2Tdrq3
	 3J1TPmSkuJLLfhnBwlX7IjZx3PIOqApB/UD1GlJExx+B+1kemwWplOqzMkss5nXp3f
	 SjxAeQ8nolIA1ZUWS3I8JAWuScL++0BEYMfxxDgvxEV9KRgZKsm8yIHZKT9NRc60gB
	 g4wLziai8z5yzUoubkHVS2Flud7z1fEs5uwK3E2c+vKlbvAMzRHr76NAholmVFcJnV
	 twMf4itsQefIqQlmeWzGvkhB2dtwIRfJvh1HV3HINoWwLIxdRn4KIh1tySSP9QntWq
	 +F3oDmYhMl6mg==
Message-ID: <sashiko-outbox-270533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: mailbox: Add NXP S32N79 MRU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-1-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
 <20261215-b4-s32n79-mru-msi-v3-1-6a6aa759cdff@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 12:00:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: mailbox: dual-role MSI reparenting drops
  required #mbox-cells
--

commit f4ca6c7b6f7c530116ed628193f2f039da0a8646
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

dt-bindings: mailbox: Add NXP S32N79 MRU

This patch adds the Devicetree binding schema for the NXP S32N79 Message
Receive Unit (MRU), describing its register space, clock, optional
interrupt, and optional #mbox-cells property for use as either a mailbox
controller or an MSI frame.

> diff --git a/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yam=
l b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
> new file mode 100644
> index 0000000000000..a095a8853be07
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/nxp,s32n79-mru.yaml
> @@ -0,0 +1,70 @@

[ ... ]

> +  An MRU instance is used either as a mailbox controller or, as a child =
of
> +  an nxp,s32n79-mru-msi node, as an MSI frame.
> +
> +properties:
> +  compatible:
> +    const: nxp,s32n79-mru
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-names:
> +    const: ipg
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  "#mbox-cells":
> +    const: 3
> +    description: |
> +      Present when the MRU is used as a mailbox controller.
> +        - cell 0: channel (0-2)
> +        - cell 1: mailbox within the channel (0-5)
> +        - cell 2: direction, 0 to write to the mailbox, 1 to receive the
> +          messages written to it
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names

[Severity: Medium]
Should the MSI-frame role be modeled by reparenting an nxp,s32n79-mru node
under a synthetic nxp,s32n79-mru-msi parent and making #mbox-cells optional?

An MRU is an independent MMIO peripheral, so wrapping it in a registerless
nxp,s32n79-mru-msi parent encodes driver role into the DT bus topology,
contrary to Documentation/devicetree/bindings/writing-bindings.rst.

In commit "arm64: dts: s32n79: add the MRU MSI controller", that parent's
ranges window spans a 15 MiB gap that even overlaps standalone MRU addresses
such as mailbox@40b40000 in this binding's example.

Dropping #mbox-cells from required so nxp,s32n79-mru-msi.yaml can forbid it
lets dtbs_check accept standalone mailbox nodes without #mbox-cells or nodes
with neither #mbox-cells nor interrupts.  Reusing the same compatible also
forces a mailbox driver to check parent context or #mbox-cells presence.

Using a separate compatible for MSI frames (as in fsl,mu.yaml and
fsl,mu-msi.yaml), or keeping MRU nodes on their physical bus with
#mbox-cells required and referencing them via phandles, avoids both the
validation gap and compatible overloading.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-s32n79-=
mru-msi-v3-0-6a6aa759cdff@oss.nxp.com?part=3D1
