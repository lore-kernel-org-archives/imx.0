Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648778;
	b=bsIkD9cGysOyJqYqa5wTavFiTfTjmzpbo0tjRuDE4q/kiRooM8NPQmKld/hp3xU2J/tZ
	 Fe1N/OGp07S3Jsed1oP1cMRGHTI0/glXSA47V9DORzJTuX2jVLtR7+RLxZrRrNioKUQ7F
	 F+UkExnTodsUhgtFsYfL+HvIDe+GGVZlwS0rcMAPvnHO+sX28EphWUhUcOY5MsbohYxh+
	 RKS+8XXrRd4jVmDuOdEdEya+3WigCEU/iEGFJTeYjGk/W/biLVVL07cg243BjuT9Iq+GS
	 fiogUfanuAASk+ITy9r9argadf+jyjxQhmlN/nCSIkb8LynR62PHcXqkDq35NwVeUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648778;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=KIiVe535EsouBmqLXqI+EqS/byf/sSKlAuo55+Nulrb7YT9aCM3LHg613voZ1REEF7yR
	 GkhhVH3+WETfThfowYEXMVzZHNw/fZsI8wLLN3M5zy+ZGCHNxP/rJm9e7Wi4TSQ/Y+GuC
	 vveXTNmnRqtG6hAH7JepcWzPbdR6FcW8eex99KhXfNWvqb0jAF7WnBAfpzfRiLzgq3DQl
	 zMmdTsLpHunJEve4WJjsB968h2hSH2g25RuvquGlduzmAz1uita2iP1/rZrDr3SsjvfGG
	 FHpHlxjrQwOMa04YipyQmc82MvNtbtOpJO0NQgjFZo4gpfkE5b20yFlnaQWsJcA39JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A840E606A683
	for <imx@lists.linux.dev>; Wed, 30 Dec 2026 16:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A840E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=c0r3201t
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6021010C6BA;
	Wed, 30 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798648771;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=A5UNmocZfKP/fcT4sqXTX42qkzu9iqwMzpeQ3WWk71E=;
	b=c0r3201t1OPdWPC+peTu1YjTvhkgzIlSiJZCL6anJTl8ZKENDF3CePufmPx8jv7IcQaYhD
	hMgofI9qXqYqrANx2PlrZ7z0WEcz8PlfA2khWTNZ5cAjNDbl1otGrWT4P3SaAKzNp1AzBS
	Nj3LTqAgmH+BofSkZEJ5IMT4vmaXFq/iheeAFVOLd/ewouYrZ/5tYVEDPCLV/qu+EpDt2D
	tMHbNi+m1J9VWgWQBKPolj8zSWwbCfX3+68JbBZqBqsLCY5VfyWCURxXk2YYJqB/fdnBDP
	zS0wkIcpWf0/mO293Shun0onHx5R+ejrQdGp7pNs33zdk5rlH2QemWNCOvwN7A==
Message-ID: <c146c8d1-12d0-43f6-a903-5c1e573898f8@nabladev.com>
Date: Wed, 30 Dec 2026 17:39:26 +0100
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
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Clark Wang <xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>,
 Conor Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Jakub Kicinski <kuba@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, UNGLinuxDriver@microchip.com,
 Vladimir Oltean <olteanv@gmail.com>, Wei Fang <wei.fang@nxp.com>,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org
References: <20261230145707.213850-1-marex@nabladev.com>
 <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <113e9340-f8ca-44fd-b437-87e74b9380d5@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/30/26 5:05 PM, Andrew Lunn wrote:
>> +  clocks:
>> +    items:
>> +      - description: MDIO reference clock.
>> +
>> +  clock-names:
>> +    items:
>> +      - const: ref
>> +
>> +  clock-frequency:
>> +    description: MDIO MDC output frequency.
>> +
> 
> mdio.yaml has:
> 
>    clock-frequency:
>      description:
>        Desired MDIO bus clock frequency in Hz. Values greater than IEEE 802.3
>        defined 2.5MHz should only be used when all devices on the bus support
>        the given clock speed.
> 
> Why is that not sufficient?

It is, I missed that.

> Maybe add clocks and clock-names to mdio.yaml? They are generic
> properties which other MDIO bus drivers might need in the future.
I will do so in V3.

Thank you !
