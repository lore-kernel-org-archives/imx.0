Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393048;
	b=jkiTxO34VM7NiHE0fC0sIE72N/pU3ot85DcUy1bVcGuyJrg0GKsp8Y1bdIQUCMzjX/ui
	 ZwW7Mj2mXoLOjHgAKR97FiMgXpfMrJ89Tiw2AROMh+AP7bC8VFb2xy01RhnbPr6sH7sSW
	 7k3dojZNxDr24mPKoSKccDwNnesG95NAbshfJ8aB8l9kQcFlDDo1pftV4E5X75HLjrKm4
	 cYVs4gMHVpHvkkc5STF7NY7Bi9Flokt5iBrefP+N5W+OOKw+XBD5eQAW7+i0Ii5gkG3Wl
	 Itgo/hojgatfbqbI3dt3qOeonTo7dRKrsycHfyiR54hamyPvBhDM25Rv1wQwFih4hzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pdwrm+H2PDTnT8tY+fjZddsZvWEWXHGaa57DdQabMtc=;
	b=Sme7WNrQvAgCdvSDuU/cVxORfC0xkaTucJKemobOUxt3mF4lJlTFhmowbXpaNVwQcl6U
	 ZfYGS9LG3jVKPIgWe/zu4lrDjD4uuB7XY34suGHviBK2pOqnXxg64bK6pZIoLmiCJeB+U
	 fX9QTQkH4ZYHCc7WOOzKzbEZaws6ruXujo+Mwph+ylZVBK7UJT0zAES3rNICvEuSRO6qw
	 QIp8vIr20AbfgoyDmK0snGgGGHhD2UeiYsQkbi4dFhfkiJp/8sv836qbz9IQQYY9nkAa0
	 /plSzAXAPPOiv0zQkKepX/PQDsmLH9jWEA6Whqu6MlXrP/WpubQBodJbdjLXEQMjsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHJWPqXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211CB606A693;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHJWPqXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B2C1F00936;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393047;
	bh=pdwrm+H2PDTnT8tY+fjZddsZvWEWXHGaa57DdQabMtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHJWPqXZGL0i/qFX+gK5tt1SjKHxTJnGCJf8G6bbuL/S0bfO8UbxmPJUq6oiHzvVX
	 6XCUcSfbiRSlb7/m1vKlPnSJwMqobiLgpYL86BUCpdeiycVy1ZA242povEAv1EKZm7
	 JvTSRmVchy7JIA2k70VcfOXXhalkyO/WX+lSPTHZOrk+FZVxwrgQ0+eJ3dDyxAK2oy
	 xw/IhwLmW8jx12Emn2lk0aJydqhhCc5/dLvhYbI247x6Y0gUvsLp474iCUXbEEOHzK
	 Z1Kk+rTjXOzQmmNpHxp/+GBp+JCuF04k9/tF0n7azTC4MmsZHOHS3Nf12E21Hkes82
	 HlGX897o+RAhw==
Message-ID: <sashiko-outbox-249926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] arm64: dts: s32n79: add MRU MSI controller node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ghennadi Procopciuc" <ghennadi.procopciuc@oss.nxp.com>
Cc: imx@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-4-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
 <20261204-b4-s32n79-mru-msi-v1-4-e66f9b0dfa79@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:04:07 +0000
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
- [Low] arm64: dts: s32n79: aps-bus lacks unit address and generic node
  name
--

commit 178cc60f42b5e8c164b04fccc6744135f5300a0a
Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

arm64: dts: s32n79: add MRU MSI controller node

This commit adds the MRU MSI controller node and its parent aps-bus node
to the NXP S32N79 device tree, disabled by default.

> diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/=
dts/freescale/s32n79.dtsi
> index 65cf65e828328..7a26688d35382 100644
> --- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
> +++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
> @@ -12,6 +12,36 @@ / {
>  	#address-cells =3D <2>;
>  	#size-cells =3D <2>;
> =20
> +	aps-bus {
> +		compatible =3D "simple-bus";
> +		ranges =3D <0x40a00000 0x0 0x40a00000 0x2000000>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;

[Severity: Low]
Should aps-bus be named bus@40a00000?

Because this node has a non-empty ranges property without a unit address,
W=3D1 DTB builds emit a dtc unit_address_vs_reg warning.  Devicetree
conventions also call for generic node names like bus rather than
aps-bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-s32n79-=
mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com?part=3D4
