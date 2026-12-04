Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425487;
	b=k0AKvvG4JWS8PaamjBQ0AeBujEFkPct7De9H+aG0/z52lwtzu8M29i1zhX1HcKXFLyD1
	 4+83adrhJjyk9s1NGM1zN11g9gG8a84bu4kCOrKh5y4BB55VzB6HlqSj206ViNr+dvkHk
	 9uTqQN8TQ4tk4/n1bnvnJSBSMq6n0FlP+vyl3xh/R34Bg22nooelIO4C8f0kIYiYgNsei
	 7HY2X8KP6JZ2PTtl+RGRyu8qhGANFn+CJD66B4+A4y/GfSaNFAb9B2S6+deXfNmTkECUq
	 MPSk38U8X8gtMKLku9ywfT0Y3qvi23+OUsVlV4UOpQsJVJk6P4EoR2GpX3vn7zAlhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
	b=P+YTHsh/cepNqoA1+lhxGQykV0eoM0T3XNMWSWo2kPm4gIvcoyoMieFcF/VaXLIQLxAG
	 RkfgfmMxxdXLYnDVVr39Cv2svY0GeyeFEfg4WXGcXxe5ox0amkVGGRyQS0GlrEUu13yOd
	 0LeE4mkvzz8VkW9RiXTjEBfc9UehXg6mPF84DivojlHWnUdAgS90C3hGgLgwqNSP2wCUx
	 bBs5ocqQTTODJRI49MDhOH5XmYvePiVZSIqEfd0QPX74h3Lfw24fOKz2laZaHZpVVCciO
	 mfRWCGnf0dBi9VUpy77wmnFs1lGlaLLStEoTc7NSC22k3v4mjr6hrHv8Rms2OZFmByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9jdDmf;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D61606A322
	for <imx@lists.linux.dev>; Fri,  4 Dec 2026 23:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9jdDmf
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so13335435e9.3
        for <imx@lists.linux.dev>; Fri, 04 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425485; x=1797030285; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=Nz9jdDmfxoN75zD3cp0NueaSUtGwjJoNfRC05z9Vi3Ygb94EUaQoKVrMbzmMfO/xWl
         Ft3C1B1Iye88z0vcOP9/Zoekeid2DcerJunNdcK2rF7kB3QjSpnvRtPN+s8eQjyxYnzf
         IGkiMHJwwpyPiUmmlD7EsZnQpskJrvV++eXcmz+FH4rmieeA3DbvQyU2F/G/W4vXQNua
         tU1ofSqkf2YG7/AmrlXSxRId0PZS7kI6zsXbY86c6+wHU1d4rrphqDroVw/MEz6qEZSW
         5LISK7vfnLZG76GWe7G8MnrQguScYKW7jpEFZTt5YiF4VgDqX/kYoNONoSdHp/VUqEfz
         +KTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425485; x=1797030285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=IfGSGOxhmwMQHFfmQtt9jCirEQ0Mj2xu8sJEZdoQlU9+FA20n4BXkZOzsdujpIk2gw
         HBawnMSoMK/c0kd1kdT1AcmyPgG25e52UFZAhv9ABVH14N7i//AHmCQfXY+PFzXWYDVQ
         W5zoX0WTXasej7SkssW39RTnWdBtDJNLAc3f7T0RHGA6hF3JAFyhFBeGiaPOog9EGLd7
         0T9ce25I8AVQfBZywFBjlwda+bnFmB49M6RQUc1RWagQ8LDAEz6cUMwcKRTEI8O//ETi
         jua/ByynOVzIJqn6D08GD7GTkSag72OS4rPBqsKz2MLZ2DVBazm7eZYC5IN+B3X6c0Uc
         j5ew==
X-Forwarded-Encrypted: i=1; AL+hErEohR2k+nuZEPj3ZPEPbdIw4Oip3D39GdwKJe9dOYjxmlqQciQDUH9fSKnRFFO0oTD/w0M=@lists.linux.dev
X-Gm-Message-State: APuU4Z866vslkXc/gNDKTSyEoAyviKnnectYGsWgKrrpAXqe6NHIkgem
	PGyzNjHJks8hbxqPicAVVJZiS43bn7E7HswXFhlSUHSP4HQmwkIWLiSt
X-Gm-Gg: AZFdTZfTb88zpLIbvJdgtz2lL3ltofiU3ZV25gKKUOYjycDHVTyaKwf3xhJJepTOEmR
	GHmk2/vG6d0O3l71dVD9y4mgcE28V+rT50kH1BkzeZkhLwBaDrGRem4DoSBijKcjOHuDxYx0zAm
	WOJVSJaKoKxde5bu89TmZScfjU38p7LgdIypAUnuR/Bmtgn9k3hirwYZ3hI7kKqtQG1+fiTGIBb
	+vzOg3cAofGVpwJLb+fMkuoIAK5o86iRLtxb53EdzqdWGFgtcdN/Kny2lRSDXy0/3YP0cQE5Y+d
	FFTELxaOvcmYNyncpSubszbaW3bs8O3fNv01YxEVKP8CwDMX3a7uJm+eIPdxd+BeMULMMR0UVWM
	NWFbzYa6h6esRn9LGtuGd611/R5NeYZ489B+pOA+iErovY0UJMn5arqS+Ox4WV6N9zxmNEABG1y
	s5r+GPlFBuosWGARQ5xX6tCxCFTfUtiq+aJqL4aPVF9b2Ug+GUu4y5XRqMEn8oywf4VxMEx7XOm
	d/5K4WFCyr0yRc10LBh3uQ0x9VaQcCUv+qU8ah9jHQXXefIiMbzO1hU727mv09qVOS0gk+nZCA6
	+Bgs1CjnQdX1oC9o7oN3rvJUsdFywfqUSXA=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr63828695e9.34.1796425485014;
        Fri, 04 Dec 2026 15:04:45 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm85355575e9.5.2026.12.04.15.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:04:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 0/3] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat,  5 Dec 2026 00:04:38 +0100
Message-ID: <20261204230439.3287121-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261119134225.265242-1-mehmet.fide@gmail.com>
References: 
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

Hi Andi, Oleksij,

Gentle ping on this series. It still applies to current mainline and
i2c/i2c-next.

Frank, would you have time to review it?

Thanks,
Mehmet
