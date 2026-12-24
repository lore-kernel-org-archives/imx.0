Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126484;
	b=xwGI3aFQ/BjC/W7hRjpgvrP8vNwICMUVDaIwp78ztc1TqhOjLtvH4ThPCjVLxQ9jykcK
	 tMgIq9nmCvd2/dF1qfo9OoDJJzxQGGuXNMoRPmzYyNi12FzXby5gHSe89ZL4RCJQlWa4F
	 7t3vk0+aYL/ltqImUZR30NDQIrC4RTL1vqUtZkEnPQNpYYvkfZo93Q+LJqpaB9iz4ZTHS
	 PD/r/zLOd+8rDe23FgexIN4HBI/rXSSi27kClcP8cZYz7kzXUzSgONBOqeNGsTv4oA/qN
	 +Lrmwf+lTlXKuNqyDWVl9DIbD7kdbEsR0dHRE3KO5nI6Qw+odjqZ5Eu2xiXAwZHKjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
	b=mVX+oS6+oBIrcBE2xbjMkNmjratcVY4fn+EGH/JYdzZr1v+Ud7zh1k7Y0EPuovomj1sA
	 MTQ17f3Bl1Cb62osVdJvVnSFwD7Fwi9B+g+OwYJvloS1R3TRKHu9fNytAnBpWDqK+ctzc
	 xZ8JdUNEDsHL9sZNE4mwVjuZ8ct25SOOvWcB4fjcHXUDObWXw191k1Gl2mBv9f9NHANyc
	 np/4frBrIC1e1yznONXAnQULvdF4wamr2x9hABETL/bjrvYFVaAL8vic8ZzM+tcpOrbdu
	 DuW8mAoOLEqTRRz73LNTNPWpiShD14HL0tKW2tQ3s9VhSR9GijNm4iSyAMTc85iZ0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bGg/bF2S";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCDB606A33D
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCDB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGg/bF2S
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1628137f8f.3
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126482; x=1798731282; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=bGg/bF2S5L/HMN6OIRiz44Y+Dci/yrY4xIUlYOMP2F7emkn6TeO6u9oZR+MWgvTop/
         GiOM7Ow1gc9TGGQ88S+7zhe//tmfc8sKWCv+rhYlHD5u90gAPpErvsW3pTl7Q6XmIEz5
         gUAf5mFwmaa2ED5Y9ipvVckl1YWH9A9BQ53aGqrJqx8PQM4xm2SVQKsgle9vPqba5GSQ
         tFP7HxqihVwigCmKfJXHcKE08tsx4r2yN8lPsvYUGUSlwTzpZShT5ndC0wqpv/gGRwoI
         7QMPRlPF5Ytk/ZrJCndZQIY1zHHr7WfGd9cdXVVbw7eZ+ilYHe5f1P31GHp1HPDkEgrE
         kvug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126482; x=1798731282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=U7p8psIdX565Fs+nXdSR09h185eBo+c2sokdB0Fq0KCldIuTWv9XrEBONfKxn57RIB
         OBMojPAXm2Qg0uapugHxndG0Z5vwxKqqxXOxQPlHJiORxjtPgtAIjqtDrVrcn/mH/Ugw
         vMfLkzn+xQQHLbEoGmW0tT5FgX/gLI/10xOlwGNdKgZulMe/LC3BLGSMtdOSAHC+Q8bO
         a9w5JVPFdK9p2WItU9yP146lx7WOOuVhPP3yxS0EFlr7hzTCPym/LcEW/2ZsYoQtU2lp
         +xcGpMFbZTEhXFSiHrXt7yC3Al1wWN4atvbTVTQhtblMFfqgOVvMfYXQ/3GFmo7htLRe
         F5+Q==
X-Forwarded-Encrypted: i=1; AL+hErFcvbT+XLId9FQmepJKb+UMGz0djFdyc/xIvTdfJiHRvRjfkuk46ZBOYF0vXjbSk8tHUeE=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9fnrWXMI+J5GamukluBHkH+gjb7K4tRowsxfQTGGdBtXMrMpP
	efJY1KnDFqU+6ufHC9UFn2aHT43OfIuST1xoSTw8mw1ANlaLy5fqv/uV
X-Gm-Gg: AZFdTZeT/IFN4vQ5LHpWEYoaD31hYe4vP3VmrF1A27ctYgCuD1p+pMJc36u8ot41nKE
	kFI/HhyBokMI+Pj/zRR5RCpM2e39mYxvJwVQq60mpMiLtaH9wBdmIv3+G7DikxEEmBxRxieG+5N
	GV5NpRsThKQvCRkmqjHIaqMmCbI3rsIOVAYM5MJz7KMbuhkMp0v+kAoS4TefbUVHlnV6CuPHRnu
	z2oAE0X441RsD9NGDA555l6YmgnkU2VRXVz4cR5lXUTi6XcjMUXxZVcR/5yXYe/EwHRpMTPhYOa
	b0AwEaRab7IneY9Otcmldrn6eBQxYP+XF2yf0wAZJcqzwFwf9ZMiNk1UQ06PB7EbdIrmSN2BxN6
	YLKi4uCqM/Glr7GwsamIgP+l+xzxLysBN7FWu7HMF9OXcrwZ1X/BRetUjpgrVhw4yW/CQdArYiJ
	BFdAuUPGYWbyLVZr2H5U8MshvS63cHhm9Wevvl3TOxxb0jW4iBKVlaYWBmy9tiTIh+vPcRKwpMv
	iDl+Z2m8h9umL40c7ID1VfkqdB/ske799FuEatT1PtzsCo7uRFSG26/HXP94ZOCF3HIO/HLnD+O
	+kXKDFU2GiGMHk6Io4/9RNrrxOE242b9KqXYse5KMruS761y2XM8EqQVGt1Qb6/veq7kbPUw1De
	CCQ==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr16841225f8f.51.1798126482320;
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:34:37 +0100
Message-ID: <20261224153438.320788-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271258@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-3-mehmet.fide@gmail.com> <sashiko-outbox-271258@kernel.org>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Does returning -ENXIO directly from the polling loop leave the NACK interrupt
> (I2SR_IIF) pending while entering i2c_imx_stop()?

Yes. In v6 i2c_imx_stop() clears it under the handler's lock, in the same
step as I2CR_MSTA.

> Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

v6 reads it under the lock.

Mehmet
