Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998271;
	b=cQWYqq8258jo4CDBnbjNuPThqfQ91gkUFEUD9+C1+PYgK/dUhqswpXWPhikOQ+rJ0fu/
	 Uk4fegAOyirBaK/nv2ZaWzUhY50B1AOPTVnQXD/2KOeVHLe7x66M9y2prGImTYJYbSIFA
	 Mxf62oxI5HvY7V6S6Xm93hNwb2QxFFfKLOF7elHgBuNAkYxW8v5qmiLK38wFPDogQECOo
	 Dbroct0t+pXb4j4ksS0ICm+6mFA/EI6E49HuLBlX2jfyd8aY2uAdXgprfUaIt8Yz4Ndd9
	 fNKOi2DD9drr1qTbX8UDFoPcbinqTG9Dcx4tgtNowqByu5/rLjLiHEjVeNn0JfJoBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998271;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=;
	b=Gywdikuk6Oes3wLvt2d6l7Di737mwoHlA2b7fVPCFszMszf3vrHYglSnX3igIv6Grqtn
	 ht/MXQJJFqv4y/23lMueKNpjuR5WwfnkPGdb+zbYwV95ohSnJsE7jq0gg0QTCctQS4aq7
	 HriGZDfxk2ljCZ0h5hDUXZAPL7CbAsDW2J7F+LR2vDAsa8E5VW7NeFxDLeWDZCdA86oms
	 Cqkg4nQ7QBwRJOn3IWe7+IDO1hj26tf6kKaIK7pE7jwqV4mfo96nGLSMQBFRbtjX0ngwn
	 uosyvUjN7YBNpjx3mBZ8w4fQszEtAfJAilUzT9pDqoMRW6dWDMN4vnLi7jNGc5Z04rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6694606A32D
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 14:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6694606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id btfqxVdZs4vCDc1L4xhsRm; Fri, 11 Dec 2026 14:11:10 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1L1xyU3zqJ31c1L1xf8cB; Fri, 11 Dec 2026 14:11:07 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1c047d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=0Y1Ws8CkgO-oB3N5obcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=; b=RdtpLIzzyAbqyULfxFoaiscHu8
	IFE1fXpgeAsq+tjMSnyPlTr2CIB08ZKvLopEI36DsPyqrRvqGfmwAIku40uQ6vFdj1Pj7Sniy1/P0
	vHc2IKs/5K2DZxBrqRC3+G9ApY1lvmXsEn+8SbDd75cc86yoxubsyCb8EmYC7pg3R2kF8Jmvd5lzB
	52qVw+a6Sr3/j9pHgXULhAX1C3AL6wt4BKHOgLkVNkaGQsg/nj0TZGPStkoyACB3mzmokHHoxmOMw
	6BZ3CyfXV0NkEsycFLGjH7OmXUXNxlcuti6ilbqdCTIuZiLPFyuQkLQKWTed0xybIx6NXTPMXl+W+
	fMYp6HEA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42902 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1L0-00000001LgO-3vLw;
	Fri, 11 Dec 2026 19:41:07 +0530
Date: Fri, 11 Dec 2026 06:11:06 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] watchdog: imx2_wdt: request the pretimeout IRQ with
 the clock enabled
Message-ID: <e1841bfc-3dcb-4f9a-9194-8112334fe128@roeck-us.net>
References: <sashiko-outbox-263037@kernel.org>
 <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1L0-00000001LgO-3vLw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42902
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 13
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfINsD+Ay86AxlnAQyWdnSdF9bbRMI0u2jQ0R0cuN43vNU98SYMQc7p2fpF5SBGZMOhzGGAahmXxEHXiC5neKX8fEKKUGZwaAvVRwPnLsl0yk4gIYKXQM
 m4B9x9Gx+yQlh4O0VN4ykR6/M1lXmJbd7CpEV40AjEIQi82LZ9DRtHufRfdjEKW5iYiy34w7+n5vdJlIpOx5Rq8dhtNMMya3mOE=

On Fri, Dec 11, 2026 at 08:24:39PM +0800, Yuanfu Xie wrote:
> imx2_wdt_probe() requests the pretimeout interrupt before
> clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
> interrupt left pending by the bootloader is delivered as soon as
> devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
> while the peripheral clock is still gated.  Registering the IRQ before
> the devres clock action also makes teardown disable the clock before
> freeing the IRQ on probe failure or unbind, leaving the handler able
> to run with the clock off.
> 
> Move the IRQ request after clk_prepare_enable(), the devres clock
> action and watchdog_set_drvdata().
> 
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter
