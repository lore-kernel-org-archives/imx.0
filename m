Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663600;
	b=K2GNigELNakKy+3c4yZSqGBdAy0D7r5EB/bObj1Pjh7Xc8khMnINZ0d9565khFPCNS8X
	 0q5XcoKv4Bo8UttmtMfmcMCo9lMR863gfJjoZrkzef7hraL2tty05lntSHyHIM62Rs0vW
	 rstC4lYItfhHDed4GnCFIjrAF+8+7y+Wh882UKSSo6L3v8xF6c1xc3VT7evAAuQ4lau7Q
	 SO4ywnllYRRzjZhKJCpJLzsKhRXp/UHVU5QJRUbRxVd+YRnVFnW8teRAW/4dy3kdWFdQm
	 YPmo7ykQrV63917NIUrvNreOoX5bUL3PDxKNPcMDv+q9cdlMe6XFBPlf3GkWh22FZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
	b=O+ppkXEsR4wPPwgU0jWwfPXWVWQuLdKylouF8vErOgn7yWP16VGWZDTDGFdK+ZURkVyM
	 ikqogscZryQxmNLW9QC4m6OM2P8wMjRimTrBahp6LlkZluuerY5TQJs7oTlDh9qZHrl0l
	 Bfy62kr52q5VpppkirT8dgy+qdATFjr2g2y57r+3GefqQ/CKWtTrLtW7Ee8uss2MN/cyB
	 BZAfX6BPXh52Chrjc0PsmY07Z6xUIBPR6LwjlqQeYNV8GYyd+EbmhrSKlD93lamxjmXo8
	 ZAdfVH3DcJrfNZUHuNCLVQsWZU2izpWCi/Gl/Mykjt/FOaqh6y6KDmIZqVyQkK0XKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDUMKXm9;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1866606A324
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 17:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1866606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDUMKXm9
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so28255555e9.3
        for <imx@lists.linux.dev>; Mon, 07 Dec 2026 09:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663598; x=1797268398; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=eDUMKXm9DQZjOvlq9FRFuixTUxWJdKqK/iDCLYE6soeHyovueP60Z341/sNmOzQDnX
         02//L3cNBLMNDtUac8QogDNNBFAITgfF+ar1r8nqfpgZzWRe1QnK6tplwtxD4bUb2p2m
         4Pn+2z3xywJpD+QFgDgtPife4F2BxvEk2nOGWnLjlT4OWvPGMBBPooZbG0F1FlniY5jG
         HF1rTrs4ThUPTeAXX9bni7ldUnWPRMLYtiRoRulNqXy/VsuDzFLch5gKz7mB61nr6m/R
         n3iA30QDN6C8XCyOVB3up3ifE3EYLfFOF65iqnqUJo4+NER3JoL15pbzvQNnt0t10rGA
         XjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663598; x=1797268398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EslYmH7sA91++LLrvZlhq1nCt3p1L1f+riIa7k1Uzgw=;
        b=sH7LcCupX4d7Ohox5oo97AcLf8uNsgYSOHXt2srAm69wTPt1L2eLJhLI8g3KCwa9e7
         5Webg4ac2/9a70Rc/gjRNG87gth8njHHPsajdIAYFhGZ+0tPkx0KJ4tmyYdVICp4klqO
         csoSIX7WC2rjBj2poV90xnl9siooyb/El/Pj9UoNpMN4+uK8wxn3j2iz/NX/l+2JVLXd
         nRSCv3UmH8Z8FXBC95iEFbylc9k+mclf868dh4NaryUp0P0k8mVwO7toFvZIWdOkiLn8
         UWXrNepSgMNrVMu9sbi4pK16PgmpvnhRCsdGBsi9/zC9uRtSdMqse4Ty+CyC1TaqRIqx
         TvlQ==
X-Forwarded-Encrypted: i=1; AL+hErFIC2xneD/vg92EAed4dEUyZUIV91Ynr/LENhXpgJyi863UjkosqLblYXNq2VRw/+HV1D4=@lists.linux.dev
X-Gm-Message-State: APuU4Z9akrVLFau2ngfTCAnThc1pA2kxx8aEtwz2u2woh77Wge7LcFB0
	PGl6K7AGrWqrjilKN0wNNZVzYu7cFNnPWDB3ijl8ZixW4OvD8yQRPLtu
X-Gm-Gg: AZFdTZfJSwvHXJOc+FIhgPq/z+iV7Y9u0xt8M636Is7edE7xKk7W9aQOol5bGC2MRhn
	+kfxKWsGLm6VCftG+ExL03ooPfOO2c3E/huwuPN2XEuHTPMUqzJ9xi8c2F6aEMAxZGSG3fazwq0
	sKqxk4fFgYL45yVM+pW5O96+GzKl6e4uI4gFr1BgMRzeNhIFTw6/cudMK1feTA2jXbF/3NMsnnT
	TbPI4KvqPxnIDxpcBNCzaNiBuiSsmj3/0BUtppPezrbLtnNo6SIHGaJmNfLeiz6t5PjgWFRWevl
	3uVp0buLx7dmXKWjOfCeCKzwwghUujp1hNqJ6ytqDBPjFgHaiVlprd0QWR7dtVPpKEqF63mi/Fs
	8bRmHqLqlH8l0Ab7wpbpuczJD3rXimEvQ68fSeQhrgzaWt4bisWjRDIWXp9TUraSiVjTkEDMuSG
	mdYXkm7fehpsM3xZIkaj7fn9PLjuwrLbYDExowFq5h5WPbCmGYHFJcQprae339Jk3YrkXb5Nd6X
	q29VWYTiKBqmSacumx/sG7RGPV9rRWrs3ySXdbtIyuFVCrrka7mkEReVU9dTTLHEWUMyN0l89zt
	zJKiHn6xCgi2KdnVNMXrTXJEyrPEeR04tCw=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bbeb8c9438mr235120675e9.17.1796663598117;
        Mon, 07 Dec 2026 09:13:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm25048756f8f.54.2026.12.07.09.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Frank Li <Frank.Li@oss.nxp.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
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
Subject: Re: [PATCH v2 2/3] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Mon,  7 Dec 2026 18:13:16 +0100
Message-ID: <20261207171316.3607343-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <axbfBYgaTqIhRzrX@SMW015318>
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

Frank Li <Frank.Li@oss.nxp.com> writes:

> Actaully, your patch have two part, first part add helper i2c_imx_dma_wait()
> to avoid duplicate code.
>
> the second part to move dma_unmap_single() to these helper funcition.
>
> Please use two patch to do that

Will do in v3.

Mehmet
