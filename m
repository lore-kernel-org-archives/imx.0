Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755291;
	b=WTeOOJWMtQoLyShw60xVQVdVAYiOaLBKPstP1jMOQk/IPSnIr4Gzcadk/68GVz6QkdtX
	 MRPxOl13sD15yicR5CQRc/BpuH5onHybp+o4mhZqxEp7T45KD2gsQTayopLnzr6eBYJ4r
	 IMo2veyq21i4pPDakrY+RBsJiQrGxf3+qJwzu7kDNRN31hcBz2Z+Bl50xpOCQ/Pus/1So
	 hsJlP+vd+DJjYmzoc74kbf8tjA4Y90yMnoYYOoDKj080cuBHhBwhVzCf6SMprKb2O+zSE
	 I778mAPrp20NK+IUveEW7lySWZZJEM9NbPE+DiOgeCpYGlBx3v9GcOJqcOIfTn7q3Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755291;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=;
	b=XXCoHvBaU+0ytHKulXV3wocHkyWMV6mJqSNmomlbur316KFUqAWk/KKhLOg1XZtYS9BM
	 xfjDQaHLTT7H5jgBhNvJzkCvIpxw2aacSWAHCBtGX7xt/yE+y8UG50uZxCMsfeViGzaPN
	 gd4IEQSiEO1cpGmw8O7r03nPq8w3WW10lF7aufAF4LOSt7JAXmr0o301JraVjhAyr1DLR
	 NfY8pkr6wWecDYjZsAUbq97REOA5Maki3ZM0Qd8O9jdDnX7A4vRD3KdcR1/rQH6ZF+K5X
	 I3gShcmmFc1CesGy+ZbBQ+/dAqAIAPWkOXxHEz5TvxFzB3J9D2G7Ap8LbCRbXoRDKqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=NHrxyONk;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=hHrSrrLA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C43606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 18:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=NHrxyONk;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=hHrSrrLA
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755290;
	 b=b2BCQkZ5QYvKaQzwM0YmhU8DLvuRE6oHF68Pu/Lm45+daRs9cZLPdF7Lbl8CmvfphqCPe9peGk
	  e64mke+zpzzK4ATztB7Nwn5Ef19G3iTvXpgo9QBXU9qjU6deTOLSb2YKHhnOng1OJoUoYuW9ZW
	  2yZ2Dveysj8TbKk4n+8xDnnXWw4AMKd0Vd4NzHMypfz+2/1U0hoTvsoz8f/Oi79nAZisKtQjou
	  RMt+tDnsW3jV92AUfbpFF0pDBO/J4EKH1z+khM6Z/ddeQRG9/o4Ij9g3nk8tbidae4p645kzUH
	  rbaB0+Cc4F+P6InDY1r/AS1Zn5ecrpZjGnF9fisHgRQwqQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755290;
	bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=yHBiQ1RLwEVuDgW1O7IPRe50i7fYgMiTPSO0vt0A56YS41BO/93JkIANAdowJUwlbqr2TTwSUf
	  ACI2fx9hXFxRaRY1f6LY3Qd9ZGeyN/anbIZplOWbEBqt4devkBVhD3gprL6SNuYqPTChUltmq4
	  jo9ECKh0wLJpp/V82d++HjBuW3iT0OurJ3HevytL8uGRPOpcG5OHmnendrGHC4Zk7hUhqih04f
	  C0k5ydkqX/Swb9Mi/JIHLCXqeIWpEojUcFNUwbo4UivxhC1kdh4xGUDvS7/51HUzbIh6076js9
	  HRZJ6CwE4L/L9ezNaK2T6y7KXbGTkYeRMaBVrf2PLvD6Gw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=NHrxyONkAB0HCQdHF0XKLB0kD7
	tk/GWjJ3f7x088U2XRk362hOJkbJJjhA9EL8kOiVNmxN3ACckhJGOH3FMwJWQ7FGxBrcuW6PYbw9z
	yPZLCGcQU+Zm8dr7rWZ4951oIHSc80z6f6ldRKKQkr6iESxzGWO1+tADQ6Bu/XETgU2E=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07u-0000000Ctmo-2zkg
	for imx@lists.linux.dev;
	Tue, 08 Dec 2026 18:41:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=hHrSrrLAZtRIFx+cu2W4GIP2OT
	ZmgjfIx1NxI2IOm9kV8vjFWrHWHmdgsrBLWdxOSp4CnynYhLU6jGkIEotMWbKvYQXpC2HZKNOTn7E
	orCiSS5JVZgzDiqT5HbJqJ6OjEiEMMkL4DwoBT95KTBVz6rmQ8yoVcp7cAwBMHwYA/s4=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07q-000000003zs-2UxQ;
	Tue, 08 Dec 2026 18:41:18 +0000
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
Subject: Re: [PATCH v3 0/3] arm64: dts: freescale: Fix i.MX93 FRDM hardware
 descriptions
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
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.15027484832102166471.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=588; i=francesco@valla.it;
 h=from:subject:message-id; bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/p4WDx/8WR5mrxjFEX1ZiZd7bdDb8vNMq/tSDrg1+
 K9+xXWmo5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZiIfAPDPzU/Db3FT+e/1dh1
 pneC684byT9rdn5yXFy4LTrC1zVP4x8jwx6hv3/PHNp7TuPvgaW2j/oO67dwZ/WxCG3zcXVNdeL
 5yggA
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
X-SGantispam-id: fc849193b05c262e57c167cd5a895d9d
X-AntiAbuse: ID - fc849193b05c262e57c167cd5a895d9d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb07u-0000000Ctmo-2zkg-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Tue, 08 Dec 2026 14:34:37 +0100, Freimut Diener <f.diener@pengutronix.de> wrote:
> arm64: dts: freescale: Fix i.MX93 FRDM hardware descriptions
> 
> This series fixes and completes several hardware descriptions for the
> NXP FRDM-i.MX93 board and the common i.MX91/i.MX93 device tree.
> 
> The changes enable the PMIC's I2C level shifter, describe the USB2 VBUS
> supply, and restrict USDHC3 probing to SDIO devices.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
