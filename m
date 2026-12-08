Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764604;
	b=tGo5j+KFfZ6QWvV4athokrBe4ecEyt6uEYGe3sHRawsBzSC/oDdDd/6DYyAAolaZOFRQ
	 nsX10jnNGEC/8iOnioU0XGxpz4CKtstvG6wHwB50CnFMdJyfP9/EWcfSJPYSBpMHjfSKB
	 Nnbzc5qT0BALiFCCqX3sVkiLzxuwiViiRLZz/q6ckE/ZJCFaj7hUJZ/4bkx78gDtVuG0/
	 wYHIp4J6YYX+NeIO9dAx3pbyFwtugdHfcdzXHppcUcKWXgCbuLZ8gPvPd6X9dDchMslPD
	 WKCb+GyUQPoD4lx3lust42dLbK+XcKmv4imfWB4jH2Qr6nn+IgO/aT6rv5A4clhFqaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764604;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Organization:Content-Type:
	 User-Agent:MIME-Version;
	bh=a86Agmos2yl6tQVQFGCjp/8TeL/74SBK6rSOJI7mh4E=;
	b=3erPUiwwQYutEvKMAQizO9/ImpExdPcrXO7jmDvOG5lPI8nLuUUYKCCKB1B/OJy1thi8
	 qDm9Z28ZXiGaBWeGrIGrpx0DpqbeEB6Yk1lHnZvFu7v8bzZ9xZh3nSv4zqMgqWrKAB9tJ
	 avR2aB4bJjbo6eKsR7+7CiIXcbGMMW7uWCssylP2j0gIMUmZzUgA0ofTS1SMcuvOKpI39
	 LVMAmdFQww9ym5Jx2DibdRqU3IDS5JGslZgQVfoB9MZH+GyHkt5z4CXeEJxPg+o2Zp4LM
	 7HhxCNG/2+UzjPQebgUR4pd4tLQYhmR783EGiN2Egdhfv9lUDmZzXKy1OLKcKIM/sEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H4q2723a;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A25606A334
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 21:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A25606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=H4q2723a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764601;
	bh=a86Agmos2yl6tQVQFGCjp/8TeL/74SBK6rSOJI7mh4E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=H4q2723aDwygt+E8MWO5DBv62mxKvkf0TS9Agfsi+oZoS41qJvPiw8Nwo0ZBTMsAC
	 t4EWalN6nUE8MUnzvzSuT8te+kJO6veKAA69oZoL62WTNTqVgO6MqQICwXECKoDUDK
	 /fSODEd5DCZ3x0BgpMIatMJpK+c7pXGRnnpqWrr4+AdUb2WDHdR6WJnn69XAzukT2B
	 GczkjpncqVFJQO4NT9WaybNYieQdxR+9N44vNGRJTetETtK6ONIzYtOFvBBrOoGM5G
	 Hu+x7rT+1NT+N7hGLaqC1AHJTfgb+bwbeKa4ElT3a9OCorLfGaEZ6QYZtUTHhjMHwk
	 NBvUzzcIRYjzg==
