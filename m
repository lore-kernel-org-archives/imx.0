Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904776;
	b=LUXDnUZmiNZizFJnpdd20dE/f/LJ6d7yUihK+JJJMg73o0+qwN+EgKqLsVMHeJD79S9A
	 n7eTmVLHZ9CHUAQxz89ZmtSaSzk5HMUZI0FvCrKKQn/pZr68h/UwiZnaLMOSdZ3xLEIWX
	 gNP03Qnk52Q4bc6OBfhPJDNQ26E/bzFu89Q/9KD1TooYWUdR4b6wuvF1Kig0ZQJbDwkRV
	 7AjgNJowfAdXdymUFydDylqbhz3ZtWWYXu8KC5eonmqcutLCnFuQbHT2YbTCoB7fGAvxw
	 JeEyJoqLW5W7N3N3jVhCMrhTxy6suudHow0TU1Z8SuaHuW83JZSaHkqbU7zA8a9drOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=To+w/wcEBuAugKso65WU7i9h3ESc14pMpnI6TE+1f/Y=;
	b=iu6pzqEf6uHLSe955kjV6KEoT/bGjfGW1mSD4En7G6TRaMjW3IkptIN0C6ako1jL8zx7
	 y9N0CcjbYY9yF323TlEtpggceVNPBz2AcJh3IR07qrNmYsQyDjCI0hVWxQKBU95vhEakH
	 kJKhoaBKFXKDVCvvNUgj9+Msvl59nOvjmCnhB+yXNY2k8vsiQZ/6ntGTSsuC6o9Qxuy7F
	 nEqqBLG+PCMxMvl154/PcM4aLRCUiAoW39q3WMVOdiWUvKhYmz3wrV+evXb0du0FFNMDN
	 5m+FMHGhbyECpWAuoQ22eH2J+MBLAkrO5FIWkplcKnjFuffDX7xfW9d8CxrchbHDV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrIlbH4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21A4606A327;
	Thu, 10 Dec 2026 12:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrIlbH4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CCC81F00A14;
	Thu, 10 Dec 2026 12:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904776;
	bh=To+w/wcEBuAugKso65WU7i9h3ESc14pMpnI6TE+1f/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JrIlbH4GqQt6Fdzxm091WcC/QPUpupqLwtorNhNjaXVqMx9b6utRinylFu/dTYExl
	 178507r6OBteSbyLLFzrKgLeR7ZqIYhbVryMUbBh0YZHXsqy73SJZdA4vvAnRgsizO
	 b80B6mTWPjF7uD+xxpLd5wykAz+bXevQKRbHHD86kdNftOR6Gy6xRmDhjjrhxdSLx/
	 rQfnKKRHkjBTXYSpAYcyOeltImMZtop2I0FMu26hvUA48SLBFO7WBPIfmuuLPDNTxJ
	 dRvKtGEfArFh9FVJWlr9E0yqlZmkym0gx/aY8VBc6yxp/+9DvHwdUrcPosT9akS6/r
	 QXQlKZ5AZTWHw==
Message-ID: <sashiko-outbox-260999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] dt-bindings: interrupt-controller: Add NXP
 S32N79 MRU MSI controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210-b4-s32n79-mru-msi-v2-2-1a6a67d990c8@oss.nxp.com>
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-2-1a6a67d990c8@oss.nxp.com>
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
Date: Thu, 10 Dec 2026 12:12:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: nxp,s32n79-mru-msi: synthetic container groups
  disjoint MRUs
- [Low] dt-bindings: nxp,s32n79-mru-msi: example lists interrupts before
  clocks
--

commit cc8f0bd749ba4a4690b4206c89401156a8bcbf76
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

dt-bindings: interrupt-controller: Add NXP S32N79 MRU MSI controller

This patch adds a Device Tree binding schema for grouping NXP S32N79
Message Receive Unit (MRU) instances under a parent MSI controller node
to handle MSI and MSI-X writes from integrated NETC endpoints.

> diff --git a/Documentation/devicetree/bindings/interrupt-controller/nxp,s=
32n79-mru-msi.yaml b/Documentation/devicetree/bindings/interrupt-controller=
/nxp,s32n79-mru-msi.yaml
> new file mode 100644
> index 0000000000000..59b71d1f7a939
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

[Severity: Medium]
Does nxp,s32n79-mru-msi model a real hardware bus, or is it a synthetic
container built around Linux's single MSI parent domain handling?

The wrapper has no registers, clocks, or interrupts of its own, and
msi-parent in Documentation/devicetree/bindings/interrupt-controller/msi.txt
already allows listing multiple independent MSI controllers (only Linux's
of_check_msi_parent() is currently limited to index 0).

Grouping disjoint MRUs forces a 17 MiB ranges window (0x40a40000 to
0x41b40000) across separate clock domains and unrelated peripherals,
overlapping the mailbox-mode MRU at 0x40b00000 in nxp,s32n79-mru.yaml
whose #mbox-cells property is forbidden here.

Switching an MRU between mailbox and MSI roles also requires moving it
across parent buses and rewriting reg.  Keeping each MRU on its real bus
(as a per-instance MSI controller like fsl,mu-msi.yaml or via
phandle/mboxes) avoids encoding OS limitations into the DT ABI.

[ ... ]

> +        mailbox@0 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x0 0x40000>;
> +            interrupts =3D <GIC_SPI 705 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks =3D <&clks 0x10a>;
> +            clock-names =3D "ipg";
> +        };
> +
> +        mailbox@40000 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x40000 0x40000>;
> +            interrupts =3D <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks =3D <&clks 0x10a>;
> +            clock-names =3D "ipg";
> +        };
> +
> +        mailbox@1000000 {
> +            compatible =3D "nxp,s32n79-mru";
> +            reg =3D <0x1000000 0x40000>;
> +            interrupts =3D <GIC_SPI 735 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks =3D <&clks 0x12e>;
> +            clock-names =3D "ipg";
> +        };

[Severity: Low]
In the example child nodes (mailbox@0, mailbox@40000, and mailbox@1000000),
clocks and clock-names should be listed before interrupts to follow the
canonical property order in dts-coding-style.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-s32n79-=
mru-msi-v2-0-1a6a67d990c8@oss.nxp.com?part=3D2
