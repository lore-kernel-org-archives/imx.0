Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716102;
	b=CR77DW29G+WfUtTpDHhGBbQfTViR2ymFXqIHWAPwSa583+SIfvqh1TfHPzT6P5sc9P6I
	 LaB6VHlCRtUGM9DFFiLglTlp5VRUK9UMbBAK1+c15oTdwW8vxziRDyjIETQsR5fvWl7r/
	 +H3nvENL4TevMCtytM9nS1HBqk3Fhjsdx8b+F1RG4LeWzzcQ6xMxc28ge5qVHkqxPWTTb
	 As12JJLTAiVacw9l+nkHuV9jHIK9V1ttdLeejMG97oQ5JOlVUVQc9SniBzVY36Umq2ueP
	 2CpTFJ+In85JBCuTPTz5xfyRSwinZ9BO5XvoEoFRCv2WWhhrAoXHKZvttCn4S4CModg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WBQ9xLYPMk0SkLCQFCNNfpNQFMUvUhZotVJh0/0hWls=;
	b=xzWofIpDD8uJkcpl3pKsDiQTaNQWpyv/s/CVMVKFbYx0FCG6wBlk/RgdWeLMtcdYLvwo
	 XOnQkxjnESXX0n26cRSHch6C++GbahDjITOcG0ZhNNU//MjhxlIml5uC35hzpXUjQC+hR
	 UXdm9U3moMLmqlZb2yDJ6qo3JCVUCDS/nvtfq01u3X3Ea7q0TwgBay/IS3qebx5IHpGhq
	 WANatD4CSwU+d1pESL7Kb/OSY4vpPx6k8ksX/viqNkALiSJep1xUvnU8jkcRaxY1nyrKG
	 N8YONltaiQ/jPgEZPKaloB8bCfJAjfvfuhBCrD/+ulO0sVPIR2TetbEQhdJTRlyPTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoCvlSj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FB4606A32D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JoCvlSj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527761F0092B;
	Tue,  8 Dec 2026 07:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716102;
	bh=WBQ9xLYPMk0SkLCQFCNNfpNQFMUvUhZotVJh0/0hWls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JoCvlSj3ca3XSXsXE639jSv4TBGNoYo1Kw7y5JchXq9PgabZbcWddlVv6+BOKgt+s
	 qTpzCRfLC1h2WS8FHwj7Q21JzlUkFdAPGpNLuFVpruDNW6Sk0RgY+z/qyLwMhN1OrG
	 86g23WVmuBiqltcO8XWH0g9uwvcg8QDDezQAhngP8vJAYSYHLLI1oree4SKojI6xH9
	 R/vjqGCXW32THa85v2QdF2YEho1sL0PYchTcneqsLioXrx2fkkw6I4hOKCTXmvXoNv
	 K4a+dWxhAMJnHWZuFaejDk0AECrQYTALZbQ19Jrb+etH6cNGZA4U9UMMNGnXOaBQJt
	 kb0T8Q+ih0UUw==
Message-ID: <sashiko-outbox-255952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 net-next 14/14] net: enetc: convert the RSST to the
 generic NTMP entry helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: wei.fang@oss.nxp.com
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261207075107.1711731-15-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
 <20261207075107.1711731-15-wei.fang@oss.nxp.com>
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
- [Low] net: enetc: ntmp_rsst_update_entry() discards const qualifier
  from table
--

commit 5246702f9bed8daf6dc938060c63b1fb8a5d75f1
Author: Wei Fang <wei.fang@nxp.com>

net: enetc: convert the RSST to the generic NTMP entry helpers

This commit adds NTMP table ops for the RSS table (RSST) and converts
ntmp_rsst_update_entry() and ntmp_rsst_query_entry() to use the generic
ntmp_update_entry_by_id() and ntmp_query_entry_by_id() helpers.

> diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/et=
hernet/freescale/enetc/ntmp.c
> index 4e3aa41ae826e..5d8ad91782514 100644
> --- a/drivers/net/ethernet/freescale/enetc/ntmp.c
> +++ b/drivers/net/ethernet/freescale/enetc/ntmp.c

[ ... ]

> @@ -1003,82 +1044,27 @@ EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
>  int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
>  			   int count)
>  {

[ ... ]

> +	return ntmp_update_entry_by_id(user, NTMP_RSST_ID, 0, (void *)table,
> +				       NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU,
> +				       0);

[Severity: Low]
Does casting table to (void *) unnecessarily discard the const qualifier?
ntmp_update_entry_by_id() takes const void *entry, so this cast triggers
a -Wcast-qual warning (for example under make W=3D3) and can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207075107.1711=
731-1-wei.fang@oss.nxp.com?part=3D14
