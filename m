Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647303;
	b=Oy2QuuHcU/yyzrTLSOYwi1mrI9G1VO2Uim6CuO/uR0kwn2u+/qUd3rSRNsKj1vIH0ziD
	 5zSz4uaQnPFEDRMchNXiO8hRKYiT4qNq/fAtwVt8vzWefmIAkhYpl1kX9yeoubzs5FrTz
	 UybsPJiRaqadeMvl/jW6GnRq64rIL6IgKA1bBut1g2sAzBpWBolVRA9rkLuk3GcujnlCt
	 ZhraiYZOtozFwiWMbH7FayXQ4KX1jlmaI8I0FDsyTBgCZLkborOI00mxcq2EngS/9I9tC
	 v4X812PctRjD+FVG/gtinWxq2m1C4SXbbFvVS06LsPptVWpxXpFF9nunHE/6SEVRZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+XTn33VAgz2wB66oEViI8VwmTXO5fShA14NsRfSEn14=;
	b=Ua0gmaWbnj6p0bJZNwPIzehYD4OWW7En8PTu8dxmjtnFDAy8JmY73i6/aQkP7ozTRCxw
	 6YgAWdgfgPklXh+Njd2MMoslTfbxIwSpBzOrh8kS6ukGCklnNznbrXC3u+Vp5KNqNXa2b
	 oRbpcUgEZrJ8ZO0tbjhv1RrajQFIEi+BCOKEe6lsatzvKAIIjB0P6qdODjdQeSzQ59NBE
	 lqXw4IiuUrh4dJMvG+XgAEyro0qeKaEtCmY4YgD8zzES1tYnwrkiJwNCMkNQZTWZqG+ry
	 lf0ex4jyoyBdboJGjUugvyYQDWwdCvWKG+0xCkBjlkcLtv0CVNcZ3zhNC77CjX2hAYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgJGwwUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4C0606A68C;
	Wed, 30 Dec 2026 16:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgJGwwUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CC3E1F000E8;
	Wed, 30 Dec 2026 16:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647303;
	bh=+XTn33VAgz2wB66oEViI8VwmTXO5fShA14NsRfSEn14=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EgJGwwUCOO5gPUP2/sWwG/d6cfzAGpelfp/+ZCO26QYRgVMnlwZRGN5yKsBA67aGh
	 ltG6IJN82ktY+MIMb8eyGW/CQs/SHlzOxABdroj8oXMki0FAgzXIFQsIMBQaGgNBH1
	 XA4GIxK4sCCP0TA8qMEVn1r2SqtUFlSxcCeJI+cTeCvgHPzYdQcZeawM8jRsYo8vMn
	 xNScv+1JnMYNtS2JpdJRGXh0xJ7fecHERdS815QzmqCzK1dIIhkrU5hLAGG3RElTx3
	 j2GVA1VHalE7BoIQdLwcQ8gkreRW9IeddD06V5vlJYYD26KRu3kH9UEDFCqr9C7qnK
	 4TtN877bU7nnQ==
Date: Wed, 30 Dec 2026 08:15:02 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: wei.fang@oss.nxp.com
Cc: frank.li@nxp.com, shenwei.wang@nxp.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 wei.fang@nxp.com, imx@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: fec: clear staged TX descriptors on SG DMA
 mapping failure
Message-ID: <20261230081502.69523584@kernel.org>
In-Reply-To: <179792302353.3287.10537512240330137459@kernel.org>
References: <20261222070723.1173791-1-wei.fang@oss.nxp.com>
	<179792302353.3287.10537512240330137459@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 07:03:43 +0000 netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Wei Fang, please include the answer to this on all fixes.
One sentence is enough eg

Found by LLM, [not] triggered, tested on [platform].
