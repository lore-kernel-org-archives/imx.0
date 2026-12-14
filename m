Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256981;
	b=095GY/CTJxL+0PKrZpF+989oMxWqjd+DPAHTDPhdJQLuABnq2efD5+/YgbwQdedJx+N9
	 RDmszsH97bGRnIGKDBlUTfgIBB3I/fq4uesf7Vot4MAYNWlGqHMV//5iJcSkSTHktLqtF
	 wVgQn3zntAdQEMkEE1gSeNe2iwmLG6+0r33LhCY20qwUJdMLAAP8ujgwOwKvB/Wcd6uNz
	 gELnwRcE6vaOqsdJhTLF+OKupbBOpIOBnz8u2/FAaOI69HBPFrtFdaadz+Gs9O+30IXGW
	 IZyzWL9h/AB5jucD/y40t/+/CPjMa+b8C+o1H8fxOG6bpSRXNZJ3Myf9/o6coxth72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hDtpQRpmFj39PP+/YUY9TA1JSHsFwEp8FGH94Reih/Y=;
	b=ZWt26a8BHn49iAiLWJ1yeYqfCkbS4lrejP30i35s/26UAlJhT9OLkE/HLCh1Y0iqeSKT
	 cG0aYOdlUxZT4p622YnDHS3HPeBYYrAsidbFiKl/4CI301HIVMANlpHgKfhCFCpyDpFXr
	 9LU5YNAnPr7OPID3u9yTLRM84A3SETTs8Cksai8sEcUO/g321JOZMSj/l4MzRRqaB+qhO
	 JnmOi5PCkFjQBECloLnT2sIABv3/91Jjn9Q/Klyu7Hb1VYKZ8QFTzt6F44XDa2dbH8rwR
	 RO5292taitmLg5KJNmGpJ7YzgdTt7VeT5UIQzCYka3PhYRxZsrAh1bKeWJWxu7WEKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlxqpDMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264E7606A31D;
	Mon, 14 Dec 2026 14:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZlxqpDMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680431F0156C;
	Mon, 14 Dec 2026 14:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256980;
	bh=hDtpQRpmFj39PP+/YUY9TA1JSHsFwEp8FGH94Reih/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZlxqpDMZCwwtwdPayz/Hl1cRx48CDwW5zhkp/n8rre9/h4dD+dRhGxK4dCPVzJj4t
	 ShVnsTy7LnJ0K3DSq/XY+14g7dE5P35TZP8fCOF6fbiFBLasfT0yExY6lZealahULk
	 JBjszuyj8d9fGcJ3YlxsHOD6PMsjbHboDDMXcdT+JWOvXPS7ga8NYb7CsDh1wmTjwe
	 dKj24Trks3N5ipCNkSP5LUd1+SgxIa3RE4vSimaKA/zMVok5O4pi1qFx+IIkxC5zux
	 mSOaXphcr7HEh9hoKSgiv7sNqI43EtfmzBRw+GukeIcmu1vCwKY0G/H7mvKGgqibfY
	 jo0KGTC8dCsjA==
Message-ID: <sashiko-outbox-268661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx93: extend NPU SRAM to 384 KiB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
References: <20261214135337.2117379-1-stefan.ghetu@nxp.com>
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
Date: Mon, 14 Dec 2026 14:02:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: imx93: unconfirmed TF-A/TRDC access for 384 KiB NPU
  SRAM
--

commit a29fce187cb7f3d1a21875764a88e0bbeb399095
Author: Jiwei.Fu <jiwei.fu@nxp.com>

arm64: dts: imx93: extend NPU SRAM to 384 KiB

This commit extends the sram@20480000 node in imx93.dtsi from 96 KiB
(0x18000) to 384 KiB (0x60000) so the Ethos-U65 NPU can use the full
non-secure OCRAM region below BL31.

> diff --git a/arch/arm64/boot/dts/freescale/imx93.dtsi b/arch/arm64/boot/d=
ts/freescale/imx93.dtsi
> index e926b6360a9d1..a6d4c391e6e57 100644
> --- a/arch/arm64/boot/dts/freescale/imx93.dtsi
> +++ b/arch/arm64/boot/dts/freescale/imx93.dtsi
> @@ -62,10 +62,10 @@ npu@4a900000 {
> =20
>  	sram: sram@20480000 {
>  		compatible =3D "mmio-sram";
> -		reg =3D <0x0 0x20480000 0x0 0x18000>;
> +		reg =3D <0x0 0x20480000 0x0 0x60000>;
>  		#address-cells =3D <1>;
>  		#size-cells =3D <1>;
> -		ranges =3D <0x0 0x0 0x20480000 0x18000>;
> +		ranges =3D <0x0 0x0 0x20480000 0x60000>;
>  	};
>  };

[Severity: Low]
Could older or alternate deployed i.MX93 TF-A / TRDC firmware
configurations restrict non-secure CPU access to any part of
0x20498000 - 0x204dffff?

This rests on an external firmware detail that cannot be confirmed from
the kernel source, and commit d213404642af ("arm64: dts: freescale:
imx93: Add Ethos-U65 NPU and SRAM nodes") previously stated that 96 KiB
was all that was available to the non-secure world.

If TRDC restricts any block in 0x20498000 - 0x204dffff, sram_probe()
maps the full 384 KiB with devm_ioremap_resource_wc() and ethosu_reset()
unconditionally zeroes it with memset_io() on runtime-PM resume, which
will trigger a bus fault or SError panic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214135337.2117=
379-1-stefan.ghetu@nxp.com?part=3D1
