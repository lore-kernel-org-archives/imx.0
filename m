Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019958;
	b=YOvBUCM4m/ohNmaDUpRHICZIkV3QqTATz2YSrA16HJJXRg8GsSZLb+8GPkMfBSRA7E3/
	 if/4eiACHuDYraDVHyRRwLYKZ8S09YW+JQo9E4xL0mN+NCXinHbHEZacUOHSAGxe6yK2A
	 VnvK3oguRT/kqfXeac2xm2XUl+kFKlbCBuFwe+ABwPlJIBaXnEZpQJSvup0LSJ2BcW2Ji
	 WsxyfTmO3zdG62dQpMuh169gRVjzJUyGnpCHifuSCtsxey6+CYvi06LFkh9DLcSXCGylb
	 NSlV6eiQHIhqy/3bZdTB9Fsx5ASrzg0/uppxYhODZ8eYg4IqeNXWUonb9GdTRtXwA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=6cIZUph7uW6qlEbA3WUWgpfNYgg4g0boPl2DVIMhlic=;
	b=WKywHcWekea07ICkE9fh80KMxqK9q9UHHfMSUZUf1iIK6wmcVfkzMxDPJLch+Jmb/rDJ
	 KTKuJjWk25/SCiAoCvJg41KketngWddqwcoX5GihTSTODLuFKEBB75DQxE2jxpVor2VDg
	 inXT80UcC8ugxay4IDf3Wyw4a3TVrgylo4oPlJa8SNbF6vHBbLCOU0AF35HimOjJ5qn0e
	 0285n/RtXexs3/kjBzEBKB8OVfqyfOgYaTk88VTA1WAmaJcMHKYa0dg4a6Fnmo1XfR/5F
	 4qSa2KNaDU+KM07baPN4P5+XfKUP6BTBxPbSE/4iuaZL6Vgv2+kHTzVXEaUGfyeyjDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0kErcoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C91606A31C;
	Mon, 30 Nov 2026 06:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0kErcoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF3831F00896;
	Mon, 30 Nov 2026 06:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019958;
	bh=6cIZUph7uW6qlEbA3WUWgpfNYgg4g0boPl2DVIMhlic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V0kErcoaaeMn3s1AAVDQ7T0bctn8yEYfqTvH4jYvFpeA1qOp8QpHrmA5ycEty2nBS
	 t8JRPM/ZeRL+H8sAje38Q2Z40Cqw62XlO4JMqF7llkZ+cpbY9oCDC9K1z4Wo47JGv9
	 IPeyccCUvkipbIXEram/vGGWrwtPlhNiMqQMnYIdx2LLnKIbKG+OBO+r70B8sgPdlr
	 j+fLKV2QYf5mtLYqHaDwoDzBDbwZm1bdWEmHHvsWzWa3N8/OHufIU0bg9y+5PTQ1au
	 iZXGey/GDBvGmQU3cvT9BVUajioowdp6qcYckVZ2AagJ4D7guYBl458l/2oYBuccNG
	 5hmv5TZcSJ4nQ==
Message-ID: <sashiko-outbox-240470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/18] arm64: dts: ti: k3-j722s-evm: Add overlay for
 fusion application daughter board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yemike Abhilash Chandra" <y-abhilashchandra@ti.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261130061226.830617-11-y-abhilashchandra@ti.com>
References: <20261130061226.830617-1-y-abhilashchandra@ti.com>
 <20261130061226.830617-11-y-abhilashchandra@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:25:57 +0000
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
- [Medium] arm64: dts: ti: inconsistent deserializer labels in j722s
  fusion overlay
--

commit bce90df7d05655b0cd0f74d1229a3fc8bec91716
Author: Vaishnav Achath <vaishnav.a@ti.com>

arm64: dts: ti: k3-j722s-evm: Add overlay for fusion application daughter b=
oard

This commit adds a Devicetree overlay for the SVTronics Fusion (FPD-Link II=
I)
application daughter board on the J722S EVM.

> diff --git a/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso b/ar=
ch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso
> new file mode 100644
> index 0000000000000..05fb61eb19de6
> --- /dev/null
> +++ b/arch/arm64/boot/dts/ti/k3-j722s-evm-fpdlink-fusion.dtso
> @@ -0,0 +1,179 @@

[ ... ]

> +		deser@3d {
> +			compatible =3D "ti,ds90ub960-q1";
> +			reg =3D <0x3d>;
> +			clocks =3D <&clk_fusion_25mhz>;
> +			clock-names =3D "refclk";
> +			i2c-alias-pool =3D <0x4a 0x4b 0x4c 0x4d 0x4e 0x4f>;
> +
> +			ds90ub960_0_ports: ports {
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;

[ ... ]

> +			};
> +
> +			ds90ub960_0_links: links {
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +			};
> +		};
> +
> +		deser@36 {
> +			compatible =3D "ti,ds90ub960-q1";
> +			reg =3D <0x36>;
> +			clocks =3D <&clk_fusion_25mhz>;
> +			clock-names =3D "refclk";
> +			i2c-alias-pool =3D <0x5a 0x5b 0x5c 0x5d 0x5e 0x5f>;
> +
> +			ds90ub960_1_ports: ports {
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;

[ ... ]

> +			};
> +
> +			ds90ub960_1_links: links {
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +			};
> +		};

[Severity: Medium]
Should ds90ub960_0_ports, ds90ub960_0_links, ds90ub960_1_ports, and
ds90ub960_1_links be named deserializer_0_ports, deserializer_0_links,
deserializer_1_ports, and deserializer_1_links instead?

The other Fusion overlays (such as k3-j721e-evm-fusion.dtso,
k3-j721s2-evm-fusion.dtso, and k3-j721e-sk-fpdlink-fusion.dtso) export
the deserializer_*_ports and deserializer_*_links symbols, so shared
sensor overlays targeting those phandles will fail to apply on top of
this overlay.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130061226.8306=
17-1-y-abhilashchandra@ti.com?part=3D10
