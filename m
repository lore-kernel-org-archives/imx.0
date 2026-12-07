Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678269;
	b=r4cUPx41KO+ENMpIEf46QrvEjYlVwA39CJDlb4ZCbLCX2GBGjHb1MAPKcOS+DLOkOOwt
	 uzZBfudpCvxPVS3iQbc+iZWgTsKEkvi3S7q9ZqW10gBTei3JvNVMJB9mBrtTTRJa5t872
	 lA+f4iCGUxxmSo0WYxeHQZvlAdsI6iYbRHv00BJDnyGv89yKqzWIdhMYSRO8O0vIiG0N2
	 iuAvhF0rj0b6zFOq3ZOaoTfgeLeRUJT7ML8S8XTGByyyFMh+gVi545/bocSx2x55sHjZq
	 gTgWJ74clTMJ69TO8LzKWLkE7g5tKMRvQrkkq1WkB+7QWUaCVVKecOcUtTlqCheNQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gz2LSbo+z4W0944Zb1QOrhUsvrF51OcG2E4Jfvf0jXc=;
	b=EPAJAtfA8I6mQWK2x/k1ZGKYemVnp1pWNll5QP/jOWV4qdBGfrNGB3S+qnaHc6NbU9I1
	 7gxiV+WvTksZQ0rMAhejfahRjkI0hcsqfL2BlZXSBY7EX0dsXnmqCsTx5vPXdU8Kz54kp
	 vFX0IXhJzTYtHujNrGGeQG0RK9ocalfCoAmuQU7Ql5neirreEPxpn5OohTJRN3MnsU0kx
	 EjFiz7KfRa59TW892YOSV1h9xDCN4n2pOFktkpELIhy1XsjrNC1g38XIGBsStSduH7n0U
	 yQvAp1Xr4kWEkdK9ONeHQkG+6VnZIMVzmahAdwRO+2SmUw7q4M8uAuM8VCpDIwxGCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2LUdBfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A73606A31D;
	Mon,  7 Dec 2026 21:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2LUdBfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E821F00936;
	Mon,  7 Dec 2026 21:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678268;
	bh=gz2LSbo+z4W0944Zb1QOrhUsvrF51OcG2E4Jfvf0jXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h2LUdBfKhwwXpDI7LW2PTx/OyPj7/Yk20Yj5HAjYuO7DMpvSxPqVcIcjzfyjh7VJk
	 +oIWU5Ci6/tAEUVyfpceOJb1tmzrlsnoLM6uAthowi5A7ajAs2gneI75Fsq1/+fAcw
	 nHvsnGbOvrXNxLQ6LNTr8HJhHdwErVEpbD3fkkRSyAcZudNN7QLhDOI3Pjwrz9xFrc
	 gEZta/i1Kdj4mANBC5c8MB7Gw7a9UYui0V0dXi92SbEIYzkgCdxmh5dQr46gZPWR5L
	 dNn+R1rD1YmgrUuKNZOkisNXxPeaaNPlsm0BZMiD//TbXKj24Z/CVSkM6t4rgq/prW
	 0wwJfmEroJKQA==
Message-ID: <sashiko-outbox-255144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/13] ARM: dts: imx6ul: Share Variscite PHY clock
 and update PHY options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefano Radaelli" <stefano.radaelli21@gmail.com>, devicetree@vger.kernel.org, imx@lists.linux.dev
Cc: robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <2ccb130e2c5d02760b46afbccd643508276ae401.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <2ccb130e2c5d02760b46afbccd643508276ae401.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:17:48 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: imx6ul: deprecated non-generic clock node name
  rmii-ref-clk
--

commit 7b2b6c52529518771b244a7e96f7c71f3b555dc6
Author: Stefano Radaelli <stefano.r@variscite.com>

ARM: dts: imx6ul: Share Variscite PHY clock and update PHY options

This commit moves the fixed 25 MHz Ethernet PHY reference clock from
imx6ul-var-som-enet2.dtsi to imx6ul-var-som-common.dtsi, encodes
micrel,rmii-reference-clock-select-25-mhz as <1>, and updates the PHY
reset assertion and deassertion timings.

> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/=
arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> index d2a9877344ceb..ef838ae072976 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> @@ -20,6 +20,14 @@ memory@80000000 {
>  		reg =3D <0x80000000 0x20000000>;
>  	};
> =20
> +	/* ref_clk for micrel ethernet phy */
> +	rmii_ref_clk: rmii-ref-clk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <25000000>;
> +		clock-output-names =3D "rmii-ref";
> +	};

[Severity: Low]
Should this node be renamed to clock-rmii-ref (or clock-25000000) while
moving it into imx6ul-var-som-common.dtsi?

Documentation/devicetree/bindings/clock/fixed-clock.yaml marks node names
not matching ^clock-([0-9]+|[a-z0-9-]+)$ as deprecated, so keeping
rmii-ref-clk propagates a deprecated name to all VAR-SOM-6UL boards,
including the new Symphony variants.

Consumers only reference the &rmii_ref_clk phandle, and the sibling
imx6ul-imx6ull-var-dart.dtsi already uses clock-rmii-ref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796660600.gi=
t.stefano.r@variscite.com?part=3D10
