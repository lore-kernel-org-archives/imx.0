Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765165;
	b=rKjje7sFtWoYXI1jCe/+Mqw/eFwoXzWXWImxaJST/E0XTPu/nbS8LGu3dDL6EiRlyYSq
	 ObbmNeGI8H7xfzP+59E8vmKvttoueGxiAQculDVxxQ1+DuvMRbexMWddGf4eqQEgNZh4X
	 i9bVD2pFSgv25jD+dNuVg3Rwhk8quH6f+bcnGcy54R4U7UGiH+LIDChHsOc5OAZgeNNFN
	 ygntkJ6WfODKnSZ0o5mdbIndjnwYtod7RZjU8yVzePyV8WpzwTJLRWIvVXuBhbTXZo0/R
	 tm4iWuQb3Xomy1PRD+Is7IqpVv2IYkTVw78TLLm/fId2o3yLzLTWsNBH4k3i9YVeXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2dqScLhwxJecQ36Py7/3F7UqNzfSZLN4OAEB6nfUAEw=;
	b=m3wjdcwiY2+V2XMXbfbZZ+7VWI5mBU4ycP+J19vettazYn6aSQhv6s80nvns8bSXlFda
	 YPQQvynWhGD0jGUqX6VKBMIaiKAy4P3YseCnuSQhPuK2tne64fk/TecG2UlDGNyU0uWVj
	 lJIQKYYhGPmCrTSi7WZLO0jLLAWbI9bC4gkeV/v4x7guk2etfmtwlcUUt2DlK/3Oujvh6
	 e9pQGayY5a7+jlsommdkgM/69oi10ZZD8P+S+5TaDle+0sXIIxGw9c/DOXVpsFXb29Z3l
	 IHdV03pfpzm5WSK1jQG+LjsoEc1xg+74+HciRu4l2fNVdkuZ+zAJ7CaXICSkJ8EBhCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/Ib0+TE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E2E606A31A;
	Sun, 20 Dec 2026 11:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/Ib0+TE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5870A1F000D9;
	Sun, 20 Dec 2026 11:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765164;
	bh=2dqScLhwxJecQ36Py7/3F7UqNzfSZLN4OAEB6nfUAEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T/Ib0+TE9iaVZdw21lLFN/gT89SBOTFiv5afv3xr89/e7ruXN1+S6ULPeMNdMbWzI
	 /V+hrG9B0XqGab9Me/2aY+NFiSouwi3Egmtndu5VT8QLftNJMRegHKs1S1Ynid2A39
	 623/YdcGo1nFPLgffSM5dNaW3ytOtyurIE/XV6rbkoza5afncw70WqIkKPtCr53+V0
	 WGPFpd6npPglnSE+oHqW2mKeYEqqJ5WK2k59xzkKMpBEzL0nxnjt/5kYqcyCrr6Tk6
	 iW8hMG0DXQVJZ4w1wYHTktrlm+4JcmJtJGRh8OpXWkeZ1yGybzD/rJ31z55Qc5PJJy
	 /nAMVk0ofDmkg==
Message-ID: <sashiko-outbox-280289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: simple-card-utils: honour the port number of a
 single endpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Ghetu" <stefan.ghetu@nxp.com>, linux-sound@vger.kernel.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220105958.308603-1-stefan.ghetu@nxp.com>
References: <20261220105958.308603-1-stefan.ghetu@nxp.com>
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
Date: Sun, 20 Dec 2026 11:12:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ASoC: graph_util_parse_dai() stale is_single_link wipes
  non-zero CPU DAI name
- [Low] ASoC: graph_util_parse_dai() wraps negative graph_get_dai_id()
  into args[0]
--

commit 952d088b0e3ca3dfa885c374fcf29a6130b45cde
Author: Stefan Ghetu <stefan.ghetu@nxp.com>

ASoC: simple-card-utils: honour the port number of a single endpoint

This commit updates graph_util_parse_dai() to set args.args_count to 1
when graph_get_dai_id() returns a non-zero value, even if the node has
only a single endpoint.

> diff --git a/sound/soc/generic/simple-card-utils.c b/sound/soc/generic/si=
mple-card-utils.c
> index 2316ab3e79f18..641e4bc009fbc 100644
> --- a/sound/soc/generic/simple-card-utils.c
> +++ b/sound/soc/generic/simple-card-utils.c
> @@ -1150,7 +1150,8 @@ int graph_util_parse_dai(struct simple_util_priv *p=
riv, struct device_node *ep,
>  		/* Get dai->name */
>  		args.np		=3D node;
>  		args.args[0]	=3D graph_get_dai_id(ep);
> -		args.args_count	=3D (of_graph_get_endpoint_count(node) > 1);
> +		/* a non-zero port/endpoint number selects a DAI even if it is the onl=
y endpoint */
> +		args.args_count	=3D (of_graph_get_endpoint_count(node) > 1) || args.ar=
gs[0] > 0;
> =20
>  		ret =3D snd_soc_get_dlc(&args, &resolved_dlc);
>  		if (ret < 0)

[Severity: High]
Does *is_single_link at the end of graph_util_parse_dai() still need to be
updated so single-endpoint CPU links don't lose the resolved DAI name?

sound/soc/generic/simple-card-utils.c:graph_util_parse_dai() {
	...
	if (is_single_link)
		*is_single_link =3D of_graph_get_endpoint_count(node) =3D=3D 1;
	...
}

Because *is_single_link remains 1 for a single-endpoint node even when
args.args_count was set to 1, CPU-side callers (graph_dai_link_of(),
graph_dai_link_of_dpcm(), and __graph_parse_node()) pass is_single_links
as true to simple_util_canonicalize_cpu(), which clears cpus->dai_name
back to NULL.

When snd_soc_add_pcm_runtime() -> snd_soc_find_dai() binds the link, both
dai_args and dai_name are NULL, so snd_soc_dai_matches_dlc() still picks
DAI 0 (for example, sai-tx-rx on i.MX9 MQS, or sai1 on i.MX8MP SOF where
stream_name was formatted before cpus->dai_name was cleared).

Deriving *is_single_link from !args.args_count, matching simple_parse_dai()
in simple-card.c, would preserve cpus->dai_name when a non-zero DAI id is
selected.

[Severity: Low]
Can a negative error from graph_get_dai_id() wrap in args.args[0] and
trigger the new args.args[0] > 0 check?

graph_get_dai_id() returns signed int (such as -ENODEV or an error from
snd_soc_get_dai_id()), while args.args[0] is uint32_t.  A negative error
wraps to a large positive value, so args.args[0] > 0 evaluates true and
snd_soc_get_dlc() turns it into -EINVAL instead of preserving the error.

Storing the graph_get_dai_id() result in a signed int and bailing out on
negative values would avoid the wrap and keep the original errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220105958.3086=
03-1-stefan.ghetu@nxp.com?part=3D1
