Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074164;
	b=QPDCe0yVkCj6s3Vz0QbqQw2egaJgYpYjD6d3UXJX8Eziwn+svoUyRT+HLhi0VWd8T6+X
	 +pS6tbYfxWTp/KPHtP3aV4zmGLTGCWpyxWdDt5QbqwmCHECQNZ/D7hnlX8+sjj5VN1OzX
	 y49GCdSpbTGsXYxhv97ghVzWsBX+BbO4GzEVUhKocPcZ5UTe6yhrgKAPSiIwGEc35vkNE
	 FO5gx7egB3hEr+zjfLsa/QCxUaDbuHJj/U0DNMH/f4tp8uh10n1ghdN1Cq/tjbnzHXE8/
	 7MouJgPMT1vjwa77YUamj3c8zznCmRdaMp1242B8j9TAvUjs8hjgclOX1o+VsZyPFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074164;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PWxKk2mQZ5zizL/R7ORMYsxtLDXRNw0GQdxZUl0azfE=;
	b=BZhVfHCg6CISQU3JhnP3RuA//MKkqbjSAeV1E/6emN+WHXYIE4f1P0PDYcjTafDltG52
	 Uf+BESsitmjpBDx0A6hN6Dl9hbHtlGeHWKRM3CiTs4yw6WGr1TvENSoeFUWun7meNKN7j
	 czzaQmFX1s5T/3sTNIjQR2e/2CY8Htt9DS/iyUZsKQhxR8nGRXFDXNUdvexiQcizwPs/o
	 SYpFW0Wm2xFIk/EeYvebPSniTnFi7ZVad9aw/J2GXN6rXPgPyam1eZVxS3RS8x+BdAHg4
	 B1CRYUIV0BZFwVHfE7fvg8gLWndMtFFuGuQz3gP76P7Ygubjvro1E78EvJukym5vFlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6jWNDGl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548AD606A320;
	Mon, 30 Nov 2026 21:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6jWNDGl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933D01F00925;
	Mon, 30 Nov 2026 21:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074163;
	bh=PWxKk2mQZ5zizL/R7ORMYsxtLDXRNw0GQdxZUl0azfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a6jWNDGlgzMz2dCOfWSERA3+OAeYRXJTqfVHyBBaaBgyknvSYFVbDh9d16F1nFBGc
	 Tkc/dZ+zfvruEV2CboHeIjxNqdtNBTgo4j98y+CntxIcMSUMGaY2w117CQNSnGkPNN
	 AQn9B9F5v1aym51dOxgdRQPcQPCnFuDR7lGoiYzguBX99/fgliQTJQvjZJInEZJRCr
	 R+KXgh+Ck9gouBawaH3VgaH0t2MSxv/PLXmWY8kbjzH6PCF3DlFRF02R4kbHMvU0fs
	 ur17HLu2rZgxnriy+juBNETdXJUaw0vEJnGszkaW+u6KRyhbjqtde3pUqELLYta+Ec
	 A7ZWLjPdgAAow==
Date: Mon, 30 Nov 2026 15:29:22 -0600
From: Rob Herring <robh@kernel.org>
To: xiaoning.wang@oss.nxp.com
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	daniel.baluta@oss.nxp.com, frieder.schrempf@kontron.de,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Wei Fang <wei.fang@nxp.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Clark Wang <xiaoning.wang@nxp.com>
Subject: Re: [PATCH net-next V2 1/7] dt-bindings: net: netc-blk-ctrl: add
 compatible string for i.MX952 platforms
Message-ID: <20261130212922.GA2479070-robh@kernel.org>
References: <20261127094729.1061755-1-xiaoning.wang@oss.nxp.com>
 <20261127094729.1061755-2-xiaoning.wang@oss.nxp.com>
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
In-Reply-To: <20261127094729.1061755-2-xiaoning.wang@oss.nxp.com>

On Fri, Nov 27, 2026 at 05:47:23PM +0800, xiaoning.wang@oss.nxp.com wrote:
> From: Clark Wang <xiaoning.wang@nxp.com>
> 
> Add the compatible string "nxp,imx952-netc-blk-ctrl" for i.MX952
> platforms.
> 
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>

Missing Conor's ack.
