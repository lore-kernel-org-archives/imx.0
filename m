Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300430;
	b=vywqD2E9gm/YkXOv5NAQijMUTNZrtSgMX9Da5aMCEreRAj5xJe4F4xvMQTNFxbuhk9e6
	 fSaCci5jim0kkEFGq0v69UV+lhrUrxpCyQlLUtuF1wlU+jEQXdEM20mMSPduoTexDDKpw
	 vO+M1VG+UiL1XI6ZxZU3ght0qTUT3h/2N/7FratVaMoIgM6AaXvXG0xh/VofhuBNUZCc+
	 DzXmdhi9p3XjZq3hQYtAQUmeznaqWM7PX3TVbP5SLgcHAZV6IU0EiY2INURhTTWVJqlk8
	 EFOdRl/HxwmBeufTPbld5vVWJulsEU4lRt73iSZQ4diP/n2dlYOd3cRTHygYAkuACWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
	b=x45+U1ZcO/wu8LvXCmYqSjHrk36PZmGm4LLOC/DtntQwqrQTah//h9ov4rMic6ErEi3q
	 YV6Y5HxJyo23dJzSWLEEMKuo+V5MCxJ77bhPya5qrKGuxmJRCykMWdtYjYuJvC2RiG1WP
	 35XmM6VxVgkfoJzfcwxztF2B+2Jl/N0+n4/5QsXrGY1pj/UcH/F3TXGebdSZAkTz8I2Lq
	 Ec4/Nwea9G3IObCVEdKvyapTgqlc4ReYPS6jguoiQW7pe6ymSh78S1JO8CJAnl1uylLtW
	 q2RZU7xLQyJtFBQxpm6ESXiVJYD4DKTI01UR1+bqmU/PmXQqj5v+AGeiwipAf3Ea+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/fkkzeD";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD7B606A31F
	for <imx@lists.linux.dev>; Tue, 15 Dec 2026 02:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/fkkzeD
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so86816a12.1
        for <imx@lists.linux.dev>; Mon, 14 Dec 2026 18:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300430; x=1797905230; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=N/fkkzeDwjmMehxonWZMMWVDL4XOKYyKdS21E53xuJJ65IiTB/5fYUsSB5S8Rk/Y7J
         rdoiTFCMdffvKnYLhb4KBSRsHdxuLZY/wNFAnfzU/ij4FwTxq8bNeY4HFDz7fLeoFVPz
         b/PVsXEzIdnHBqLWqnyfcztxYuuPxhjXmHF0wDf3xMtl6zrL4KF82s+HCmZxWNDufsyF
         RswQp4U79Soe5wqjGf19edm8Cxd/ib1VfXLfevFqb5RXlFck3//c44UCfTn92yo94bh0
         58G8TZLIia7100XyFA9ffyFKxjbXuI4TxVF6WuA9/DXtCj91eemRRd+n4C6ytkByss/q
         d0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300430; x=1797905230;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=QbpVxDzXl8lqOy3xrrUHinSFSUofmtw8oOoutQWmrsEexInfwKabWtfF3e0CaQ98jj
         V2b8EBilGbh0Khs2zI2hy/3b1Eq0YjRUA9duhiTYt+8PGvZk8YjUz9jFPIrAJJVGJVmy
         bIMJNRE9P74SH9cAZqHHLuAsyDGqdIvm6FWGhFK/+xhcTWFXD3Ga6P3KjGY1156gFyV5
         c4zcKRz69aucAphSeVtOx4AGJg+TwajdvY/z/ZNqj/Zj61qtw7TxMxpwOnIvDG26DKM0
         8CsYU7DwKt83r96N8rWIYW3cLISMjsmhzGyF5kPNRdPRi2A0FOEez1BqyikrB/e8pIQy
         CtEw==
X-Forwarded-Encrypted: i=1; AL+hErGaARJ3iutiQA7Xwn4PXOHrkWOWmO/8eya5ii1GZoO7ewkbJRMzHcEMtGN92POr1zlCI8Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uF0H8yMzbVPSs0QWq5BZ798qHyFVBiFdUfXLx+xVCG+4UUdzCuZ
	hbZVRnqaQdHFLRl/5h0xqPXBVTNPIJGTlwbq/guQPxNlAJJ0ueCc8tvL
