Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775718;
	b=qEz2jMdlqzm01O70Kvd8fR+wFYIOT2u3B0RJfYyTsi+/P2EKvRjGXYH3d0+vrKsD1w4T
	 zX2I5HFQyZMKo38INlPQr6pwW/NspPKrIPlvlvNzIvNYMjFvcu8StPC7DrPv74FvuQ0ET
	 PNZQKwFT7QMPW7/HambTr34+3o5Sio2zj6wmUd+3Ewt5v6ALFPEuOEeF11ItYl6ScQXGR
	 6QqxksrorHvSLLbdWREXpog3C7iRVpIgv0veHX5eDrtmXXYVpQ+GNHQ7LeB2/4t00sJjS
	 QAX1N0XwjonLKCrByhYqALayK2/hAPbpKku31owkRn3NzLD8U2rthHoBw2/OV3bsQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775718;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:Received-SPF:Received:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-CMAE-Envelope;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=;
	b=0RskBbIPH9fUo2Fge4JvJmcPtJHyGTPOgzZSueZqxWidb3s8Fu8XP4mcFq2VibGeFpsg
	 POVTE1+Iv5kvxcI/NTA1AlZGuZgWpaALpWq9cp33pkYEfgVHW6W/Z5DlqP3BObUtgalIH
	 6fKQBWo10pXl3RfG4kM/2RuKVSsQ1WFRuHksQjtazlcpCPagUlflazuzdPjRuguBnqr9t
	 Rgo3AywDZXuY/JM39Nd2pUx/pU0xhaBEoznE3jmQZsk2t8/DRswM1wOYvrTwN+ezcKi+9
	 AzGwYXXO4lxzzlaiLSXvJbhlvTIFtQe1JPwBWWEsVZudxjzAv2Jmvn6ah5cbh7PEWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ronetix.at;
	spf=pass smtp.mailfrom=ronetix.at;
	arc=none smtp.remote-ip=92.204.71.142
Received: from sxb1nlsmtp02-01.prod.sxb1.secureserver.net (sxb1nlsmtp02-01.prod.sxb1.secureserver.net [92.204.71.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18A5606A32F
	for <imx@lists.linux.dev>; Sun, 20 Dec 2026 14:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ronetix.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ronetix.at
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id fHZQxxsJztq6lfHZQxYGpa; Sun, 20 Dec 2026 14:07:28 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=Rp9QvymK c=1 sm=1 tr=0 ts=6b27e120
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=fkjSb1Irf7jxrpFrZMAA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 1C519CD42A;
	Sun, 20 Dec 2026 15:07:28 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97A2812528;
	Sun, 20 Dec 2026 15:07:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797775646; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=C591jx3KhrfyM8xGSEBSH3oIQNIooUIsi6U0qsK1ZnM=;
	b=ErwCayUJjTVmvM/KP6WnukXyb5LgOmjJubrsG5ANsZOF1lwRvcruuiOBImhSipBgifLExU
	GHj+mFCkxerCmNOdxrvRiD+nYrMcXDqAvyzynOk5EdUc+kT60XL0dchjrxnOIBY4ZYOhg8
	WVyzIgIZaelPMgI7kDQvXIIcgs9Iw3NAW64Ac9Ns7tVT+WmeXHaxJG2v+cF+HTWbWIzjRc
	3N6sWO1gaVuqXiCpFqDC56DhNqh4JvRMHQUckUXCSDM0xFB1a//vOgU4wy1TV+4w3nEbIe
	i7G+m74tF/swpyWeTYdvh39aL9Vl+zmtGxLFWnGeWKLYwSAui0LXNfXEsj2vhg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Ilko Iliev <iliev@ronetix.at>,
	kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: freescale: Add Ronetix RNX-iMX93-SMARC
Date: Sun, 20 Dec 2026 15:07:19 +0100
Message-ID: <20261220140720.2558190-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218090155.931001-3-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at> <20261218090155.931001-3-iliev@ronetix.at>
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
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfFH2OgxtTU9pNq/OpW98Jh/iuDE7fbXvX6aLEdq0sb+hBmYxEU0r7o9HdA1mgTslfktIRDdBIWd+oIXkmSs3zmsl3XynnFKTId7yP+9fqijsJ0GoA75q
 2crHDHqB+9ggqvaktb4fyfrFV19QxRWWvHLO8SBgvMQrWm7Qe70XzVFUoB2DlpJNO0Q5k7/0UuELdzRF+kEpIEKCKBeBU/smDJO57GL+PrF55NFFIQFuJ91X
 45YQwTBA4qnvYLuftfPW1YK3uP5G7iqU6o9DZzvjlDvpAGDhBV4gm2gqTJVMBCL37z0kSy8qlbreKjAF8P4CsHSx43AakHo2vVMsRUAXADt+AxTrnMLVI4Ud
 nJvArGaSMlvWJVsrCvaYPJk30iDp6GK0GiwmNOrq+iUJNpniyZNTtd+nM/Jx0QWmUdkE0MXlAbMl8edcs9aPo9+3IlbLhXLn1+K0KY2QeG+157uBcvoPcVQf
 pSIsSmzgT8FK9TZJaU8S7O7HQPV/h5D6nitCDxliB9VC7VIKDuqpJXMt6J4KMU6+tBb80iaavw1av1K2CcJiNxI+ZX7ErkUJgylE+A==

On Fri, Dec 18, 2026 at 10:01:55AM +0100, Ilko Iliev wrote:
> +	pcal6416: gpio@20 {
> +		compatible = "nxp,pcal6416";

[...]

> +	pmic@25 {
> +		compatible = "nxp,pca9451a";
> +		reg = <0x25>;
> +		interrupt-parent = <&pcal6416>;
> +		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;

A second SoM variant showed that the PCAL6416 GPIO expander is not
fitted on all RNX-iMX93-SMARC variants: the variant without WiFi has
neither the expander nor the WiFi module. On that variant the PMIC
never probes, because it waits for its interrupt parent, and
imx93-lpm, which needs the BUCK1 regulator, stays unavailable as well.

The pca9450 driver works without an interrupt, so v3 will drop the
PMIC interrupt, and with it the PCAL6416 node and its pinctrl group,
which have no other user in this device tree. The SoM .dtsi then
describes only what all variants have. The expander can come back
together with the WiFi support.

Frank, this removes the interrupt line you reviewed in v1, hence the
heads-up. I will wait for further review of v2 before sending v3.

Thanks,
Ilko
