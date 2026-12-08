Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716102;
	b=zwsCYrKD9Gb19mXpErYSQmhQsJQDnxt221AsU4sQeRNWB4LFbj2gjuLCg6KKMFJLTTvA
	 i8BXT1gusNj5ShmY301qj5KJYyrOCb4qKVH3ZabxY3Z7ohc1yU3nWnpnYHaW1r9mCoZo6
	 jQOmttFLNKRvifQ8gH0+iq/marEZsRRRTNdHqgMeT/MJlA4cSlIyxkwGz/4OiK2Uk1Gz2
	 uEjfpTX2XsM6G99ubRLTunaphcS2btnNduEBdAd63z0q5RkFO1UDDISUxS1ub2LBxPoZg
	 oqwOieE4biqF2FwatqScwWlGFxlcA0SbcLWKCCv7mL4ALfVeTyWNNuYRvX3h/uuzl2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yNU6wT/CI7qRVldB4Q0Fn78SRLN2lnq+FHLDnP9pQkg=;
	b=giVxo23tursZTO9uHZk1h8aF02JVOvwDyHdQxlCvaBpz2jMa1+1ZysN3MFNWqZmRaSp3
	 cjG0/HBlFH0iExp3mudSupF1rmSTwaYyRHoMcGIaV+l+Mbpf8eFNUVaaLz0WN5nwbDmWI
	 kxpL6t/4N870LorYlIl7TXywlCetvXiBVRmXrCMe+pub6u84c3GJ6Xuu25NbkphLWn/EK
	 /c2m0x+u79H57LbFwjHxwmVJPfqLAxnGM+L2GdyQtuUqE00yLk4U3yfoElAQX+nxsE2yC
	 1S1st8MeAfrn6LsRPq4ch1G4AgdAIiYmpkG6qz+T8z22CNaEEdGE9qdXyjKQk9T2RAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K3lnx/C5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0147F606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3lnx/C5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54F91F0092B;
	Tue,  8 Dec 2026 07:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716101;
	bh=yNU6wT/CI7qRVldB4Q0Fn78SRLN2lnq+FHLDnP9pQkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K3lnx/C54vOrF5UCe/syyUYE74KK4TYcbqFjPtwpPaxQ901AJelDyPvB0HuGvPQ8q
	 aHzq1FSQGVdWKzrM5hkO0IJHjMWLKHM71/mJUdpIQ3AHeuhpySJLPVmx8RRQd5ZV5l
	 b6FoyW7dAhqsFMBI77kF+dC1YPkEL9Yp/Y/qOCniDXGZ5VlwYLmA6N+FIhoYNPUcRR
	 bTGSLHIl1ii0rE3GqEqkPjoMO3JGYKppyCR4vXi9OK4tgIx6rZ4Lb/Ix+LQKgGOKWn
	 T3IgZsD55hJRXnF2fzwJ9jZAxIxesiX3n4fx6D15U6986sThG3GMnVy7FAYVnz4Hv1
	 NVTbXBNtx7T4A==
Message-ID: <sashiko-outbox-255949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 net-next 11/14] net: enetc: add a generic helper to
 update an NTMP entry by entry ID
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207075107.1711731-12-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
 <20261207075107.1711731-12-wei.fang@oss.nxp.com>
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
Date: Tue, 08 Dec 2026 07:48:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: enetc: ntmp_update_entry_by_id() duplicates
  ntmp_add_entry_by_id()
--

commit 494511560957e2f8ff30ab02b3a65dc29304612d
Author: Wei Fang <wei.fang@nxp.com>

net: enetc: add a generic helper to update an NTMP entry by entry ID

This commit introduces a generic ntmp_update_entry_by_id() helper for
updating NTMP table entries by entry ID and converts the FDBT, ETT, and
BPT update functions to use it.

> diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/et=
hernet/freescale/enetc/ntmp.c
> index 90735fda8f048..adae3bec98cb0 100644
> --- a/drivers/net/ethernet/freescale/enetc/ntmp.c
> +++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
> @@ -710,6 +710,61 @@ static int ntmp_add_entry_by_id(struct ntmp_user *us=
er, int tbl_id,
>  	return err;
>  }
> =20
[ ... ]
> +static int ntmp_update_entry_by_id(struct ntmp_user *user, int tbl_id,
> +				   u32 entry_id, const void *entry,
> +				   u16 ua, u32 resp_len)
> +{
> +	u8 version =3D user->tbl_ver[tbl_id];
> +	const struct ntmp_tbl_ops *ops;
> +	struct netc_swcbd swcbd;
> +	struct netc_cbdr *cbdr;
> +	union netc_cbd cbd;
> +	void *buf;
> +	u32 len;
> +	int err;
> +
> +	ops =3D ntmp_table_ops(tbl_id, version);
> +	if (!ops)
> +		return -EOPNOTSUPP;
> +
> +	swcbd.size =3D max(ops->req_ua_len, resp_len);
> +	err =3D ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
> +	if (err)
> +		return err;
> +
> +	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
> +	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
> +
> +	len =3D NTMP_LEN(ops->req_ua_len, resp_len);
> +	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id,
> +			      NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
> +
> +	ntmp_select_and_lock_cbdr(user, &cbdr);
> +	err =3D netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
> +	if (err)
> +		dev_err(user->dev,
> +			"Failed to update %s entry 0x%x, err: %pe\n",
> +			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
> +	ntmp_unlock_cbdr(cbdr);
> +
> +	return err;
> +}

[Severity: Low]
Can ntmp_add_entry_by_id() and ntmp_update_entry_by_id() share a common
internal helper?

Both functions run the same ops lookup, DMA allocation, entry packing,
and CBDR submission, differing only in the command opcode (NTMP_CMD_ADD
vs NTMP_CMD_UPDATE), resp_len (0 vs resp_len), and the dev_err() verb.

Factoring the shared body into an internal helper parameterized by
command and resp_len would remove the duplication and keep both paths
in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207075107.1711=
731-1-wei.fang@oss.nxp.com?part=3D11
