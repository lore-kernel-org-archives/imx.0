Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431659;
	b=SJipcvYD1TPZyKwc0wpmZPOSyFisjwXU/tUCdViPMDel3RzTay2KqCsp7RU6rQu4wktP
	 76Cl2E2HmL1NivnVypUUMcFwMVGdk2jNsl5ZEsNWdLkkTCaqvpJ6omhyge7xuE7Dll7kc
	 31igTi5q5f+vO3oHev+JjOXumsXnxVcsVZ7JOxcxukZrt+CpeTB2n8jfqXLMW19Etjg88
	 sjFjsfajHTGr3upA5UKZSN97aiUW2DmonR95t0gb5ngD8H88+NfqheK2seO1s4QC9JGMO
	 KVqCivKriaG9rDk0Yo7YStPP/jVJnvE3aInr7gAXgzMcrvpPzyEK4jMERcCe/HMxs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431659;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=;
	b=Ql3+1XqfGSJWfCpUZUyY5XVciFqIflFf4HxXaynsZwmArWT3NT+5ElJ4gaLccKS6c/fO
	 KmLUR3h20lWTD4u/lTMz84U3xR13yyWAmO8rwpfU4xVrROM6K247E8GSlhTZ9/Z+1Wd91
	 3L0NR706Kz1XEBOzw043pbZuMSZ40EsAzBiRIUG8ebmMbfBvTHa+0k9sMtYiKCMOKHjJw
	 d8HdybRhCOxQBERccV8ZtcBTbWzxxmHItseCx3bCsbuf3cvcP5Y7k2/t/09n7PYIrr4Tq
	 K9/IqZCuEZSk0HA/KaI0F79Emd2KBL+Ur26aSDsPvnMsDQ9F2CXxzfh31YorEN/XgYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=DUJvBsy2;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B4606A31D
	for <imx@lists.linux.dev>; Wed, 16 Dec 2026 14:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=DUJvBsy2
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xdq54-00000004szl-3Vkb
	for imx@lists.linux.dev;
	Wed, 16 Dec 2026 15:34:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=; t=1797431650; x=1798641250; 
	b=DUJvBsy285Je/kcp6k9iGs3JHf23et9taO4Dz5B7L5hHZZDj0YFBItW7am7yljI13WxpmU9uAXu
	9Vc6enodnxl8nv8BICg2U5p1Ut1uTimyt2HfrRQzSZpcAL2wKrHwh8v0SsoJUmBPGawGF8WgCUYDe
	d8odyCxKTxvFE/n7pAMbV4aKvpuqMw42UEVWgCXu9lsZsuctQL6IJTKJjsJJSr5VoiB+ploqNcqFZ
	AcXsEb+kNRkyHd7ySHDjOQrkR+o0NBoYmm5/Ao9a1uome8HwBGrjAwvFvncOu1SVTiEfqSo3BWBSW
	a3CeUesca5SzZuAlOqR7PHgMySQz6mtIlONQ==;
Date: Wed, 16 Dec 2026 15:32:39 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix
 Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261216153239.4107a2ef@kemnade.info>
In-Reply-To: <179681574315.43862.5332645907446183833@kernel.org>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 13:20:50 +0000
Lee Jones <lee@kernel.org> wrote:

> --- checkpatch.pl (1 issue) ---
> Line 497: WARNING: DT compatible string "awinic,aw99703" appears un-documented -- check ./Documentation/devicetree/bindings/
> ----------------------------------
> 
hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
end mess up with the parallel submission of two drivers for the same chip?

In general before doing anything else, do your review comments indicate that
you are fine with having two separate drivers for AW99703/6? Looking at the
diffstat for adding AW99703 support to the AW99706 deos not look like much
similarity.
No strong preference on my side. But I do not want to continue into a dead
road.

Regards,
Andreas
