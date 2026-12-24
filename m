Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798091368;
	b=vNEldr//0w80TfrxPy5nGTUqY4sHOy7B/aQqLBzkx+hv/agfA+ya0tNAsmIN1M3Zxtn2
	 YPeCtTJeLfVPrnZ7ZMu7bIpHOHInV5CMECfZL24WYYeskbwm0Vwi65u6wv4oyFRa5H+zf
	 jquu5XrSMU2q1Y6jI17U+INlG1/s+yD1b8+pWOoUwCkQ49LjddMvhk8h9+fl/jj0pGSMv
	 I5KIU/59ATlcMi4k6PG7CYItjtZ+IWG5FXlB15gz8FWUJnsief+NQlcOfwSZz0vVa9fG+
	 uUGHvoOs9lsiOki27YPCq8FY6jAgmmXjPVMbAucdXgg0/n4A7OynyWv+CeGZitV2WMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
	b=LjJc7N57PX/vQlq/MEraHSVszKN4UypoVMzRT4VlC31pYpxW09hR7xXB6ZsRdxNoye/l
	 LXNsEZpOQlrJsrFBjtMHhRYAeAXjC/4NqPOj8BQkqHbj+aRoeat8593mYO4Er0JylNPTv
	 Vnsv28IPWE4jjZVFhTFGWylCCelhnl8mqZZxJUPDwRalZ6hLDfdBG3f424eFTGpvfvTSW
	 h+LA0bhmk2J/N+L4OghzberKR5i61dzVhctChFoLoSiuAQPepuTzQPbFNvD2JMQFVXWkQ
	 v2u/O8SSlohiU0t3wzmR8CbWvFBNhWutGl9VCBQ/J7M7KS/5qtGfoEXjUEqCz/eUKJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=k-tech.co.jp;
	spf=pass smtp.mailfrom=k-tech.co.jp;
	dkim=pass header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b="QZJA/F0J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0BB606A31F
	for <imx@lists.linux.dev>; Thu, 24 Dec 2026 05:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=k-tech.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=k-tech.co.jp header.i=@k-tech.co.jp header.a=rsa-sha256 header.s=google header.b=QZJA/F0J
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso1277781e87.1
        for <imx@lists.linux.dev>; Wed, 23 Dec 2026 21:49:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798091366; cv=none;
        d=google.com; s=arc-20260327;
        b=ZqEIRlWQu/3k7n8NZFrvyd8h5s7X9Il6+SZcLwXluqltRMB9YVSxdKdhDA5GoSnTBt
         cbvG/RCNt/+0jC6g78jVCnMnYpSPaeDn6JobK9ruar2OPpf2Z7LCwHQRNUecHH4Q61Eb
         /1aPSNI4YANp4sziXsmHb4UdlAWtmXIcDD9GJQt8ZkXbKw0SSDNVxdyrE3wzgSpKu4IG
         rwGq3NEWuqpht0/8Qpzq4ynqR+XRD+83TYSnnsrMFHvy30OWzX60UUDhbprfqF5OX7i1
         wg3Q4m3PPqaaeIdHArnI0yZkCjHwL4Eck1uLIQYbHtMfWa1uweJnClZSMgOBndHRuz4D
         6X2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        fh=vzflEQSQkkfSFoO3FHPa85eZ9hpP7bsMrTxpnd/uGBc=;
        b=aqhMAlvvPfbMXmNeR1dMEtIW7yfbRsXU9DdoggYpCEGMjN0mU500CezzPVm+zM2vJy
         SVe1Ttt+2edTbsjUAFqClO2nCyQLlQAs0vorFVDl9Klf1PthDNiszoERewzVemJrZD0c
         d4bDladXpPZNClhWVSXN5WHy48TDXg3mr1zPg8zLoIzfMvYTjqp/ezOlsKNY3tkP5gsY
         X32GQGCGOPGAqD10rZUSmK2Y/DbB+3/JG+M5HLokiQu6d2pvbdnPAe2tAuVWxVeS2J1k
         AgtNB70g8DrjfSDn6wGh4M1xwjSeOYAN7a5rNH8pX8mZMn4zpKmF4PXdutNyuaL/3IMf
         fQgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=k-tech.co.jp; s=google; t=1798091366; x=1798696166; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=QZJA/F0JJYglh4hkUsxyv0Z3vjw9VtE4Ry4AFOv2/Qp65U4hj7Mnox30DjQR2vC/5h
         yLVUkkdrQO6OR7qiUpaPuIh6jZC07xf3gXU1Ur84l5Q6vljzrnESgsJ76likj7+Y31eb
         diYnQNufZov1ElhoXQ65qXLruXAxeCDbyPx0CZiGCDl/x7jXuTwkP9H8vBD7wt4BChge
         nPpwJ1SXKWNpChr90fU9FwhduOjFueG8P3aRWfFAWdUTVf2DO+XNsGraA36Hu135+4mv
         ca8y1uLf+ddmNZskDIrMMzJvpPw/nzsAfoyJWqVD1UzcNeNhaNAuo7j5xZd9M5GA7GDR
         371Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091366; x=1798696166;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vePLwV748aBM5NLTSo9leSXqkotzaP4mZmIhYzGC9KY=;
        b=BLb6Y7KebdUXBzi0CUCw22+LE+z5T8x3BYyp+Q1WNPjQtrHN4P4sJGpfzPosttWHIp
         zkIGvosZj09F8iqoGo4gz51b76lbKmPZT8Cw/IfRW+KBcwnLNT3oTfFACLesbkrw6fd6
         F3vms9b+45m1UFzxka0m5mMlTv6Gl2UZatSj7xj5OWIhnzskzUO2alGfiKvBwAiAsxLp
         xbiAp9e2lJalpC7Lr+pkToyNfsc7zibUwCgnrBBzMwyvyZWPIvarsGc1dgYEoK0NdKKk
         rPKyzWpbi5WtkFLb9S2sha9ZINUxHsEm/GyoBg3Broi8uvCs5bR5PYg6dBzoTuFv2A3Z
         FfGA==
