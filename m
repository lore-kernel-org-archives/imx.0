Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234467;
	b=jI4WjuzAzHGY2cOe51ha2DHf50It4Zxga48idFDnFKz3cxQCs6JdXObev0kSevWr6D+d
	 GhqTMXSsP3nILztJDlCT2Smu+4WlM/4zU7J9XmJp5/uNlKzcAGiMIJjA+II4nQpzNL53e
	 wFCRx8QSE1p19FsmEGSFg2dN3ySDBYw3DHf19mvalM6iR75tdvjRIHGcoetz6PE1xlLRh
	 /LQDR695RXwvL3ptZn15r/oom43ZSz5aHWqkWwYwULoxvGcDhZLPTi6ErzPXH3RtuqGzR
	 ehxo9skS1fnf+Yh2Sjq9AOFw3ZI2LHG19QGlPrqTW8Dsb9zRljToiJX4BQsjJnvi5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234467;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=BUH5eY+56ODFJEnJocPqZh/VlyI6xA06FCgrtQXzkSE=;
	b=HYdtJmyah/whWIIVp9mi0q5OxcED03RWq7Q4y6p1atEGliKSFfJSHgHhoD4orTU6GHMl
	 J1cBF2RBARect5+HnHQD4T2TCZ6zWh9GpTyrBY6A9gnNKLlNTf+VAzww79P+5/rs2U/gT
	 Zh7m6rAQ4Wp0S6EQxecSsoHnyWftn+rq1ae5ZQXSa4ySpMm0Y5bRZvOWnO1Bth2SYPiCa
	 QZQoBqsNNakFXSuwkWiuumdxfNLRwfRZ3dYllOD6pO3GT/NS+gWtj0zSqgMhD/ux7Yf9A
	 d9lpRrFELdKJ1TKML/tXeepZ12d6dRcSjSjAf5hX5bRvflHnn1KRYJp1cFdq3LtpjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="q/QtNexx";
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242D9606A327
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 07:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242D9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=q/QtNexx
X-UUID: a3a1d396f79211f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=BUH5eY+56ODFJEnJocPqZh/VlyI6xA06FCgrtQXzkSE=;
	b=q/QtNexxXZSWbX5Uowa2cg6j8WzNK7kcisnvI9MvXZpXOczTBQntqhDKlhZNbywL3sPZtCR/em4IYV7rtKSo7kcrlNvjGloickykz4zYqZI3BcAnJp0ZK/HypNh9PNyJLT4ciQPmAZPTsGcz2LpkwDMw190/G5uq+Mf9WHcnS2o=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:02f35516-021b-4825-9809-32822b2b03f1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:92d3c5cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a3a1d396f79211f1a7aecdb2598be72c-20261214
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1972405136; Mon, 14 Dec 2026 15:47:40 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 15:47:39 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 15:47:39 +0800
Message-ID: <f52dcc63abb3497de3097c8cd2bd676cd15481fb.camel@mediatek.com>
Subject: Re: [PATCH v13 01/15] ufs: core: Return a negative errno from WLUN
 suspend/resume
From: Peter Wang <peter.wang@mediatek.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>, Alim Akhtar
	<alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, Bean Huo
	<beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, "James E.J.
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
	<mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, Asutosh Das
	<quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, Pedro Sousa
	<pedrom.sousa@synopsys.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>, Ajay Neeli <ajay.neeli@amd.com>, "Manivannan
 Sadhasivam" <mani@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, Chaotian Jing
	<chaotian.jing@mediatek.com>, Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro
 Shimoda <yoshihiro.shimoda.uh@renesas.com>, Heiko Stuebner <heiko@sntech.de>,
	Orson Zhai <orsonzhai@gmail.com>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>,
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
CC: <linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-msm@vger.kernel.org>, <linux-samsung-soc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-renesas-soc@vger.kernel.org>, <linux-rockchip@lists.infradead.org>,
	<imx@lists.linux.dev>, <devicetree@vger.kernel.org>, <eballetb@redhat.com>
Date: Mon, 14 Dec 2026 15:47:39 +0800
In-Reply-To: <20261211-b4-ufs-s32n7-v13-1-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
	 <20261211-b4-ufs-s32n7-v13-1-9c196a0a00a8@oss.nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MTK: N

On Fri, 2026-12-11 at 10:41 +0100, Larisa Grigore wrote:
> __ufshcd_wl_suspend() and __ufshcd_wl_resume() may return a positive
> result
> code, e.g. from ufshcd_link_startup() when DME link startup fails
> while
> restoring the link.
>=20
> The runtime PM core treats any non-zero value as a failure of the
> WLUN,
> but rpm_get_suppliers() only checks for a negative value. The LUs
> consuming the WLUN are thus reported as resumed and receive I/O while
> the WLUN is still suspended.
>=20
> Convert positive values to -EIO, as ufshcd_init() already does.
> Do the same in __ufshcd_wl_suspend() for consistency, so that callers
> always get a negative errno.
>=20
> Fixes: b294ff3e3449 ("scsi: ufs: core: Enable power management for
> wlun")
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>

