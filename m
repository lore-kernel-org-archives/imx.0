Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203615;
	b=DuRtbP2Hxp6Z130YyZkCbU58pDGCeNsYdXOmuZPb28TeNKs9JLrRNOahMPqzy2Fo5AqI
	 7lv4vEfGC9kgHn5NldhsfU9M8tWJHvwxVlmIDw0ayaxv2CNqyarufvRNC+rjlvfMpy7fQ
	 1nIuYB8Cah1aW460NVatlSERl/P2Yk6oYkN+uyZlHkR+oVb7Zu2/z31euY5S6Iln7UTdQ
	 vIBcfulY/a7RWBNGaVRc2lrf1vfW9uiaL1KRjuPpPIw9CLKWt4+5ysD+LpQP2ce5JiCvw
	 +zvWGRX5jG8prwC8l306GcktMH0JQrMwc8vhsyYJ8//+9pRwaCzrZ+EbpogG5yb1ftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203615;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:X-GND-Score:
	 X-GND-Cause;
	bh=NNM83TPCyYM5jzsCCvcMFrNF/x8RFTDWz6QsfjJ2eXI=;
	b=GUnKL8GLeEaaMCF74RSTz/ud8GZa2Fygq0miwtrkr7LPJH+7bHXyuCqlzjo1TnAns2/o
	 twNoaYCNwABYn/fo9UAtglDF1iPJwFv+658d9MFszO1Dg7nHv275j+6s15Aq2O0Ig88Ff
	 Y2xcYMGN5m128RvH1zgnMAmBWWZmijuYvrcLP/Mz9nKLBY9ZNQUhnwLc9R7yxaxdNvetP
	 iiJgeAlahLvej3NJtfUPZuS1+BfxmVkEWDuFDXq912X6O2PioAGvY/nAv8xYcpluAiylT
	 yEYQ6xj3n4bUy70gOY42W8XxbvJ33s7ZSpczYqAgjXDrF1EPu32fFqB4o6iRY3uU5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoseli.org;
	spf=pass smtp.mailfrom=yoseli.org;
	arc=none smtp.remote-ip=217.70.183.194
Received: from relay2-d.mail.gandi.net (relay2-d.mail.gandi.net [217.70.183.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1CF606A323
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 09:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1CF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yoseli.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoseli.org
Received: by mail.gandi.net (Postfix) with ESMTPSA id AE9763E80F;
	Wed,  2 Dec 2026 09:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoseli.org; s=gm1;
	t=1796203606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NNM83TPCyYM5jzsCCvcMFrNF/x8RFTDWz6QsfjJ2eXI=;
	b=IwKg6+Pz0VEhxLFATWJy9ox7MWFCqZt1+okyhlY9K98ocqJrX9TMQAKubaPeJTf0jxFFKy
	vTyol2I/lCBtJ0HDfIGrXP/3HQFWJ+OJXODXhDku8OHnWNfHs0MSOYT2ptY+yV6ChBOz1k
	zgrvuh6H9V1uOQn4K13FYOEmJ00/MWxKZtKZ4FubL1hhWvbtwuqMRDqyvWvl4n27PBS4OB
	T5QFjTr+rqXi+rDjNqXX6tdAEOXdeEB2esjPaSskqpmpbhLm/9eeu9ff15pxoX+7ziTs91
	WkYaHowz5zt7woCsGVBk1y2pOojd4lVdlI0odRSKubrY0K05gbC8HFRBR+ex2Q==
From: Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>
To: Angelo Dureghello <angelo@kernel-space.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	dmaengine@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 00/10] m68k: mcf54415: fix ColdFire edma-related issues
Date: Wed,  2 Dec 2026 10:26:45 +0100
Message-Id: <20261202092645.2315294-1-jeanmichel.hautbois@yoseli.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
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
X-GND-Sasl: jeanmichel.hautbois@yoseli.org
X-GND-State: clean
X-GND-Score: -100
X-GND-Cause: dmFkZTGNHv+5qR+P6jV3HnHYOQE+Jk1DA7/9zORmLoMUfHDK/qLB8GlbCue6jSG444mZ/m6WoGhckA3cda3GYXnMr0gehQ1BpapnY1BVrjKun8a9xOWnJ2H/TQvJKm9ZmhwioLzgdH5DSH8fia7YfKlXylhq8HRPsMDamL1mB1zpY6skPbQDGqgYCdsrSRA4iFI4dADEiV1R+CDIe9GXI2g6ApT6gtNh6VHJdKjQHRFypzsM9M+PLWA9E47S/z/nK4FMXFl+BdFsjBPyN+ut5fdZEm/oj3yd2QwXH4lrlqM+O8TgWizyCkF40tNIU0s2+DytsM0Ixa0viHSXqM/11oBL1LDvlbmEyon1UiYCwnYQBJlPWrYtn6umtEwdyViNp3RQARFNNAMiRYPeWKku06TPiq+fcMDZ0tRNzj4GF6b0t1IeK9KP9rOafy+3UHO1RXqkwls0aHuqR8FYL46kW3vnBABkWyh4a7jPXsRzflBTcyYwLFp9OHLgox9o0n8z8ZXv9bD05iV/Mgs5cIUQO4tG0CtgUJ23YhtYOf2N59tx8NNn4slbRtOZaNUAfYyNem8x+bF5k06C1agNRItDzGka5bxF9TP2HkaIm3a4UgjmUOw9Dav5mZzi/FCVnMhkSdECM0W3aaSHJJJw1Hfo44eWGCSUXmvlblU9TXJSsPKJb1HCmw

Hi Angelo,

Thanks for picking this up, and sorry for leaving your September question on my global pool thread[1] unanswered.

Part of this series overlaps with work I posted earlier, so here are the links for reviewers.

Patches 1 to 4 follow what Christoph suggested on that thread: DMA_GLOBAL_POOL filled with dma_init_global_coherent(), rather than arch dma_map_ops. The ACR window that keeps the pool out of the cache is the part I never got right, and I am glad to see it.

Patches 8 and 9 fix the same bugs as 3/5 and 4/5 of my dmaengine v3[2], which Frank reviewed in June. I never sent the v4, my fault again.

On patch 9, one detail differs. The loop still clears the error with EDMA_CERR_CERR(ch), which masks with GENMASK(4, 0). EDMA_CERR takes a 6-bit channel number (MCF54418RM, Table 19-13), so for channels 32 to 63 the write clears the flag of channel (ch & 31) and leaves the real one set. My 4/5 used EDMA_MASK_CH(ch) for that reason.

How would you like to proceed? I can rebase my 3/5 and 4/5 on top of Greg's readX()/writeX() patch and send them as v4, or you can carry them in your series with their tags, whichever is simpler for you and Vinod.

[1] https://lore.kernel.org/all/20250121-coldfire-global-pool-v1-0-382a7235c2aa@yoseli.org
[2] https://lore.kernel.org/all/20260625-b4-edma-dmaengine-v3-0-44be00ace37d@yoseli.org

Thanks,
JM
