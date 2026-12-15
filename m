Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311124;
	b=iAe+HDEsBOrI4yJ7gEbkzWrtuoPO6TO8HVCEO1P01dRbHFHjTEZLS6mNFR7VGiZgO+PR
	 FqE0G9YJjVYOO9uoGC1yfXwH/keMmf/ZJoLepwxtbz4Jqvb1zyfx2jJLRvxvc7CHzySGO
	 Yi6oTstQzLCsSP3yQQrzQPwCew2orl4LRskd8OtLPlycUb0fXSEJGIELH4gVCQ24fIDSb
	 LltCKAyDlbZIhzs2JCznE8mt/gax8VIRrhAUKi4hGOcs72Iqm1pfzQHvrc1jADrzy+vcw
	 /ecJ/QSTcr8EH5D10+DPqusO0/8gtqqpsZjtpwn134TbWtjhVhye0Wj5LHcgMl6j8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fhAR7WdwFlZ+WyV/0K7gWoIOT7noXbI47TKeGesHWds=;
	b=J1INp0vRefYZt06agWpNHGRzG02u641FmrUQv4ZIj2JDxyAPMNG/X+i9EcxGseHrcKa9
	 J3yPF7JoFCXRu5mrtwj/RMKP2stY/qpAv2rSEuVeEuJ/cX2sPlfgWVWj/IJqutvOjlFvx
	 frdwfUN3/WwoP89dI2fMMa9EfDgL5Ip1sOQktsGm/j8RnuIMinyv9PwkfPMZvXS9+m7LO
	 PZW/r6AMPe7BqKPCjG9Q3+qGNNg7V/2YMZ6cEUT8i7DrNUmVCVkwH4P0WDZtXANU1d9Ye
	 UlqurJTFLcE9Nj/AYIFy5g+37BBIIXZIger6976rtXkKYCFu8zCjrQz3r75MDJlnkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMJ4dFtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879EA606A31D;
	Tue, 15 Dec 2026 05:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMJ4dFtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624981F00936;
	Tue, 15 Dec 2026 05:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311124;
	bh=fhAR7WdwFlZ+WyV/0K7gWoIOT7noXbI47TKeGesHWds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AMJ4dFtSMULdhhSg+d5tSzEQaQW+s10ESGCIF+lc4j6n5R23tWlotSyPhhZvebDm3
	 4XwwmBlKByKC/6THRac4iq835Iy81ovWP2m3bO/GVeNkGtPstp4MXUoL/tr7WhGaxs
	 eZ8gp9Qk8ww96Zi9ZnVWOCqhKNY5Vc2vdc5AwDh7PdvwXr37kQnKZ5nzISy2OG6Bft
	 A59EKqJOVIR2SVqs6oIu59OOufy6WniPDYaS+gf3UcejtUNYWInSqhn+enObKFZqdl
	 xiVnFXmJHGhP5PAuqrYD7glzbv2HB584dNzh45dHe0LPtChfaC/UxkjYuqzYYqEnS4
	 T043QIxxacyQw==
Date: Tue, 15 Dec 2026 06:05:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Guo <shawn.guo@linaro.org>, linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux@yoavmoshe.com
Subject: Re: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
Message-ID: <20261215-inventive-vigilant-dormouse-6f69ef@quoll>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
 <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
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
In-Reply-To: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>

On Wed, Dec 09, 2026 at 09:53:49PM +0100, Andreas Kemnade wrote:
> The clock of the timer can be selected, to allow that to happen, add
> a clock with the name "32k" to give the possibility to alternatively
> wire up a 32K clock.

I do not understand this explanation.

You describe here clock inputs. Device either has given clock input or
not, but it is not a OR choice like same device sometimes has and
sometimes does not have.

Best regards,
Krzysztof

