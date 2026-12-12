Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056359;
	b=ay44ayE/BARW7IMpUui9WxYFdVMaj/kz5oQtQs3H8SyMGl4igq9AwoWVNYWQARH8cvDo
	 2NzBHkhwy9m9dXyfKa96kbgub3KL68tAHf+Gp21CHwfEyw+hy+sqNKxjuwZkHQffP9Jz+
	 13gjYv9qZTzZkbobP5Vjjk/TTPqAGmahF6yana9i2EJaTZQLWkfentMWDsgdFX21dBvkz
	 b49H1eTQyR8oRhGmHbkY10LLdDUstgOS3zbNb124HSQV5WaRlCmosVfvNgNJurC3FTlz4
	 sSmTEJZAzcR2skWCq6vpwW/PosWVOnhCylalOy3IFfn3FD4UFrxQtrchyyHndxLWrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
	b=hCkxLO+1qL8s9lCZ1iu7TjL/0iOFtfVnZXyL3Jm1kaBfP2Y7HXzkkmvu65hJIbKwfnt/
	 W+z/m2AhQpeZx/oDBPG3ndEMUZgyDQOrKsxhR7drZPQMZoG1XumAsB+UECjLeuzbzTzsw
	 q06gDQAIyk4bnrhXLGsvuTXz/Rs9nv+p6Yt0KqKwqfqviUtndlNASLENp3hg+F0ALjHJl
	 EvX7RGY4njh4V+nQ6eaZyLESGwPYineJqIHy5apTT8pTV78MpjnBwc3PyY0BTsFt/3l6x
	 a+bykJo7vHIr0RAu00R5bDwCGq/XiE276KDESjZyhRhquJoJGn8Z2cBIC043QEAFpMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EB9s4LXF;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC813606A31A
	for <imx@lists.linux.dev>; Sat, 12 Dec 2026 06:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC813606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EB9s4LXF
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b877050391so896376a91.0
        for <imx@lists.linux.dev>; Fri, 11 Dec 2026 22:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797056358; x=1797661158; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=EB9s4LXFBlo3DTRNoLYs5VSovronA43+Yr6F8GbzBaUsKIJDt4aQQ0Wsf1obgo/2EO
         oxzixf17EWc15YuQaCuzC1vDKBE01raEfNkZV1KfCXEK9A+UyUGBVuoUP/Iii/LRWUyC
         QIU0ZSdYPYrre6L+p7sIWn8J035N1KZX1YZJDW/q47+YE/pO7u76zuyGyDE7ZlqzZJ5G
         tmC6m8t/DZ+RwRpxrrucin8ubmWqM6xqwg9rIDVepTVBWaECjPUBvGB1to0HXJr+3Cyo
         8DvyCmQ1if/1Lnm9+9A2MLmvnstucTFxB39b6tiiTp32GWmxA8zVOqIN+O3Gw4+pD6MP
         mXFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797056358; x=1797661158;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jOqUtNZIATDIPJwea9FmCTuJQtz+xlGhL/IGYEstzs=;
        b=B31/pvEZY8sPZ29w0ve+uex7Cn5oD24JGZLknrgrZNcnT+ymoIxSAf88ydOUNTlEZX
         udtCdGOEetaynd53ThNmY+WXpkZsfMpcK4qqQ+uo6zClL1GdLBI5JpydSqXb3SwTcQw1
         R2p2HsWsqqS/XTpeIdzuSMSCuOHcn1KAGigugbmZ7+pUnldTVNb6f7EtnD7k+1Rs87Ol
         6WuVcB6g/coJlPjTAG3yZ6rxdcrqDhDgAkFfoulGQbG7afHZB+8zPuOzAHPXh7YwGlQL
         0CO9MSIxXl4sScPa8xWZusyaVi5ZicLOhX8K1mXNu7H7S+2CjeXwg+hKl7FoqHwuAhY0
         MQYw==
X-Forwarded-Encrypted: i=1; AL+hErGw4+fUctj6i0ZhXjakt6GCNr15BZeWEb881ha5dbAgz8OizRKchZud2mRDFvc/CgNDhHo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYyVywbfMo/ctCI4TfldcTYPPE5BzwWo7x+7XqlgYhYUSHiRrF
	99Jo8XqvtB7QL9pdtaRC/OhDhz6ZqXUyfoCJPUCEgd67lP/d5TdzC5F5
