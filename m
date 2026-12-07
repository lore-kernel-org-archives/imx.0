Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679360;
	b=T1S5ikThl4oz5sFVqReusPt8LPFbNf814u5e+JYdqJOWv5xjFXzgMe0AYBDlfEBnyeBr
	 gP94DXZPs8natL2rbCFBnFAjFqhO0xmb4CeSPkgJKO+Yn8j13FbLAjKi6gnHBXIaXQnAp
	 ohUxkDc3E1TMGX3ldFNXY4jy8ZGH2uO58b7TdU13gaA/w4pRj97RyXyV24LFhsOIzO3rc
	 u62wa5+Cs89xl5O0ZTzSRnwvEEdq3vZflOdUn34VEaBvnAr6vw1Y0rpyf95vRoTOM8U85
	 1JXg+Q4Fw0qcOuyz+tIDhCxuYheeseVQIguyQAAb/g8+hP5H4MjbvSSLYQg2+/L8bvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
	b=kS659Z+ffS4MBE4+x5s1FGrEDyGJU9+g1c3/kbPAJDtMNJMTbRlPErFS9bcZbz5pjwaz
	 azLbpuDiEKcTfz/tecsUivO/4r9L5s8DzvYNaGioASgj/jGy06eRQpORksRHtyk1g9xL0
	 NsZ5FAM7cl5ZnkIbk9yCy7LFCJOFRgkZWCQMksxKf9Y0c5vcC/KOforWpYRHISYOkryPY
	 0ThTtfOdTpmCWpO5hgG/gFfxvPaEaFPr5Oh0ml+cFzvyWiVOBK/gHSTocG9HQoi/oC5QM
	 aPibdGV9HuGkMh4u3tR78a/8gi4bQdGJ5nqShFxuW96hl3/2tKZIQvRBYm63tm0uuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9xDAAdS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB64606A33A
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 21:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB64606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9xDAAdS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3192144f8f.0
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 13:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679359; x=1797284159; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=y9xDAAdSo2M3+9tC3RL5v395UJdV0urWkllCqOuxAWZud1DDc7g/YXrY7XghITjYom
         oxO6EdHdCJ/OkOKIvvf/mz8WFm1UhVhegCxHKplnnpWpeBq3LZrY3r3gdwYWfA6t9CGk
         lRYtz4w0PAB4lkm6FST2nmNooIB5uX1+UGE0ZSlQX8RyBj/sYR8p7Pu2m9IvSbRZIRnX
         o81fidjPgYSuHA32OWR1T/37xDU9+it90/YnTZtnBpfqftteGs64+bFiGtBnEybegvcv
         WF+2VeU6uH+c0N72BrWy3AP9EcvJtcB67SGflGg61mJnsFJDWnldj3FleUxtQk+7+jYZ
         zYXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679359; x=1797284159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=1WCE6UvQLmvr2HjTMcmKkuuYdIwXI7/TKppdcBlfbw29n1jtXbyUN5gjFRIjdohvvA
         0ssi2f3ZRiCOxVi0y0EIb31wRlKNTVYUluWvRIipKZdwPD8ooHpBQ7noeFNgKNM9q5kn
         Y0tO3cxJdENN651EpnP/CRj/Vz/xQCr/SutVlYCDe60nnzeWAGTH74eeUwYuxZr4ro9S
         sL//fB6iMo8E5cR09ley+Zn0jHZAQ678azBc8RH204WohaEUmURWjA6LfRdjcJ5g29CR
         P4YEgzrqG+yWW5Qn68XCdl+tSwLTNEVMt6FDBBSVQPOB6WRvxg5OMG1eUapgKOEtprPs
         EXcg==
X-Forwarded-Encrypted: i=1; AL+hErGqVYwO6EUiSZppFw1dWfv5WsTQdHTzCESUXeif60LCgexPX06LpXaTu5ylw0gZyHCy7pY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+MuQbBhxMayHPgjBe3eSj2SDuc09wflUyclMO9waveqYKTn3Zy
	sK1vYhPx3czqaofyNBwbrBuQGhcwe2BJIePJn+/wpPt1OsZSNyOun/Vq
X-Gm-Gg: AZFdTZdh2c1WIeYjpr8FCuhzSAaTBwgwJlYutq+ludyvhVwJ6/J62xxwWziyqlNe6wl
	JJ1Fq4GRoDmSP5zKcoqrWtTC0V3TTW0ubHevOGQVHAYgRzFtt78s8oIM7jUTDalWImgg0ulF5ru
	AIBBD1sHOUT0UnyTA0G7JvSjxxKGKBjgt/vL+nJFgHsu/P5hLwS5jG5Nmt8+U3RWj/2/hZPoO7Y
	3hZ/woA+Lb4YwxsByhG45xeQS6r0H/nGlARIPiDNxgUbMKFn3RqHBGapqdgzLazdALETXVrpG9U
	e11/y+UaP27arQUc0/CzFndz2stJA7GzRX81hXfxDXCja8NFAP1SOHy8qlq7Pf2PyGiEZ+LrkQH
	3RKpACIr9gNEvpT+XL7s1rzDCD1Vji+/uSQnx1HU/3caT2Wzju1xCfsKJNXNhVKJvBC4UERZfxR
	oI1ZLkI/LHhLUoEBdZPC1aOvyUYtQxLsVA9hgJrfpJHPQBsEDBCE9byQWi92YEW3iV7n3OR2Tew
	zr7OopIGRVq3H1IUK8bkPyP0dgv4vkOIUnHqSe5AQ5UtgQMXzoojKVlLozMzJfyuqsa2iELpJAP
	Mj4ipAP/jwpJoeupRJVePzZmmCRNT7z0VnI=
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr249046205e9.14.1796679358543;
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4265805e9.0.2026.12.07.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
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
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 22:35:56 +0100
Message-ID: <20261207213556.1093041-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-254925@kernel.org>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com> <20261207172344.3616028-5-mehmet.fide@gmail.com> <sashiko-outbox-254925@kernel.org>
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

> Can this complete() fire after a transfer has already ended and wake the
> next DMA transfer prematurely, unmapping an active DMA buffer?

Yes, with a threaded IRQ preempted after the store. v4 completes only
when the I2CR value the ISR read has I2CR_DMAEN set.

> Does returning -ENXIO directly from the polling loop leave the NACK
> interrupt pending and unsynchronized with i2c_imx_stop()?

Every error return of the DMA paths reaches i2c_imx_stop() that way, the
-ETIMEDOUT one too; the missing IRQ synchronization is older than this
patch.

Mehmet
