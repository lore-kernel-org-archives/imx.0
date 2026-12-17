Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472238;
	b=GFyvKhFPKUgQghMbdXi3932etFkUCGJ0loV86qabmrdYyBtlntcXfAvF8lKaiKFxCzfV
	 IfHM/p5AKFgjVv1l+wlvIRx3h2I4fDWIVPIwgAFH1y9JW9r7EiTJTFmStCPN0OSIUmihP
	 Lj5oVttbMreS7+fEAaW9ERnXZkF9Op8WuWQQeAAobuS0GZ/Yb2A0NllAogWU1AFfczf4u
	 U8e7P27Pv+TP9XWqyHHBds48Bbmg8TMSiiU+YOZ0FDj/KYIdF28l106phzhJJv+b4oduG
	 wBme4hpGFTvl7CrDw7qu2Kf/wdYwKVzsa1MVKVBSTAAPgKfczDM4aNLMMqhCHrV3qSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
	b=wiKsEouXqu8q/Ar6sIUHe2HZNMCngmz/tQTOk9yG5/a4l8zQtUJ8FH1cAeDfDDBi/hXe
	 GgSWGSzfCxhiNNLnxGeiJ6Ql8eRzYDRdqtkMCfvQ07HMVlRCaacneJkHRsi7Z8/7Z/+/p
	 mye2yxSewLRiLtzVGpg+UGJb08KjG5gZKfojdjFNxI/wttA4fnVsAje+IqgLGDwX0djRv
	 1h1kK9ef2ySJmxSQ6WBEN/qCWubu6XO9iLGam3fbPdgjsS4F7N49n+srFSIvHD7YgWgEL
	 0AlXM/7pTlrTEMdZB9IQkU1fxUcauuSyws7TdU+FoU0SiNmYdiiiszhuMYUbyf8rzYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNqoT27J;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76F3606A320
	for <imx@lists.linux.dev>; Thu, 17 Dec 2026 01:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNqoT27J
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso244717eec.1
        for <imx@lists.linux.dev>; Wed, 16 Dec 2026 17:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797472237; x=1798077037; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=qNqoT27Jsos8juPi/L2xT4DXsyn8sf9qkwjb0dlKiWEXXZ8aXLJRWwaHApgBNo/jm7
         7hmGGuNYrvimRTMLkAbj/jQGlrLRKQfKtdZnJJqnYUpLOfZcwQ2A9tyOWmgYA2YDXkih
         osJ+Ci1pSbA32Nuq6guuD9oOifnYVuW4XUcn5gSYXZJeiKS7OZUTgh/ASG9F95zRceUc
         zL/fxCL7L82i30cR8RVfp7l5FajjKdnWKZxTPm5ElTLlyEOHgqVLo1Rw4qyiFScYnN6Q
         G/2gOjZV6ghwiOkdWjuo/gub17WdRgxiYESIeWAB3XdMG7uMiyyKzvCbSXOpxBgNZvid
         JP/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472237; x=1798077037;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pneNLpJWO7sYrjd/8M+VQ+M24IpeV2ZsPi10j19gtKA=;
        b=S8jBzloxXP+NeSnMv6cyMXDZfKTRELMG6nuF258eUzMu1F5A1nLSO39EvzXklDAIMM
         Qgj0dLjNBCFSOBTtAu8quQ4imXTKoGp8p4uz0U1XsFt2dICBAt9wNiKrpEs9T8B9xyuw
         Z/v5PbZyl54PW3dnoUu3SennxuiwnkeCiiOaNqvbjW7EBaixtTXd+razcAUZscx+26Jt
         dOI3qRQGqvwA6MyNWM9+k03PNCuBIt5i4TTIUHqRJOToQvZFAh6yyVGP3dY1NivhfaiQ
         jqg3ftwhzU8nqW5Y9/NExWNXI8hUORZ/zaZZqbeh9/XsUDK1l1LDeTrdVpZFf8I35NIo
         Om4Q==
