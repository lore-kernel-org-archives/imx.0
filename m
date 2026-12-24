Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132277;
	b=WOgTfd4dsOSmMgFw59lkTvD3u4iK1Sgr5Nak9e36CsnmaScWo8KzxX6WUzU9YXQuhKDJ
	 upJzMEkzwx4NROSoPgxKvQ5Rno0FpVHl+ZNXrxqwE63H90nsGgaFJNYKKim6niuPgle1I
	 KdYx+RqPmcTofwLZ/yYYr9bthpcLub0jHwRHSNZyNUMwoUr0GhLhX60rERCtD/zYSxdZo
	 dHU3wkiomsE+k1+tfHYbT3xlindnRJ5Y5ERSpkGG9oAvtinruBigE5q/Mrv219cGFQe8G
	 8WBzMrECilQ5d+iuXwgy0l/77or49rkn8gAjj9GoEtWDTrEZmF5ziJePjKq3ehfiUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
	b=HYbL+b4CLsUp/lE+pHYKEcAMOJiP03QltECtndg5CbCSEkl/dmeALcFjsEcdgeHs4cN0
	 BsOrCxdafigBTmhKoXAbfdADy/DajaMQFbkt7sTf+dvsADDo4KuDrlo/pBTCyQsdPynzw
	 x79xRbe4dQIGs2LVd++B8ZfJk8cEHtZ07iIaxguRKLwtP3XcK3iozxMjWY3pjH+GjFkIo
	 f7PlzU16ms74nN6KnOjUFJeShHgz7aD//Im+1Gtmxxm8w6R0LFYGNw42wTSU3ZD2RrHgZ
	 DVZMTSkunP0T75d6105/UGySQT6JBFxJJF27mDgdcl7omfK62eRgoT37YjJK28p6eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJTayDi;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE80606A31A
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 17:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htJTayDi
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so22037365e9.0
        for <imx@lists.linux.dev>; Thu, 24 Dec 2026 09:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132275; x=1798737075; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=htJTayDiarESi1WoJ0A7fk7AuD3dHayrZdUSZEyJnBKpboXqe79DLvqGxD63oJMkFz
         EICfw8QNL2LSrButbFqibs7Ztvx3KCpoivyg6t32n568L9oZKwBJdKBhzNVcrBrySmdI
         nmCHpj5U5onyiQQiVC/0WaaqWM6MQIZmVL5rHMiw79jKhY7POnco4P6IzTCaXIt+zuSv
         hSCztIi17l9yylWNeAgK9HQzTGiJaaaWSd6qM17w8ZkvBzQFFArPicj7l4MHsfh0NQzw
         nr2U04hcgwqyhui10qNiL5KnJZhRzwpVorf+aN9dBVHJMFlmRSqIf/f8TnuEsO0oH9Rw
         oxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132275; x=1798737075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=Z3Je7CerJ6wOJFAeuPjbWzOlj9o+okvnMn1EzdGzuVspiBi+lPlT7tuDnv00d2A2Zb
         p0Q+olnvqyvy4KwM3xeP9nNf+GhE3KSqTeTRhXB/FlyMd9OCDkE+jOSvQ0F6c4c1JwIn
         DoLgh5AdzZxoqfCV20J83QWIJBP9C8A5MlGFkYsB/EwB0JpFW9cQ0KhDsyS9DIlcV/7n
         koiabOsrUTpIIBGkKKeVvygekEgsTv78ZcSj3AI1RYN0AzonR5OGI3WpSr2fSFI6Z0Is
         uaFvYSRGL0ey8dhFFIxszQK1W2+3n8cAb0kABQdOv7NolPZ6SDxWrEYbX5Dmr5+XgSO1
         FWoQ==
X-Forwarded-Encrypted: i=1; AL+hErGtcll9daerF6uCQEwMcHxQXeTn9p7vn8XqJuLwQbc5Z1+MgK0rLBbLWQ2/u0CU9rjCD+0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFqR671bE72ZurdR1OCK//T0qcuoCtaIZqw1W5K9LJDsE19jEZo
	rMklM/qKA2TElcEAuLNZQT3MyHnfXD8A9h56/nLM6QL7/Em3tsHw3k37FnpR/dTn
X-Gm-Gg: AZFdTZfqHx0s91ZNC6beFD+7PbucHnzRLqCyZ/cTdu83FoMJsnHMD2dOKbZYd/aCDQZ
	DNWFOo24BI7i2l/PLofWRl0dx6H+ya4an0GXMbCffCFOXZxrGYT8vbDo3QQ+vpjS9/7XSa5XA16
	J3jdSdHiC6IpHv09+rTo5GJz/pB5nXiJCOcIyZO5fH1cD2/2hxh5UNG+3U3DpPLHAASkzD3S4xj
	49vDOBFXMZ5/HmS2vFqY+eq4FfbEQkGeNUioQOE5ULMPS1EthX2gHrjXpmo7WjVGCpK6pxDm4p8
	80mKR4LEnvoO6YKeTE77tatlpPVXeCWjIN9Rrx9O2OKqvtDlXEdE6EbWo3hFc93LScbCf2xKjHZ
	bK+NkddbE+ZPBHwQTXP7/+XOdrKNs/3pLVojhksPvwM5hOa8tkf22cBV1TxRpGJNG2SRMji7Snj
	qevT2SZ//ztioFT0z9FvlBPsRJ5PfotngnznpScK8Ss/Y4TKVzg5zdaTYEbmP8mj3gAV7Qz6FUZ
	2sV6LywBr8gJOrC1KJgSQPJer/RbMu8YFqRh1ImXRnbaiG7pv+Sdi7leS3u09sqIurvXpo3Qm+U
	kTUqhRjmiUQXehl34GjqC9gD1g9gyNOgyY9fhD893UKMwXAmGs8/pimg
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr132480835e9.9.1798132274832;
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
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
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 18:11:12 +0100
Message-ID: <20261224171113.426680-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287491@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-2-mehmet.fide@gmail.com> <sashiko-outbox-287491@kernel.org>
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

> Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
> before the first message starts?

Yes. v7 leaves the state idle in i2c_imx_start() and clears I2SR_IIF
before it enables the interrupt.

> Does i2c_imx_end_xfer() actually prevent further interrupts from this
> transfer while I2CR_IIEN remains set?

Only the pending one. I2CR_IIEN has to stay set there: a registered slave
can be addressed as soon as the bus is free. v7 corrects the comment.

Mehmet
