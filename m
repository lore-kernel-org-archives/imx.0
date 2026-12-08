Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755292;
	b=spFDzkOUitBAfX5+tggGn2xSP/p1H6lVt1FyqK4OEi9WCKeKJAxA8XEtOVpgp4At9us3
	 a5j1zf17wrGuPPRFIVOBYUIIZtFSanYXO1qae+4fq4QD6hK9p4eHI/pdACzQMvrFVFHCN
	 fzMG2oOnVjVOrOzRSHCSPNmVBXRllOWPPf4DX7cS+P1dVO8GGKeJ5BMrWtU4D0flEl0Fq
	 sez80mI0VmDq3LWUTLwprrPFf6EE0+hE3yaYHOASO9HxML+kgE9DS/NuQST88yosSCV31
	 M9BTbrG41pfgju+f0uhr1FzCNdnZ/Ia7tp9l/rcdkwwe9PaptMc6QbRXSuzdRiSgjMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755292;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=;
	b=ep7OQ1ifOAa7IZUC4t33eJgm+d5pdR0d55t4txhf3ts5CMUBIqMtp+ivL0uWq4TPueU0
	 Rq+eSJYDXURiQmuypO3mnof0WtVNQgkXdubNLqZyAoW68jho3DwiY9cJ1Maux6K5W+0OY
	 aTjY3ukY2ADnMsWGPLod4omkFidqQOt6KomDAV91I7AMn7IGZKK8pNDwl8h7R74muYDJP
	 xyl3zB9FL8u1G+VKPh9Mh4ck1WWfpEl0go3fnJQrCzCz/d6NlVsL7UiujhT9NJf2p6z8D
	 54vaaF500pUsR6a76CQKvJZe9M3WifOfDPy2hBH74u0+dOZr4u+byvOyh0UwoafNYqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=EpenGzfg;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UOWt5dWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AF0606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=EpenGzfg;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UOWt5dWE
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755291;
	 b=xteaQsTvrPubtTLdzrbzttx1wVlsgB21jlI5vuUqZQcX0jDzs7w/25bbXVi7ua2Npok7+CfZKQ
	  fl5R7HvE0Vt1cbpQ2yIxHckKPyxZHYQeHZrpAbwvWuAkVenuu5D2z7Pl/1fDv76/0FKPs5gKPY
	  SUeejz+uXyVbGn60ROpwnWTTj4VFaeFoclxANrtjTqGe+XdGhc4l3dqB+w2pkINZNmcDVr8urj
	  U8e8QIJFLrZReAwnaXuteZRhvUREB73PUr8dF0jkN4ETFMGmRmyvWsCaC00o8pyDts0TnRuQRN
	  9AsrbLIAyhWmNg8elItReylHKia5aLZXGYeAgnoFZMcUgA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755291;
	bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=olR/IPd7rYusLYh1vQTE4frVCJn/myYuBnjwKYZYCIcApkoXlm1YdnX2hvM5JiP8HGnbm5ToBA
	  uUy+YmDUh2aE3Dz8kpFKpwgxfgxmOoVV4aAR67yC8PZyUgx1T4szN7DW0QIfmqiMHinlnoxxRM
	  yw5OwD6FJAWvMiUKlLZIorj4eIY5e9RyPXkfHUwhtkx/WDWF4WGaHxFdt10qnIsSPR4QA6ZzZM
	  ykDuP+bSMTlsl9i3vXRoAdJvlefbwLIW5exEUtUjHmperiWEMC3UKz2r/Zyq4lueyUYDmnqBHg
	  JHDdVIR6oEueF8IpBqOdChdXkb1hk9YcTkzC6zM7PC6Bag==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=EpenGzfgRiNUuGxNjR4S6bmuAv
	JW06gEK61+TqUMIAaQvAplcLC4RNNL3AuPZEra+hZcZp2Tev+gixGprQCKF2fNPAoBak05iF9W0gO
	B1uckIQMIIrWc3AoOPB4rgnCzCZwVukMNOfwNpJChnzqei/F+ifcKvOgNRRJ8g1ROclM=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07v-0000000CtnT-22V0
	for imx@lists.linux.dev;
	Tue, 08 Dec 2026 18:41:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=UOWt5dWEwNFsu/hPtVvrSpaMTg
	VWJkfczMOCgw46b2K2ZJTHV363cpSFQctgiVINctN4gql10/LxqLfa9nd/tyYLTOhvgHcBme/W8A8
	/J+xm1b7CqQJbDLtXjiSQVVdWhOJmD6QTqdfh9OlemNyjHS1Ehc6vhXA2TLCvcp1TWGI=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07r-000000003zs-1a6s;
	Tue, 08 Dec 2026 18:41:19 +0000
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
From: Francesco Valla <francesco@valla.it>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.11882690463236409236.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=465; i=francesco@valla.it;
 h=from:subject:message-id; bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/r7yyg53NypJaTlvEvC+fO7z7+NnX+tZKCitzslfq
 /9EiWlLRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRW0EM/4vijdf5HHFY4+Az
 OYxj9kwV+Vf7TBffVVt3OjNdYlGLzlRGhkMG15clNjOH3FxyKl4/NiAn+c2Sq59+qaw17srdd1K
 AkQMA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 69bc3aa0be36bec0f4405f2bc624663a
X-AntiAbuse: ID - 69bc3aa0be36bec0f4405f2bc624663a
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb07v-0000000CtnT-22V0-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

> Without the PMIC's I2C level translator enabled, probing the GPIO
> expander fails with input/output error:
> 
>        pca953x 0-0020: failed writing register: -5
>        pca953x 0-0020: probe with driver pca953x failed with error -5
>

I assume you are booting using Barebox? I did not see this with U-Boot,
but there the board setup code manually enables the level shifter.

Your fix is indeed correct.

-- 
Francesco Valla <francesco@valla.it>
