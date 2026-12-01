Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108328;
	b=FQAJxFxqRNARW7+PlJqQq6NVNtUyrRpRsdrPznSWTqITix7IraJ2N5ozxODQYWbizM1e
	 AgcLVKl1vvxMuMolflz6q3F9pUOrXdwsKrS4KBWN+pL9IYGqP0sKNX20G1KhgCBKvTumj
	 dxsxVpmCL07qeVnkHqOkGpa5T4q4Dhp5WlfGSLK+l9QqnxCN+/kAZAsZaCpGVu/DCfJiz
	 r+piKo02VtggaGNjt8GpJ++tIIeSUmeBmHBf58QFHJypk5IRSbhQQVRDsnp6qdzYIrahL
	 HLMpOhynQ1W/xZ9GwjrOhUxERSBcoH1JZlb2wbslzaS6E+vEUjE5I4Hcyjzyh+VlE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108328;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dkT5NtPmtNVE+5WZgo86ioIuL8/8hO/cJDx8L+2ZAu0=;
	b=u3ymPyTzQzl8s9+LhuXGQRTm6+nrHUWWYfNOENf1JYEmn4XB4GENuF6kr2omsqH/6zkQ
	 JvKIXDs6SkoggKryt6oPUqsMtd1n6GbA3wacyCfSVj/oLxTcl/m2nNxSt4ouaiSvvcJE3
	 gJpYoHnvHZWodW2wl/ya6+IuLFefp4/GZ8I7mT/90LyYMXexuZFItTwDD1/Bc4pEQ7P1h
	 CocqcdyKOp603Mx6dYY1yLYJu9HsriPo1wsTy02vKeDk80z9eLUpJT+O3OYxt0AiOf7Pz
	 YalDUjNnA6zJMZAtwWBGL8qCaHfQMFUDGfbrxKl6dnr00E3IsZMVqzKr9LdZg4b0YcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5174606A327
	for <imx@lists.linux.dev>; Tue,  1 Dec 2026 06:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5174606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hDeiVxv1
Received: from L30177.local (unknown [IPv6:2a01:e0a:ac2:22b0:cc6:2dfb:42cd:8026])
	(Authenticated sender: vjardin@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 74EBA5FFBA;
	Tue,  1 Dec 2026 07:58:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796108318;
	bh=5GwoTCJnxV/KF/JmzXaP0F7aFwvCJMcJDp24ZD5pURU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hDeiVxv13HMpUG/7WNlkGuDNQ8TpFmeqNkdoQdHweyqOnY5X0erVkwT5e5Vf0SGq1
	 rugKm2ElQL+ZOt/oVzof67xQbiH8h0mqKrsJ3lQXvm8Url8UtIP7mIAagOxOSPRG+3
	 HYYlM2kCv0W2w9N5wCwWmUykLescLqbBAOWSv7T61a6MzgeutX00hFheftoqokzSih
	 pdoUiOs9YIHoK+fiCg0zZrLivHTU9S3SE00D+6y/OWIZ03mXHW39UQIdzjUAH90SOC
	 D+myxyCTrZsPLI8JaP9E+AzER3BeqjY2pVNoCtREHURBm8UfkulDTwleAWvOgrl/ez
	 erdcIw1PYDQKA==
Date: Tue, 1 Dec 2026 07:58:16 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Subject: Re: [PATCH v8 1/6] dt-bindings: pinctrl: add the NXP LX2160A RCW pad
 mux
Message-ID: <aw5wCHLjc9fFKQjq@L30177.local>
References: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-0-d01bc837593e@free.fr>
 <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261118-for-upstream-lx2160a-rcw-pinmux-v1-v8-1-d01bc837593e@free.fr>

Hi Rob, Krzysztof, Conor,

> Once the review is complete, can I merge all patches except the DTSI
> patch through the pin control tree, i.e. does it have the right ACKs?

A gentle ping on this binding: I understand that Linus Walleij is
ready to take 1/6 to 4/6 into the pinctrl tree once
1/6 has a DT review/ack from one of you, please ?

  https://lore.kernel.org/all/CAD++jLnRWZrLfyBGGOikx_eeYXirahuB7E7yuDhB6KoSAQoA5w@mail.gmail.com/

Thank you,
  Vincent
