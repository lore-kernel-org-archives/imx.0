Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234831;
	b=zBEa0U2FouWOSsreETnFxthZBR2J8PCOQ3aB/NdzbaxK2DVFSGTHfFXNdi82nrRru132
	 7GjlFH5dDqkqtDJ7hziPFRfA7ljvR0nRYUdND3MIRNmw0YCxM5F8y/8CMyX567iELKoC9
	 NKkaCiBYHmX9RZlezdGDHKv5OO0JU1LT0KkH4vJbTgKiZlRUTra99fhPAIQYqSHfIRzb0
	 coZ4C8TUHhHf8ajJDV36UOZbRUY1EKFeGaCc28K1NSrSoxzlwXmb6TWES3Vg5EknTVWGW
	 bNb779Tw4HcvK8j2asYqvBGhMd0Ko1xdhMC7w6MUeHetPBpo1y/+cr+kSiKbHSwa+sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234831;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Message-ID:Subject:From:To:CC:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version:X-MTK;
	bh=zzw94Rsf3XspCngBi6GcqkqTs0m9OsUtw0w3DjYZ7Os=;
	b=mx/E9uI1J5dkhnDCZEb2Q1756fNSvn4T4GxAXdYHy6lBwkRlXnMHGtxosCeF2QXvkcq4
	 e29IuHiDOo0GsFBJhDA8A4Ys3XtmVAT18rblb/wpM35E+HQyS0VVb98P0FQ0LwNDYylzz
	 4LdgkNZJ843zp8FjdDOe9PclSScGByXmR8CSAcwA+4G/gozMpn+Wwc9V8NV1pyBwMnNqP
	 BNlW0D0xMcg0Q411IrbJT+roB4fKuck6GBKyIOM0GBkNCtlGR0QxA97d8zFJaDUd7NbCu
	 IpYDD0CH45Pr0SxQSCuqGjKxuH4C5BdmH3PPNMnKnOsXI6JkHkTu5B9aNa3DNfByebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qucG+g7s;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA90606A31D
	for <imx@lists.linux.dev>; Mon, 14 Dec 2026 07:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qucG+g7s
X-UUID: 788460d8f79311f1b9cf3d4034dccee2-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:CC:To:From:Subject:Message-ID; bh=zzw94Rsf3XspCngBi6GcqkqTs0m9OsUtw0w3DjYZ7Os=;
	b=qucG+g7sETJRPht77lAB4/PzGHodWdH/zFksj3oNJ0+CGEyzYCpkpOkLfdjDhr+04k9rw11ODwJiVGjl4OOAjiohOL3BcbEdsm2U5744/Y9Np2DhCGGsqJHOgjMM8X6t8tUWcgxpG1cFzN8pjKE/DgDtmmy+GEijALagXmxx0B4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:c5a85ba1-ad3a-4607-a94c-e5eab15bf0ba,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:1f3d4dd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|160|836|865|888|898,TC:-5,Cont
	ent:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 788460d8f79311f1b9cf3d4034dccee2-20261214
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <peter.wang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1261015189; Mon, 14 Dec 2026 15:53:37 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 15:53:36 +0800
Received: from [10.233.130.16] (10.233.130.16) by mtkmbs11n2.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 14 Dec 2026 15:53:36 +0800
Message-ID: <1897ff48cbbf0c73ca079076b4eb757c7b1e4fc8.camel@mediatek.com>
Subject: Re: [PATCH v13 04/15] ufs: unipro: Add TX/RX FSM state attributes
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
	<imx@lists.linux.dev>, <devicetree@vger.kernel.org>, <eballetb@redhat.com>,
	"Frank Li" <Frank.Li@nxp.com>
Date: Mon, 14 Dec 2026 15:53:36 +0800
In-Reply-To: <20261211-b4-ufs-s32n7-v13-4-9c196a0a00a8@oss.nxp.com>
References: <20261211-b4-ufs-s32n7-v13-0-9c196a0a00a8@oss.nxp.com>
	 <20261211-b4-ufs-s32n7-v13-4-9c196a0a00a8@oss.nxp.com>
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
> Add TX_FSM_STATE and RX_FSM_STATE to include/ufs/unipro.h, as these
> are
> UniPro M-PHY attribute definitions rather than host controller
> specific
> ones.
>=20
> Remove the duplicated local definitions from the HiSilicon, Qualcomm
> and
> DesignWare UFS headers, and update the HiSilicon, Qualcomm and AMD
> Versal2
> users accordingly.
>=20
> This also prepares for using these definitions in a subsequent
> commit.
>=20
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Larisa Grigore <larisa.grigore@oss.nxp.com>
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
> ---

Reviewed-by: Peter Wang <peter.wang@mediatek.com>
