Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906742;
	b=uF/xHws1DZWoNAKpTnbfmzUXPDAHWshtTbpx7+Zoo5jej3QMQU+JelRj2tmLISSc8tXs
	 EaM8pmR5s2vIwg9PIZ7IbA0gl1R0kGCy+1Djm40z2UvcW9m/QX8xoc7ItRam8m9ydCLaW
	 wjbphQPScxykRDPIFEbv4cASh2VNy+kxpDNxP/4mGx2cSSEatLAp1mG35JkJVUSD4Nyeo
	 OaYFRwL/a0Gw4wBL5M8890RYSKT+ELXhRCUdnfYGyWxIu9Qu6HyqVgkxRmhA1NuZgF975
	 /5YV9l1NmHbDUu/DuAWR5QO0wwxiynlP85HwlzUKx074UXxMIKC5xkzc6iUWXWg2YOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906742;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=;
	b=M5sIE2bWg20PpoPy+yNQydysozLfe83NdqYlwa6XICRDEssQc271Vv9bJZVvciVcJHMI
	 kWPl438Ic3atPRlFxeLIDopp3iIUKkvMaMI/agJOyeJDZekA1wYh8Ut7HeECGaRF2+5eF
	 BOxHRnNO/ul8B91RH38qy6dDGucqcVZKgomL0vymWDcFko8FvOfT6/eFunYr0lgWV9E2R
	 0HmsismETo29u3xynNHelpjvdsRxZQ49e93gaEfUeyqFBr/xBY0qmMNvefQQoYCNaaCpT
	 PjI8JKJ46kRfYm72Nanr8W7IwRP1V7YSzOZvD8XuU/etP2gbhUxM1eN60TXkdjeAKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U+jTNWh0;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95719606A31D
	for <imx@lists.linux.dev>; Thu, 10 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95719606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U+jTNWh0
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a3788;
	Thu, 10 Dec 2026 20:45:37 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: peng.fan@oss.nxp.com
Cc: abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	m202171776@hust.edu.cn,
	dzm91@hust.edu.cn,
	lyx2022@hust.edu.cn,
	zero12113@hust.edu.cn,
	mr.bossman075@gmail.com,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] clk: imx: Manage the OF clock providers for i.MX8M and i.MX93
Date: Thu, 10 Dec 2026 20:45:36 +0800
Message-ID: <20261210124536.151416-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130032042.109355-1-peng.fan@oss.nxp.com>
References: <20261128-f81b700d6c-u08-1@mail.sdu.edu.cn> <20261130032042.109355-1-peng.fan@oss.nxp.com>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffcddf103a1kunm593e4e95933e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHhlDVh4eGk0fTh8dQ0lJSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=U+jTNWh01PIF85fiZTopgYqn9rrQSC8FErMdFQj8fLioZbOpOBo9rnrBIcRQhnQ3VTYir+2kBFeXgkIJ23bH9PJ3xVQd97WNsrzB0zMHc5zf5n0iKY10xVtoHyo3wtYZk55w7o+9Qo1TLH+eBINNlZ3Yn+Hb8XvCtyYzzIEevE0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=RpV8IpWdLqTN/20z5+X6D7fbINHg9M63wYLOl02tnFc=;
	h=date:mime-version:subject:message-id:from;

Hi Peng,

Thanks for the review. I shouldn't have assumed that runtime
unload was supported just because a driver can be modular.

Would you prefer to prevent manual unbind on these controllers
and leave the provider registration alone? If that's the intended
behaviour, I'll take that direction for v2.

Thanks,
Guangshuo