X-Forwarded-Encrypted: i=1; AL+hErFZFXQvqyWwBjtamElevGvZGy2RMiNitQxLlusHoOxksVtr79I3POtISC0y4d2agPPD3zM=@lists.linux.dev
X-Gm-Message-State: AB4q+uH/JEOc8KeKtEO7fw7OKWpCDK6g6DwGIcTAIYvxg715oYj2buNZ
	FSwuLEE2ZwF8TpnfDl9xj/GCvjG5/6kltB1pxZRPs37bEWbECEKdnFed
X-Gm-Gg: AZFdTZeX62tZ/gtKea77CWkDu7j0R7QzF64U4NzbUFqu+6l+E08wm6OckBdG7SRvGKa
	eScwQFC2F++it/wRFTqQh8B1YUdtocDY7vA3W8F9xf7oEgi5yRKkbxUknZTha+LXqYIlefADzzc
	WA7bkUr4NON9LCl0p8Jfi86j+UK+NnA6QF3QtKsjvqyEQBOxGZej9mAhE/N8XeTEv3x/nYNAsIg
	xiUSE+srZC8/hytsDxVyTGApRuESz67VEGRKcgoN73hcLNtHuyTnt6FXcOqrpmhp2CHsWuBTtme
	eaa9hfnXHkSaxKOqnFwYPYrZE12G2y7AuBiIZOeds1x8THBltzVY1zFnYZXduNzTiBUBIueHuUF
	rtA7p68az1iUituVGTFVmVrnDtpWXF3d/RwICKXHmjxLYMd0HJAxHdNtOIkPjX+SjGGWTc6pq0N
	oaVnXUQVTStkt1ya9alrdn/zM0EgFi/Oy+IUXpIWA5Y+FcLH6fMBgJxzsbHMvrLvdakWgApDoHk
	nRgPolSviJWwj7lYZePqav8zQhB0W4VFH1F+fZLils0erjb2h3XYd1e7/FRyeQagYj0ET1D0VeT
	nD1kK7YSWtLoP0Fd1biC/xPFkeIbw9IlY9b4jNwYf4NH7Zj2WHTWBrkXpQ6JWmDzYh8EOmeugFw
	bUYzfQZ0bv5ojOaZXnXbFlYy1H/wpYTdFBUxzKdOh5MHMZQ==
X-Received: by 2002:a05:7301:9f0a:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38a725efbedmr226491eec.19.1797472236355;
        Wed, 16 Dec 2026 17:50:36 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm13976295c88.0.2026.12.16.17.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:50:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org, Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank.Li@kernel.org, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Thu, 17 Dec 2026 09:50:31 +0800
Message-ID: <179747223111.1071602.5972796294387759059@gmail.com>
In-Reply-To: <sashiko-outbox-272125@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <sashiko-outbox-272125@kernel.org>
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

On Wed, Dec 16, 2026 at 05:01:05AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can acquiring fep->tmreg_lock in fec_pps_interrupt() introduce lock
> contention and hardirq latency when hardware timestamping is active
> alongside PPS or PEROUT?
>
> fec_pps_interrupt() now holds fep->tmreg_lock across the cross-clock-domain
> FEC_TCSR write/readback polling loop. That same lock is taken on every
> received packet in fec_build_skb() -> fec_enet_hwtstamp() whenever RX
> hardware timestamping is enabled, and held across udelay(1) in
> fec_ptp_read() on FEC_QUIRK_BUG_CAPTURE SoCs.

Thanks for the review.

Some additional contention on tmreg_lock is possible.  The per-packet
timestamp conversion uses timecounter_cyc2time() without reading the
hardware counter, while the TCSR readback loop already exists in
fec_pps_interrupt().

The shared lock is intended to serialize PTP register accesses with
clock gating.  I don't have i.MX hardware to quantify the additional
contention.

Wei, do you think this warrants a separate channel lock, or is the
current locking scheme acceptable?

Thanks,
Yaohan