X-Gm-Gg: AZFdTZeBcJVgjzejiXOTqvDlQtl5qKm+C9GDPdVVlzlYc2WlJAZDIdKMuYN6VBiFxq/
	CkljyXVFb1MC6vosJ86/y4pjiIPafBAcR1FrWTKX4Ofq5OdvVawfqeyrkMJA6pcGZ6acTvpGt6L
	CLNFy65NP0ouA7rbhU2DDJATEdOtGCPFI0KXywTC60Pp1Pe3/Hf00/FNgQDG0l23GQkFDvgo+Qj
	qUFkfK3ZW5cKiYmbMBgv37mcxx0rkshK/+cpm2PLeb9swIElM3uGsWxtIm/NvlbrANUgPxA+G5m
	nbWwkCKUqaw5MKvrJm6e1xW9gAOOlkW3q+mkG5FlDU7+zygg2a7qO7TTPXvdZdSj7RhqvbPnZR7
	wAQMqoXNHnMT6m6i6YtmOQlznonGsXJIPjhtwCvUb+ejgQitApWpc5wQgTjec8/V/90a5QgEIEx
	EnL3dIiXLmK4G600/1UbNp6N1+/wSsPxADth6QUZu+kHuLlhTUfrCePx0ZckOC5OQh7AuL8HL8C
	VvkJwADzckPiGLJIM/GsHNHxtk1n3kqsXOGC2xn2cd6Sf2PZsH0oix3HjF/u/wB+LCtYYU/qxni
	FZFdRw3sI1bsEXhCY3EBgfkaOvq7MKOygIJpYs4kkYkuK4/JL1jw5Kl08XjUtGdD+njeYwCkkg/
	uu8RKYuxlh7V2p6ty69/TxN0=
X-Received: by 2002:a17:902:d541:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f5045b4b69mr5423205ad.40.1797300429569;
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, sashiko-bot@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:04 +0800
Message-ID: <179730042421.1585171.5109860646130177797@gmail.com>
In-Reply-To: <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org> <179705635064.412186.6531354615323492317@gmail.com> <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 07:05:48AM +0000, Wei Fang wrote:
> I think this is a false positive, the stop mode is related to WOL, it does
> not mean the registers cannot be accessed. You can refer to the patch
> where stop mode was first introduced. In that initial patch, you could
> see that some register access operations still occurred even after stop
> mode was set.
>
> https://github.com/nxp-imx/linux-imx/commit/70f96bd563cdbf0b7df2d6a5eb4c9fe0006c1bf2#diff-56c5e1f258ad907c2a262432b95e74f7c8d0dfa4dfac1e2d29f6312ec8434d6aR1232

Thanks for checking and for the commit pointer.  I'll keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) and leave
fec_suspend() unchanged.

> I don't think it will cause a timeout; otherwise, it would be a hardware
> issue. Normally, updating the registers only takes a few cycles. See the
> description for TMODE field:
>
> Updating the Timer Mode field takes a few cycles to register because it
> is synchronized to the 1588 clock. The version of Timer Mode returned
> on a read is from the 1588 clock domain. When changing Timer Mode,
> always disable the channel and read this register to verify the channel
> is disabled first.
>
> We don't need to introduce dead code that will not happen in order to
> avoid Sashiko reporting some issues. You just need to respond to
> Sashiko's comments reasonably.

Makes sense.  I'll follow the existing TCSR readback conventions and the
TMODE synchronization requirements.

> Please wait patiently for netdev sashiko's review results before sending out
> a new version.
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210060936.3482778-1-shunsheng1218%40gmail.com

The netdev Sashiko report has now arrived as well
(<179723042794.3136.11401010496797351553@kernel.org>).  For v4 I'll add
the missing stable tag on patch 1/3, and I'm currently evaluating
dropping the fep->ptp_clock = NULL store while adjusting the PEROUT and
perout_timer cleanup in fec_ptp_stop() so all teardown paths are
verified before reposting.

Thanks,
Yaohan
