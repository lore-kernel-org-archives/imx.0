Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011363;
	b=OHQFbsCq0rTWw0h1Mf6avsc9HlQnOWh6JmDxE2bVoRNba1unj4yVarmTB1SHzPw4IkkA
	 6sc/QBR4XbUTqQiAuquutWOy3UaEaiyjQdmDivgJq304xuPHS1ET3XALvWmvuOfov9dSA
	 YKy9gkQd18DW5ND9T+XnM5ktA70rQU2Pxffmd30W0Yoxsyft4vaDh0X2Ej15okCgbt6PK
	 mpuS7EiSSl10lTpxO+zR12Q3Bnw4DRsxsPrVj06Aw5RH2en7eRrieNWSKsCMcib7Yl25Q
	 bSKZ6V+Hnl6rFs5rhJoSW7polVJRSlcefj2mtLOVFI7Fj0miRO32puxBM1lWLPmimOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4eWiL7hvsQJJrtnp2k4F5zePLSLC3iBZtD9eTCnflCo=;
	b=AofBLojcoQ3RKxZaKlrKvdXkzDXmmGh3Od3zR2VGQhs7Yk4L65Oyh6zotuepHcVVZ4wF
	 DGKuwKZlI6TJpSDMxFrceDSrW90vtFz3Y6rEOgd8fz1Io7kpVyuwKJh9EquCA9zVe+Mtq
	 SVyzMqpa1f/LILtQPLrn5Uwx1n8eZRwRq61vc6ozwcFEQzRpHxq2s7sdFpdYB/D28Du+C
	 HlDy0JEARWuN3hppJdhuTfu0yZrL5+JN1iAAJjrYnt3ge1IAV4ApMAA1DleK2Px/ARtwm
	 vFspZ1k4+Ib00tD03V6/ei1xNTKwXFkbl3nqDaQxaFdVQ26EK2uatie/Pa0YMsJzyaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=usV7lf3J;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B7D606A688
	for <imx@lists.linux.dev>; Fri, 11 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B7D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=usV7lf3J
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmHBl6ST0z1XM0nt;
	Fri, 11 Dec 2026 17:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797011353; x=1799603354; bh=4eWiL7hvsQJJrtnp2k4F5zeP
	LSLC3iBZtD9eTCnflCo=; b=usV7lf3JWj8s36DvC/J4n/Sobv42kNGusMoosJ/f
	31EEtJ9HZoNISHpduu8Z31DpZi8v+NV4nw4EaYgJ8+remWg4IWQoSZ9loL2YVhur
	8IQ1LgXfpqKRf33EXlufIa8UR/FeoKx+Oh69YqVVDJFcNOFWM5PtHKijkj5rgOsl
	cpaVXd18yNvfjXn2JS7O0Kcfq0lf09O9Q5fbOZjxyCEZj4Ob26ExECpU5010NZJC
	NYv9g/jrp7xQggAbqRBVLmwHuIvSwScSKzqFi51sHaBMR2EDfmUlSNnny228fNks
	8X9T1bZOglTRTe+HlDUAJAWQ1/poNzbFv0qWH37yg7mnnQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id v1Zce5nYHyHq; Fri, 11 Dec 2026 17:49:13 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmHBb30kcz1XM30h;
	Fri, 11 Dec 2026 17:49:11 +0000 (UTC)
Message-ID: <9cfcd68c-8717-4b50-bd54-5c519167e9d8@acm.org>
Date: Fri, 11 Dec 2026 09:49:10 -0800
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
Subject: Re: [PATCH v13 07/15] ufs: dwc: Export common clock divider and link
 status helpers
To: Larisa Grigore <larisa.grigore@oss.nxp.com>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>,
 Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, Peter Wang <peter.wang@mediatek.com>,
 Chaotian Jing <chaotian.jing@mediatek.com>,
 Stanley Jhu <chu.stanley@gmail.com>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org,
 imx@lists.linux.dev, devicetree@vger.kernel.org, eballetb@redhat.com,
 Frank Li <Frank.Li@nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
 <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261211-b4-ufs-s32n7-v13-7-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:41 AM, Larisa Grigore wrote:
> Make ufshcd_dwc_program_clk_div() and ufshcd_dwc_link_is_up() available to
> DWC-based platform glue drivers. These helpers are needed by platform
> drivers that must program the controller HCLK divider and verify link state
> during their vendor-specific initialization flows.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
