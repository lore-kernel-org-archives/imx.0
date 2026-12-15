Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335993;
	b=orXvxm6nNcvosMzykbiiQw2Sgz72XS/ZthZqRhtP7lv5afU5NzadCau1+ZqE7HsTcIpW
	 rJxMJ4C4/zPMRU39/Laai1SfCyIBaLbV3pIWMB17iYS8IBUK+beZPJNmqcqz6a2jbgj9E
	 CqtwP4mnSuJDTozP9oYsNSSjKXsti7rOATqFYXjIzs6bjFz0eX1hSvmlPlKDNOaJHz3A4
	 XES2YnWjvFKPp8X9no96A2V+vMYUoSvkoRTAlM31Dcrhr7r5yLNxngvUL6/e1/VzEjyr4
	 0PEL/SOhBrIzTAA2LM0E12TNB9ds4kNNod4y8TprHm/RAe7DrK8KtwffMtcuJOBCTKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6yO5PuKDplk7bh7xyWPGRJNfwt1vDCBWCQWViE7QBp0=;
	b=dg5QHgxB122lQCPNojbcj6e8+pEX1+6t2qeI+f5c35LO/xc7GbeiaF1pmDXOk6PEutu7
	 vaC/ouQ6WUSh7NdeEpmHqNxtFqeMWpIM52MR/cne+9ydX6J5VdcqAceF9qUJnM6CeoGh/
	 lvwvZwfvxW1dPSo60LsqRSfLPurKxSJIOGxIEhrqpOgAwUkHaa2JAfftMzsS2/q8upSYU
	 +afzBBQJsD4ZafvVUMiBZg5TVle0/ZYsAPFQxT77FYN1iu6tnTgvleCtq27ftm5Vhl1Dh
	 3YGEsahNbiLIuriDbWFd3eM4SJpTsaVuzcFlOvnAgOeKI4kg0QDiaPYplp9a0NYEyNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYM3fn4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6DC606A32E;
	Tue, 15 Dec 2026 11:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYM3fn4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72D321F00936;
	Tue, 15 Dec 2026 11:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335992;
	bh=6yO5PuKDplk7bh7xyWPGRJNfwt1vDCBWCQWViE7QBp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VYM3fn4Nr6snF3Y1uddH6DMYyQemHZ13SWrof60A66K5ynSJwaIJAAQjI+dy9wPCW
	 /rsIMtRpo4VjOR6e1yNNDl6XMWj9F0P3Vgd8wteADhOu5LGAvDcOgGHm7cTnQfN8eF
	 F3IDf17DLa44cmxZN+lC5QlMLLmAgc4ivBBiCDwiRGFiOechO3DyAKyh7uKOho0v9p
	 p0fJAthZAkug9KlKvX1cDBXfP3BC7Y9fOXX+6oOEZds+6tSt4ija1tIRU6nSSxVty/
	 Txr5CSZgC2EsSlMEPfpb4+vDLfBm6tjt3qj0nh43HFQqM9s49RIwky/xglNjinVKB0
	 GG3ekXipcz1+w==
Message-ID: <sashiko-outbox-270532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] dt-bindings: interrupt-controller: Add NXP
 S32N79 MRU MSI controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-b4-s32n79-mru-msi-v3-2-6a6aa759cdff@oss.nxp.com>
References: <20261215-b4-s32n79-mru-msi-v3-0-6a6aa759cdff@oss.nxp.com>
 <20261215-b4-s32n79-mru-msi-v3-2-6a6aa759cdff@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 11:59:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: nxp,s32n79-mru-msi: synthetic container groups
  disjoint MRUs
--

commit 9cc9616b54dc705734a044bf450c052f3f30c67a
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller

This patch adds a Devicetree binding for grouping NXP S32N79 Message Receive
Unit (MRU) instances into a single MSI controller node.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s=
32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller=
/nxp,s32n79-mru-msi.yaml
> new file mode 100644
> index 0000000000000..7c0c8c4c33883
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-m=
ru-msi.yaml
> @@ -0,0 +1,103 @@
[ ... ]
> +properties:
> +  compatible:
> +    const: nxp,s32n79-mru-msi
> +
> +  ranges: true
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +  msi-controller: true
> +
> +  "#msi-cells":
> +    const: 0
> +
> +patternProperties:
> +  "^mailbox@[0-9a-f]+$":
> +    type: object
> +    description:
> +      An MRU instance used as an MSI frame. The first mailbox of each
> +      channel is an MSI vector.
> +    $ref: /schemas/mailbox/nxp,s32n79-mru.yaml#
> +    unevaluatedProperties: false
> +
> +    properties:
> +      "#mbox-cells": false
> +
> +    required:
> +      - interrupts
[ ... ]
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    msi-controller@40a40000 {
> +        compatible =3D "nxp,s32n79-mru-msi";
> +        ranges =3D <0x0 0x40a40000 0x1100000>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        msi-controller;
> +        #msi-cells =3D <0>;
> +
> +        mailbox@0 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x0 0x40000>;
> +            clocks =3D <&clks 0x10a>;
> +            clock-names =3D "ipg";
> +            interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
> +        };
> +
> +        mailbox@40000 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x40000 0x40000>;
> +            clocks =3D <&clks 0x10a>;
> +            clock-names =3D "ipg";
> +            interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
> +        };
> +
> +        mailbox@1000000 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x1000000 0x40000>;
> +            clocks =3D <&clks 0x12e>;
> +            clock-names =3D "ipg";
> +            interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
> +        };
> +    };

[Severity: Medium]
Should nxp,s32n79-mru-msi exist as a synthetic container node in Devicetree?

This node has no reg, clocks, or interrupts of its own and groups physically
separate MRUs only so Linux can back a PCI function with a single MSI parent
domain.

The generic msi-parent binding in
Documentation/devicetree/bindings/interrupt-controller/msi.txt already allo=
ws
allocating MSIs from multiple independent controllers; only parsing index 0
in of_check_msi_parent() is a current Linux limitation, not a hardware one.

The wrapper also claims a contiguous 17 MiB ranges window
(0x40a40000..0x41b40000) across MRUs in different clock domains separated by
a 15 MiB gap.  The standalone mailbox example in nxp,s32n79-mru.yaml at
0x40b40000 falls inside that window, yet #mbox-cells is forbidden here.

Reusing nxp,s32n79-mru while forbidding #mbox-cells makes an MRU's role
depend on its parent bus and forces moving nodes and rewriting reg offsets =
to
switch between mailbox and MSI usage.

Keeping each MRU on its actual hardware bus at its physical address, either
as per-instance MSI controllers (like fsl,mu-msi.yaml) or referenced via
phandles, would avoid encoding this Linux limitation into the DT ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-s32n79-=
mru-msi-v3-0-6a6aa759cdff@oss.nxp.com?part=3D2
