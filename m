Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396543;
	b=3tYu9apriasV/ZS84nuzoIp46gzOu2NiTx3XLhBJlqBvM0SyUP1OV1eKxD1iSzBHk7TU
	 VbmzaY5pyKBhONazCpHe5Embk1kUS7RtiHnJbyYGaiRz3sxygjXsidMdwInoaQQXncggy
	 ULnrIBVGkDm8MWEcw/JCJ1QEwUqRDFWgV29yCB5sTBqwogyOGqA7S0NmrJ0KUrOlNQiBa
	 kDyFa7nqZGzwf1SHGlhkq5Vr0Vgo0AFJsDgcfe+wp8Nhu7i5ewtjhnS5wiqdhTZHiefWz
	 B1FEoP6EB7aSkHKlwyccMRpWBSEFg/E7p44+Kr1gjU74eu4bnXy6RUuD5n26CYdfqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396543;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=tBiRqkB3I4TF0/KFGa8G2WlJqhdkATF4AgpROR3LOhk=;
	b=cLJ7SpFn5J/vrbeJSAJ2UI1GnWqbnopdf8DdwzlUbpHyhc9TiGjQr2e/dmBhSoO1Kn9Q
	 s4x+qsoEBVcjl9563WZhMGxwCogNrj2mRgHUr6voBn8hWvEqA4/En3y5ply2Yd33BrM7C
	 vaT3+19tppRoVqw2gIGjICj1Q64LgGj+PGQtaglduOgvn5wzeq2BKitbegjBoEUVbeM78
	 LsHnhikFRBEpYrIQCxRS5YAlhKvNjNPaXn7vZ8a58Met4GXyjlCnjdN7XVTBIyhh5sgaE
	 tTZ/hZPo3odx+pFr6g4o00kTOesObOdb3NDoEPjJl+xRtEU0DLP5pAGVtwiAV5a5u0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=fcNu+Jad;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B72606A31F
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 04:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=fcNu+Jad
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A29710393D;
	Wed, 16 Dec 2026 05:48:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797396530;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tBiRqkB3I4TF0/KFGa8G2WlJqhdkATF4AgpROR3LOhk=;
	b=fcNu+JadqmWSf63t/xyQHMfkDNGGi8UMz9GzjREHMdzX3z4pYe4YipYYna3+vGUtWrNWuE
	XMR4O/Hc1s8q7nxQzfwLJM84wy3TE8Wqhi2024KtRRuLC/jdbUQE9QJVvI4R2SceFW7t7M
	TMP+S4h1X9/OnTNE7MCl291f1XwO0UcnpbJX6Np1BYoss+0oaSkQ9U5tTcYCqAZBPK5ceW
	p7/pSFkAYt8xFwohH8EUemCNMalABD7DcXLRuDnfei1nNZwjjhHs64nwkv59V4R5C6j4Ih
	OzfEToFQCJg28ENZzMauXcATBEDxcGCnuq7pfLrRPX12Qgw917ms1i7EIgmiPA==
Message-ID: <06b58930-1908-4d3e-8bee-63dd1787ed68@nabladev.com>
Date: Tue, 15 Dec 2026 16:24:40 +0100
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: imx8mn: Increase KSZ8794 RGMII TXC DSE on ifm
 VHIP4 EvalBoard
To: Frank Li <Frank.li@oss.nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, Fedor Ross <fedor.ross@ifm.com>,
 Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 devicetree@vger.kernel.org, imx@lists.linux.dev
References: <20261215144632.172160-1-marex@nabladev.com>
 <ayFUHj_b-iigrYSF@SMW015318>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <ayFUHj_b-iigrYSF@SMW015318>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/15/26 3:52 PM, Frank Li wrote:
> On Tue, Dec 15, 2026 at 03:46:16PM +0100, Marek Vasut wrote:
>> The drive strength on the TXC pad was set to the lowest value possible.
>> This was a workaround for U-Boot. Because of the missing driver in U-Boot
> 
> Does this dts shared with uboot?
Not yet, the U-Boot support is going to be submitted in the next few 
days (or weeks, when I get to it, I am flooded by mails) and then will 
use OF_UPSTREAM to use the Linux DT. U-Boot KSZ87xx driver was posted 
recently too, so U-Boot will benefit from this Linux DT side fix too.