X-Gm-Gg: AZFdTZdaOensWf/Fui/d52iLYJ+4er7QVe3jrR3slV6Lk8+/Xm2b/RnawtgEFYR4Y0g
	UlDfLhBTieENp8PzSSjlIxNyxm0T1Tp1ZIbNaCzcfqSutbV5bKfTp5Azwn57iGeEpqAnYtr+rGj
	t9agVAGDaAidwrdhkTOtj0o0h6kPcRhV4RBLD3lBNJc9CQfsU7A/fJVJ/98Vp3I+NyDMqbZbUjz
	OOxau2JIg+uc3wuHM4um3Sh0oL0/DtrwfMO9Kt7TBSzqo/k+Ro5EiNbIMoKjz58yoShXsXVp3Ex
	eiuaXirElDa5iUHxp9AkKlXJ00rY3jASTc1lyVXbNMqG/nWcSNqi65QCDYV+4vxeVtzO/+gx8R6
	t2W7ufbmxQkK5SujFZQix2C6wHyeZxk8jTeumAYT7nB0+ZHT1OU5A7TP+SIOUhF3HQvlfstSeKn
	AiPAJ5yZyHvDGN1/y+ddJbsQdLDIt2hp1z3Fa/L1WuMW6DRWl+iTTn0UpHN4KUrZg7jb3XNTrqY
	skMx2N7tKqXFXntrvD5wFR+ZjiHVS1/X5oHV8p2lJ1Ngqv4tm1F82ZyUeqcQnAGcDzQOOScPLcu
	om+mw9IQUdrGvr15Q5E6iaMqt5EGNSB1SN76/44llnPusrbpu4KcnWOnuWrq0Wqv2749CyEYU4e
	v/gz3QbmtzubcX1HHxdfIxJELV+vIVXVDYURrOictVZyy/w==
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr608656a91.9.1797056358109;
        Fri, 11 Dec 2026 22:19:18 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa10sm6727860a91.10.2026.12.11.22.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:19:17 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Sat, 12 Dec 2026 14:19:10 +0800
Message-ID: <179705635064.412186.6531354615323492317@gmail.com>
In-Reply-To: <sashiko-outbox-262634@kernel.org>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org>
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

Thanks for the review.  Adding Wei Fang and netdev since the automated
review was only copied to imx@lists.linux.dev.

All three points look valid in v3 and warrant a v4 revision:

1. [High] fec_drv_remove() with active PEROUT:
   fec_ptp_stop() runs before unregister_netdev(), does not disarm PEROUT,
   and clears fep->ptp_clock, causing fec_ptp_clock_off() in the subsequent
   fec_enet_close() to skip disarming FEC_TCSR.  Conflating fep->ptp_clock
   with hardware/clock accessibility was a mistake in v3.  I plan to
   decouple hardware disarming from fec_enet_clk_enable() (calling
   fec_ptp_clock_off() only where clk_ipg is active, not in fec_probe()'s
   failed_clk_ipg unwind) and ensure PEROUT is also disarmed during
   fec_ptp_stop() without relying on unmerged teardown changes (I checked
   Shengzhuo Wei's September series on Patchwork #14799962/#14799963,
   which is still in changes-requested, and want to keep the broader
   PHC/IRQ teardown reordering separate).

2. [Medium] WoL suspend ordering:
   In fec_suspend(), fec_enet_stop_mode(fep, true) runs before
   fec_enet_clk_enable(ndev, false), so doing FEC_TCSR MMIO inside
   fec_enet_clk_enable() touches registers after IPG_STOP is asserted.
   Wei, could you confirm whether calling fec_ptp_clock_off() after
   fec_stop() and before fec_enet_stop_mode(fep, true) is safe on i.MX
   SoCs when FEC_ECR_SLEEP is set (noting fec_stop() already touches
   FEC_ATIME/FEC_TCSR after fec_ctrl_reset()), or whether PPS restore
   should also be skipped during WoL suspend?

3. [Medium] FEC_TCSR cross-clock-domain sync:
   A single writel(FEC_T_TF_MASK) + readl() may not guarantee TF/TIE/TMODE
   have cleared across the IPG/1588 clock domains.  Wei, is a bounded
   read_poll_timeout_atomic() loop (re-writing FEC_T_TF_MASK until
   TF|TIE|TMODE|TDRE read back 0) the right approach here, and what
   timeout bound and failure handling would you recommend for i.MX6/7/8
   if polling ever times out?

I will also address the stable dependency metadata raised on v2 (marking
patch 1/3 for stable and documenting the dependency above "---" in patch
2/3) in v4 once these details are confirmed.

Thanks,
Yaohan

pw-bot: cr
