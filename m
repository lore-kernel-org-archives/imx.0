Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894944;
	b=mvi7O7XI7xOVO1NK7zMNi5YA6COJUkBlRdOZl6TRMlkD8qiCViH7XQYD5fr/4NqiH/mI
	 2bE9C8XxQvUU1yj1SjEaJsu1DDSFeX5nWzBZLYCplyU4O1xhCxvDXQoUAIMwAcOv/oaKE
	 hN3uvuhok10yiHTdSP4zF3ZEGeRAQBevzkJIClU6xWmNETDTkULcbSC+pZOGEhstwEe1G
	 oxFjyHye4B/BXK1Xpz4X0I3ZciSaFFXAxlF82LKQbuhzaGSBkQJaE3kit2s1a1Gwske8k
	 j2Bq7bF5pwXGbicNY64g+BN9BEcCC1/6T43GvgIGmLPC7OjYiYMhQpHaiymCOeKHncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894944;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=;
	b=lgUcGt39WmKmcS8zr43CeVwVLojuLWGSmvyW2uUVizVVuJ8NWSF7YLYDs7mCAVA88DK5
	 HdsTIiEJ+Y4vNUx/BGiTzkh1K35vseT5eac16SWE322JcNbz4/k2kd5Z8mrw+uQFVitRg
	 WxcnDGeIZuDj71cNuBVAEP62p2/iNym3LTHYvqdmLmW0A/CmPaUU99/LtDfkc1OOOG5Op
	 Zyqy/1APcdTSNpby4O5C5XElY/ooDGI3s2Hr+zQA9Cmm1QE55W6z3/sEZG1h4LkspJ6iV
	 KowAIetiqc3TGRQOCqr+0zBxJf2DWQ14aAHn/2vXEh1/K1r9mtV+EuPb5WPV2uk+ziw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vs5F0Scg;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8DD606A31F
	for <imx@lists.linux.dev>; Sat,  2 Jan 2027 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B8DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vs5F0Scg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EB1841A0334;
	Sat,  2 Jan 2027 13:02:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BEE2F608CC;
	Sat,  2 Jan 2027 13:02:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A7F91155006C;
	Sat, 02 Jan 2027 14:02:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894942; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=;
	b=vs5F0ScgetwPjRv+7SdjVlZTQKWXU1suqvPFdL0WhKEo+dn5Q2Hd+5t65nm3Em1f0X1M3V
	JXMoCqylESOtJk+sCOyQqRRipm6VVpLREIai5AC3CMsbDS6fWmKxTBE/XKmSZVWM4jK3sE
	XA3pkI6kh9IOLz2+KKvE7yOsN0s88fPJGO0u6qyY+WWwNqY59NGuHsl4G2TpjX9vbFEOw1
	s5/z8DAJ89BWFwQABLb+hSmHzRUWSwgYPCKyreEAwIWi+EV+3VILeI2VwLZs5IwBA8q5wW
	vX3TL8qwsNWyyzXIIy/d17mWGYXarHE3ZwOWq3VhUDIuHlnw/YN0FRgCnbxyFQ==
Date: Sat, 2 Jan 2027 14:02:18 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Matthias Brugger <mbrugger@suse.com>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Costea <ciprianmarian.costea@oss.nxp.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	Enric Balletbo <eballetb@redhat.com>
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Message-ID: <179889490501.3079238.8132154307426390403.b4-ty@b4>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 10 Dec 2026 11:30:06 +0100, Ciprian Costea wrote:
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.

Applied, thanks!

[1/1] rtc: s32g: switch to devm_device_init_wakeup
      https://git.kernel.org/abelloni/c/d1cd6ff0fa5c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
