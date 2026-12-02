Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224613;
	b=19HaV+R5/T0ypibGZ0wLgCX1pf2Qz6eJuIBTGgLOu6uhpJBk3Eev6P9Y/FxOeqpZ7hnI
	 qYg+kJdouUxXlNq1j0x/XVRX+KmWlrPzVYet9wIi9jGTi4OA4MNFpxRrh1Otp2KFY/xwW
	 u8nWp9uWa9/U1lR8QUti3xv+8Z1VV/9Ner7Xin7vCo0+JfCydFosNZU0lpJc5zs2JpkIZ
	 0eTt/5wSb1O47AQKYrRJEub1dcUcT22VcOtzdb85spiIFnHTFpmb7Rk7RRuWN3BWOlriM
	 q45Hvy1Pq7M+Gntlh0z7GRi05sfUn5PYgkpDsptpjtFj9l+0XzwYqRFqK7KqLAXdQmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224613;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=DDuDvdQDsscUtNGUaRN3IagBEzJSdsb1d/bOvM+i2LA=;
	b=nf/zrQgN9g5VtZaSRN7PovrLuUQq2LRdtAyh3e0m0VqcRkgQW12+JJ3Q+xhUCRltgMI+
	 zHQno/eKTqKqhVyNq9wWIqnCuVGkgcUvQJbt6CFHda3WhSAG6k96Gp8qIofe9LCOgFcqB
	 0K4wRG2peqGSKwOf2fqUGJgSJXHAmsMuQfzKdQJbOwfogRHkOKFfh520wmmAIq7Ae3rqA
	 IxUFAPlPxg0GZ1Iu8+5QYWRUn+EXoBTG7ijvd2cuujdOuvHCLfv+Lv0I+w6JGwOkim1up
	 tztbeCEjuyLJa87b+aQzflF6hVzQDRkrSZ+dmunf3GLgO6cWPS6dSELDbD6mnHFCG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC851606A322
	for <imx@lists.linux.dev>; Wed,  2 Dec 2026 15:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC851606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQaq72464436
	for <imx@lists.linux.dev>; Wed, 2 Dec 2026 07:16:52 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja530dujq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <imx@lists.linux.dev>; Wed, 02 Dec 2026 07:16:52 -0800 (PST)
Received: from twshared16802.02.snb1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:16:50 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 9C2562FE850D3;
	Wed,  2 Dec 2026 07:16:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        "open list:NVM EXPRESS TARGET DRIVER"
	<linux-nvme@lists.infradead.org>,
        <Frank.Li@oss.nxp.com>
CC: <imx@lists.linux.dev>, <cassel@kernel.org>, Frank Li <Frank.Li@nxp.com>
In-Reply-To: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
References: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
Subject: Re: [PATCH v2 1/1] nvmet: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <179622459563.3412479.17996508513694023633.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:16:35 -0800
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
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfXylIXFucSU7IP
 RaZI1cjjBrpg/AhtInqW5akfqyfPgZ3ctKb99w9kqr6lgS4yaS6MdCl7GitIDqOSezK8q+L38iU
 PWpIW7sFgXcPpX2ogteOGPxIxyyeBq7oE75Zjr+oC8WamH5Skib+jmUaNCp44IMR0JBHcfEV24Q
 XzjIqJejDtZBItRkS32nmiVuNGuzpZpDrJTRBT5gR7bMJ91LiOL31RUeKdiqvSS0vAWhTtH9suo
 cK4TmZnpJgsEPrwIi2X3XKWnZLpWcQ7XLUl1TEcgsoZW3JIsk3Jd7Q0l4ZC3ASHssnfRTfcvC2H
 IQuxxAUcPP2EB4bHiseZETRCuTH8ZXUcrnk+uZ3PljK4sye1yYY2p97B3IhWY/odYo8g8UIfkgc
 ICjNBFud8BJgPZlszdLLUQ2F28PiI1Ktd0xLJqTinzEtnXYVtUqc6n1Il2mjLFVhRHiHwD74PqS
 3/CF+MY5nixfpZ6DT4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX+8IyGACjFAsj
 v8OIfb9qjf0/oVF0swFP69L2kUouUJ4DUNclPje0q9e/0+/EpA6XE3x7V6HKSkIGNFB9pn3oDPM
 JhoR586OfrEaWmrCo50O0ODwVnggabg=
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b103664 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=8AirrxEcAAAA:8 a=VwQbUJbxAAAA:8 a=yY2HjzA6-kn8M4t0azYA:9 a=QEXdDO2ut3YA:10
 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: R_i0JBPD8tUMQW5ufw-IVtbI2ngbizqe
X-Proofpoint-ORIG-GUID: R_i0JBPD8tUMQW5ufw-IVtbI2ngbizqe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Mon, 30 Nov 2026 11:54:01 -0500, Frank.Li@oss.nxp.com wrote:
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare to make struct dma_device private
> to the DMA engine.
> 
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet: replace chan->device->dev with dmaengine_get_provider_device()
      commit: 0e6b3974404416c245142586c3e94de0306f59fd
--
Keith Busch <kbusch@kernel.org>

