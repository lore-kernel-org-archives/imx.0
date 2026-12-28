Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486385;
	b=Kbq0LFnZ0OBLyYYzOfZ+FUY7SoOhJBSooiZhOVUbZf59sNsx9aOAFBrS/yIX9booDDXP
	 iGJS/M4lc3bvdDMYkAAQ+jWHGwJlvSSx6Zxv+dRJe5ApjmmsXiCUm0hGwsc3f2C3K20SX
	 ZShDqv7Yl8OXFmZ4NXFChp0/bu5No8E7YcUIns1lxc103F8eR1ZKvgmEbx/ggJDCeUz+E
	 TMnF5RdaU7OclbP5cx+ECz8lKPDJeiOyhIQZZVnVRGKUrjnyO5cyVZ84DI5UMC+IIphNE
	 18OayEFA6V7fyxIcozxtXIPgG14Ibp+4XBiVr0DYuEg4CaAbnZL3FZABiuVazvzHvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IXkbHsmAqxlnKNY/Jas/Fo2pe/4EJ1Q/BFBw+LV449Y=;
	b=WX1OyBuNZgpy3T9dKZazwZb28/uT1u0AYjy8qJZ7MiL2d5iYwk8eH/oqLYHtlG+Fve8P
	 kuNdPvI19dcksf9wcIzsMPpWkJ/TZJZFhdwEdfi4ZZyk1bw4E797jt+QvIZ0+2NfbIUGF
	 z1gu94Q0HB9K3hUYy/QAXUbWnwGoo3GgkRV75y9oOUaIfPx9LwyXtdNYEyaNQejTLf2Fg
	 Aped92iLzgcb/6LUI06ytDPCQWG/5Zn9Lqv2i1GVFP+SG8dWdjMiCM7N3cEtqTr5+N2YY
	 JKPK9ueBFFMjHlnc/7I7d4TZf5AEYbh3To+uGa3sKYoSq3YhXoHcityraUobikbPW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjpXVFTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9153606A31F;
	Mon, 28 Dec 2026 19:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjpXVFTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1351F000DA;
	Mon, 28 Dec 2026 19:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486385;
	bh=IXkbHsmAqxlnKNY/Jas/Fo2pe/4EJ1Q/BFBw+LV449Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cjpXVFTqnQSRLEBPAINSnJzkVZKR8fcqMBgzV0ByxGPZL+aYFdODlT2ICbVgTYLC4
	 3I7b0eY1pGLaOONl991ISm/XeoEg1aQbMm+JwWpva+Qams3rvSrKbEKlTXlguPsrTy
	 vb4sxqnp6vxuvBrj4p2PBtnGIp+iOSBfkuQFDF04+FVeE+EMjGhhk3AN9leggSpBde
	 /xojKD+jeYzxvG/UKcqQS7Vcl2qS45TfZf6m45wshGEPy7qGFEt7n74TW3xyXa3LMH
	 GPiQtU4uOtvtDaZBj0bg2kp6WOTetWNaG0Z/ki/RnkvIsaRS/O84MKtY6f1pfbQEAE
	 vtJ5qfbqmyUFw==
Message-ID: <sashiko-outbox-290778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: imx95-19x19-evk-sof: disable the CM7
 remoteproc
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?yJh0ZWZhbiBHaGXIm3U=?= <stefan.ghetu@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261228192246.25921-1-stefan.ghetu@nxp.com>
References: <20261228192246.25921-1-stefan.ghetu@nxp.com>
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
Date: Mon, 28 Dec 2026 19:33:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: imx95-19x19-evk-sof: CM7 reserved-memory nodes
  left enabled
--

commit e7aa1a42caff0d512124c953a902a07297d7502b
Author: =C8=98tefan Ghe=C8=9Bu <stefan.ghetu@nxp.com>

arm64: dts: imx95-19x19-evk-sof: disable the CM7 remoteproc

This commit disables the inherited remoteproc-cm7 node in
imx95-19x19-evk-sof.dts so that it does not claim the Cortex-M7 memory
used by SOF.

> diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts b/arch=
/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
> index 264703f6eef64..f82be89631fb8 100644
> --- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
> +++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
> @@ -48,6 +48,11 @@ sof-sound {
>  			  "IN1R", "Headset Mic";
>  	};
> =20
> +	/* the CM7 and its memory are used by SOF */
> +	remoteproc-cm7 {
> +		status =3D "disabled";
> +	};
> +
>  	sound-wm8962 {
>  		status =3D "disabled";
>  	};

[Severity: Medium]
Should the seven CM7 reserved-memory nodes inherited from
imx95-19x19-evk.dts also be disabled?

fdt_scan_reserved_mem() reserves every available /reserved-memory child
at boot without checking whether remoteproc-cm7 is enabled.

Leaving m7_reserved (0x80000000-0x80ffffff, no-map) active overlaps
sof_cpu's SRAM range (0x80000000-0x860fffff).  When
request_standard_resources() adds that smaller non-busy reserved region,
__request_region_locked() descends into it and fails with -EBUSY.

In addition, the six unused vdev* and rsc_table no-map nodes permanently
carve out 1156 KiB of System RAM at 0x88000000-0x88220fff for a disabled
remoteproc.

Setting status =3D "disabled" on &m7_reserved, &vdev0vring0, &vdev0vring1,
&vdev1vring0, &vdev1vring1, &vdev0buffer, and &rsc_table keeps the
phandle references in remoteproc-cm7 valid while causing
fdt_scan_reserved_mem() to skip them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228192246.2592=
1-1-stefan.ghetu@nxp.com?part=3D1
