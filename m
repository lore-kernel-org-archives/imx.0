Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689314;
	b=hh7aIddAKQi++4KAQ+SVuyP1isJffgmg1fP/noq3R9JuVN7qsN2oLP+bFSlAcOAcnUPy
	 uMfV85YAWdNWWueMLCUZeULQx5n65lCWUNuk+GaWD9RDUzO2ISl1htnsQCCCeZfk76ZPw
	 LQv9gfshBFONPP7XzGET8s0fKZq4GnZq/0iBPf9WjlE/6mTYPz8bEuZ56YX0UnckiENbC
	 48oRQLZ8AJi4TedgRqCdZqqZLhkhFh0Le5l6Y9P45PfGFteeKAmAZPOURCgg/Ze1Thq3r
	 MMZIeDRE8zCrQ33+aIXEvvf5leSCyCzXFM3VN1stkYiaWkYVcVPCCiD/sS9XY/NIWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689314;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=;
	b=qKQGfluk7J1WDrjG8yZNelNOMtUNurh3VR3Se7MyJMUhJo0AuOUz/oVkHhLa8qHB65fy
	 7ZsLARy/YolwnM+KUWU5o/Ugn+qITrXAPnnhfgWPEwzOcFHzsd8m9mirb8B7x36VmddOi
	 ekFlGwqQ4mTdBBSFVhAK7AVFYsyp9ZozI6357Di20+9u+5uR+2jRjyp8KOoJUKed0DCIq
	 pRdxQWau6uJwBOpYdUI+DHMiXezQd/rqkoFTFdJhGojZ1GzRHfUWq4+oHIFsOsjfTsGpa
	 ZyHvF9okSnG0OcUbG3StbcWudglB2Ya3AWf2BgFX/K4R9US5ox245bdGruGGn2U0frQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8783D606A684
	for <imx@lists.linux.dev>; Thu, 31 Dec 2026 03:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8783D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=dfLEZWrq
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 315D410DD03;
	Thu, 31 Dec 2026 04:55:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798689307;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=J3NX6GWbCgNFDX0QX0n1PkPSruWqVWrNOp8cBeQVZHE=;
	b=dfLEZWrqBbhrDV3BLKl2AmwYPP+09o9RsLX3BY22nlPRDFyUFimKGef+VTu2X1Jnua1Tfo
	NNnToS9AQyC2fMVTJUM3xkOCBmx4BemZaDEpCIUQS4M3SM+OD/3tbMDMa7CQnnC5XfYQYL
	67ostgoSkXof9Z/DO97ltdxhLvfGxTKVZLUqHvU8z/fTRP9ODBU7nM88rZgNHhbSY6Fzil
	kpVHE2U3PiVXadcgWAzWfN0NAaJMBY24WuNVjMB44TVjfQTa+ybowoD2y9051jHQapnZbC
	/RwoklXMxDTgGsxFyJ0ZqTdq2+WdGxEXb6WE8w4qEU14hSpOBsrI9oL4/tZjPA==
Message-ID: <f1bc7217-3cef-4f9f-9c42-1f0cb90fdf97@nabladev.com>
Date: Thu, 31 Dec 2026 04:52:30 +0100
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
Subject: Re: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
To: Wei Fang <wei.fang@nxp.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew@lunn.ch>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <frank.li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>,
 "UNGLinuxDriver@microchip.com" <UNGLinuxDriver@microchip.com>,
 Vladimir Oltean <olteanv@gmail.com>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
References: <20261230145707.213850-1-marex@nabladev.com>
 <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/31/26 2:59 AM, Wei Fang wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
> 
> We already have a 'ref' clock name in ethernet-port node. So, the
> name is a duplicate. See below
>           clocks:
>              items:
>                - description: MAC transmit/receive reference clock.
> 
>            clock-names:
>              items:
>                - const: ref
> 
> I would like to designate this clock as the NETC system clock-which,
> in fact, is what it actually is-rather than as an MDIO reference clock,
> given that it serves other purposes as well.
> 
> I already have some local patches that adds this support; however,
> since I have other patches currently under review, I haven't been able
> to send them for review yet. If you would like to implement this support
> yourself, you are welcome to refer to my patches.
Would it be possible to do what Andrew suggested -- add the clock into 
mdio.yaml itself ?