X-Forwarded-Encrypted: i=1; AL+hErGAc/N4YeuUl7ydXIM+nUprCkRcE97CN7G3dtHXg/Yk59xKoT3YCU8hJhwp6sltXySx/3s=@lists.linux.dev
X-Gm-Message-State: AB4q+uFf1nZykTftCLnRluO5PF8RB6yUs3DOCiIu7+L8jYsj85UDMLKn
	fbiQYRzqijZ31EPe+exIatxncsneH+VRDat3O7s49ZxKV07HRkhMitbozUx8ML+uFErsTQhp5ND
	Ozfg6Rgh/S8sbF1+hUw+PDUKGCElEjgZrzQcmJY+R6w==
X-Gm-Gg: AZFdTZep5wURYsMH1aZRDVHHOCnqwXIwLzxp2oOKTk/A3gr3UkRxfSJKwd+kUthD7KA
	YwrXQqe1l4gs5UqZs5H40aNaa/DW8szwzQJ1o05uCh4X/rY1dwpNIoxki6YbuAGd9VmWNXnwJVd
	YotlSuRkA2T3EfPCQZDyBfEardOrIoR/k3/Pu0Cgyl9AMr0S/zjDxV8mO3G6YoN1m4ILCDZlPkp
	PSBLLrUOc0YVNk/Ww/y4FAgWdTE+OaSrgZ5vmqRLiaaIRbl5qfonYBh/lrFwikHWAuf6psCI1I7
	Rx+05XRJfZRG3zFgg1/fUp+QiCXYlNhtZF1WZpzbRptTXvC3vFLIdtXhkjR1YoRJt2l/3Fbm2Im
	hzOZbIcEZXXUZwowHyuhJQD8aHGFhBm+i8FYJSwhJOCNS/Gj6RJXt/vE8BSZZRSUMHfEz7F+NP3
	KpMuR9K7lWFvRUqg0=
X-Received: by 2002:a05:6512:6d4:b0:5c5:ac4c:81bc with SMTP id
 2adb3069b0e04-5c5ac4c83a5mr1505359e87.11.1798091366135; Wed, 23 Dec 2026
 21:49:26 -0800 (PST)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224051718.108597-1-goto@k-tech.co.jp>
In-Reply-To: <20261224051718.108597-1-goto@k-tech.co.jp>
From: Yuichiro Goto <goto@k-tech.co.jp>
Date: Thu, 24 Dec 2026 14:49:14 +0900
X-Gm-Features: Aa3M54osyr3OgkpKtRgodMyNqjicraQ1D_I4cX0ScmgbItHfvL5E_t7KDcPr7VY
Message-ID: <CAFn2DuEzcppFfNujJz+VyGkoPLiVRy6QAFW5gVP6KQ-tsiD=tw@mail.gmail.com>
Subject: Re: [PATCH] spi: imx: Disable interrupts on PIO transfer timeout
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, 
	Christian Gmeiner <christian.gmeiner@gmail.com>, linux-spi@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 24, 2026 at 2:17 PM Yuichiro Goto <goto@k-tech.co.jp> wrote:
> Disable the interrupts when the transfer times out.

The review from sashiko-bot is right: on SMP the handler may still be
running when the timeout path returns, and it can also re-enable the
interrupts. I will send a v2 that uses disable_irq()/enable_irq() around
the cleanup.

Please do not apply this version.

Kind regards,
Yuichiro Goto