Received: from [100.64.0.214] (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B689117E0035;
	Tue, 08 Dec 2026 22:16:39 +0100 (CET)
Message-ID: <5d341fa23b85b653efff853f2d241285cfa2f86d.camel@collabora.com>
Subject: Re: [PATCH v1 1/4] media: verisilicon: g1: rework VP8 codec
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Frank Li <Frank.li@oss.nxp.com>, Benjamin Gaignard
	 <benjamin.gaignard@collabora.com>
Cc: p.zabel@pengutronix.de, mchehab@kernel.org, Frank.Li@nxp.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kernel@collaboar.com
Date: Tue, 08 Dec 2026 16:16:37 -0500
In-Reply-To: <axhjzQESlCqvTVr-@SMW015318>
References: <20261208165810.58657-1-benjamin.gaignard@collabora.com>
	 <20261208165810.58657-2-benjamin.gaignard@collabora.com>
	 <axhjzQESlCqvTVr-@SMW015318>
Autocrypt: addr=nicolas.dufresne@collabora.com; prefer-encrypt=mutual;
 keydata=mDMEaCN2ixYJKwYBBAHaRw8BAQdAM0EHepTful3JOIzcPv6ekHOenE1u0vDG1gdHFrChD
 /e0J05pY29sYXMgRHVmcmVzbmUgPG5pY29sYXNAbmR1ZnJlc25lLmNhPoicBBMWCgBEAhsDBQsJCA
 cCAiICBhUKCQgLAgQWAgMBAh4HAheABQkJZfd1FiEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrjo
 CGQEACgkQ2UGUUSlgcvQlQwD/RjpU1SZYcKG6pnfnQ8ivgtTkGDRUJ8gP3fK7+XUjRNIA/iXfhXMN
 abIWxO2oCXKf3TdD7aQ4070KO6zSxIcxgNQFtDFOaWNvbGFzIER1ZnJlc25lIDxuaWNvbGFzLmR1Z
 nJlc25lQGNvbGxhYm9yYS5jb20+iJkEExYKAEECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4
 AWIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaCyyxgUJCWX3dQAKCRDZQZRRKWBy9ARJAP96pFmLffZ
 smBUpkyVBfFAf+zq6BJt769R0al3kHvUKdgD9G7KAHuioxD2v6SX7idpIazjzx8b8rfzwTWyOQWHC
 AAS0LU5pY29sYXMgRHVmcmVzbmUgPG5pY29sYXMuZHVmcmVzbmVAZ21haWwuY29tPoiZBBMWCgBBF
 iEE7w1SgRXEw8IaBG8S2UGUUSlgcvQFAmibrGYCGwMFCQll93UFCwkIBwICIgIGFQoJCAsCBBYCAw
 ECHgcCF4AACgkQ2UGUUSlgcvRObgD/YnQjfi4+L8f4fI7p1pPMTwRTcaRdy6aqkKEmKsCArzQBAK8
 bRLv9QjuqsE6oQZra/RB4widZPvphs78H0P6NmpIJ
Organization: Collabora Canada
Content-Type: multipart/signed; micalg="pgp-sha512";
	protocol="application/pgp-signature"; boundary="=-TQe7KWdvkX5fYb+4ztJt"
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

--=-TQe7KWdvkX5fYb+4ztJt
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mardi 08 d=C3=A9cembre 2026 =C3=A0 14:08 -0600, Frank Li a =C3=A9crit=C2=
=A0:
> On Tue, Dec 08, 2026 at 05:58:07PM +0100, Benjamin Gaignard wrote:
> > The codecs implemented for G1 hardware do not use the `hantro_reg`
> > structure to describe registers bitflieds, unlike the codecs
> > developed later for G2.
>=20
> And empty line between paragraph
>=20
> > This patch changes how hardware bitfields are described to unify
> > the coding style across the Verisilicon driver.
> > It also introduces a new way of programming the hardware: all values
> > are first written to memory and then copied to the hardware in a
> > single operation.
>=20
> Are you sure that tolerate difference write order to register?

The ip only tolerate raster order for the register writing, this has been a
common source of bug, similar to skipping a register, even if not useful
for the specific codec used in the current operation.

>=20
> > This new approach will be used in the next generation of hardware
> > to improve performance.
>=20
> why? I suppose should be similar if use writel_relaxed().

I guess we don't know what we are doing, and the doc says use that only if
you know what you are doing. But to be fair, for codec we really want to go
the shadow buffer direction as it open up bunch of optimization, including
programming the register in ram ahead of the completion IRQ.

Nicolas

>=20
> Frank
>=20
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

--=-TQe7KWdvkX5fYb+4ztJt
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTvDVKBFcTDwhoEbxLZQZRRKWBy9AUCaxhztQAKCRDZQZRRKWBy
9Ce/AP47i7+4b6wY1KaBkkN7d6I06AZBUTP3Z0T7n5nKgcNajgEAwNatqhUyj2YX
+EVIgiugqQWeQ29SyFw8SrzpFK0Y4wE=
=sReH
-----END PGP SIGNATURE-----

--=-TQe7KWdvkX5fYb+4ztJt--
