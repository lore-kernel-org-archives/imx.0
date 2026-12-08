Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713504;
	b=ZYvzopokS6+CSYxKHxIqzFrS0cYLZN24KAGrjlD1w3Xmyk8eT2M3w9eylWA259GC2pvR
	 xU2QJOn8ql0HRV9G4+pHp5MT13KVnT+CnNnCx8ieHNwO6aDc1NXlxYohFYw25f57Orrdk
	 TPg1gWoGn19351+tenm2WLca7jvfd+R+M3577EN0DE6IewLg31Jtk4LK9VgzpYH8mgNfS
	 zimm/SprUmQe/UYDTmWnU+vLHw3CVJiNeR5IFhkmVu71ilMkN/ae/WI3IkYY8rruck5XD
	 owlf9YzVuDTDokfnGz0ZSid3bNGzpNmEh0x0DkcF5Hjcft87bDSw/4iCwhJiFaqGEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713504;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pNdDBev/kVv0BqPUp6UFah7RJMRAE3W9KGOLS+37sxc=;
	b=Zj+FINs+kLRoXYaApm0+E60YFxkyVbnS1S7rCPaB2LlloK8sHqevr3v83jQGQHw/kLFb
	 G6AF3gTAIA5O6iZOEXYFtuyx+FN7mKI+aVWK8ytuq+9TN6crM70SlOF+bMOsJb3j/WbyH
	 dFhOLNrXQjL4UiskFLIHnV/ggWv3fx1Q4fYS8n7xPFzbvnyOwEjzb1nIdcBqWUoM2Q8XN
	 ZyeiKsXvUam9fMzFpoAw6LV0NRejOjkil7NdzD+nNUB82bgol/Y01ye5RztvWlqKnrrUq
	 5XHH09ujliENKrXyxTgAHs2RBFfONamHwTL8/H5vlUTc1L+qnbug3uB8iXu6+7Q985Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=a4cewNRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013036.outbound.protection.outlook.com [40.107.159.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD03F606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD03F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=a4cewNRQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlkvaRwMRY0DwdOXmmBzTyZZQqtT0KwsoJ0MTRVJyh3Z/inKRTRWVAZKBEsd6X9GdMtiQj0Zeb0WNRcm/C920AqVQjv01Z6EHOddU1TIJF1RlJX42wl6Rc6aShisf5ldeNAbv0+Sf0nb0ZbNh4gz43p60YFIK40J4JFFlfGc+Cy2cLHysRJhKUdpPIwtDvnFaO5Gj5pZVQqWHVnAju22zyISr8w3WkItkn4Cl1F85c6otrOQQm442kaBZ8cfQC0dOp57w/242nMILV3w2wMCvKdt5lhsTv9nvOTt81+biqvXhqsqpUKS030bQ62+pgPqb4lYC4XUf7msc7dmcw2R7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pNdDBev/kVv0BqPUp6UFah7RJMRAE3W9KGOLS+37sxc=;
 b=Wz5gZUFuAJ/LFlC0B4QLS09XE2jltCNhk4czdo3YgzwfL4SWcnRqFsSZ/5G1pvCuXHfaQpS4kHHVRVdASzd/yVfH6snrqddL0YkNm/f1hPrNHZrM11HskRs8tNZYTiyvpH3w63qec/g2eF91Z1FNcLdnP57WnYfONxnv8qUH7B1HE+gm4qG6hbXgIimXfH99Rd6Ldpwrn1Znr3PMz75ztJH52wlOsDsEIrsCkX2ccekiWMBvvuxahYpuWDM3cv1U8ryYRTzJu+JfeyNKDpTgcacfTjUmOFpRDqwBjqcs1Saapo0gFgeYDoG9YflUvD66QNdDVspvzvmymCFKP5spew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pNdDBev/kVv0BqPUp6UFah7RJMRAE3W9KGOLS+37sxc=;
 b=a4cewNRQCqCrG3bY0dwkavrvV2Q1Og/Tn3qi/Bs7nDu79T5AtqKnySa82M/nk0oBuSGAmvcnlhoyBuFvLiS5BsV8a6k1yhlrPbUckIW3NVRyOdiEPYGoMafdjC82beJu56dQxUwfO4jRpMg0o36yc/OMeOOfoAe8SLNy5uVnODf9ZZgJVwzrzA9MgBCReTgO0HztwhJxPMfci3TX2NhcVj/mjapnLhPbQ7YDBxhus6FzDFOFlCm9LgdsavMYU7A28mSdC/8JUoH68ysFsOtyRUYv+8ljsW+5IWWsxleHpQdEBQRoHxus+/RJTWwWV3EpqE6XgOIBn8fGr2DqJ0aMLQ==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by PA4PR04MB7536.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:05:00 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:04:59 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "Daniel Baluta
 (OSS)" <daniel.baluta@oss.nxp.com>, "frieder.schrempf@kontron.de"
	<frieder.schrempf@kontron.de>, Rob Herring <robh@kernel.org>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Clark Wang <xiaoning.wang@nxp.com>
Subject: RE: [PATCH net-next V3 6/7] net: enetc: add i.MX952 ENETC support
Thread-Topic: [PATCH net-next V3 6/7] net: enetc: add i.MX952 ENETC support
Thread-Index: AQHdhi1XSwWab8Dnh0Sc/uEAaZp0D7dSuHKg
Date: Tue, 8 Dec 2026 07:04:59 +0000
Message-ID:
 <AS4PR04MB9338CC1187FFCEF08E5FFB9F88562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-7-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-7-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|PA4PR04MB7536:EE_
x-ms-publictraffictype: Email
client-request-id: 4732cbfa-3457-4fda-8a6e-9ee26a1dbefd
request-id: 288c0bd0-5f39-40e6-b2eb-08df54f992c4
x-ms-office365-filtering-correlation-id: 288c0bd0-5f39-40e6-b2eb-08df54f992c4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|7416014|1800799024|4143699003|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 PR2GP3z4Kfn18In+yt0uBDD7gTkNsB1sr9wlnGK7oC3kEYpt6gIh0ABxXPnG8anhSv5hNy0sHoZSQi4hqNRh/1N5i2sEFNtV4IzQzvHYZTNaD2ia2HPSs5uQMmekq5KMyNNx0yVJhXy0ClGLTjdgmurEWdPsmRvF0FvhATmrkMzDhF9tW9J1XoAP4l90AxgepzzyO8V8i5QvxWd9EHCnlTuuz4UAumDBtWHpSacxo1liKMBNZvXFQ1hgqqpStuUTZmjE8KTlqb3bqDhz9/uEafWMez28KFL2MRBnE/crhhK0f4Mei3Azu987Q7tJdjuVIql+bwdgC1Yjxe1Td3UbeT8SArOvF4kQWV18d1HAMVJbGJ1EN9dbCOpAAURWwrBO7jcI2chG2TjlmBOIarQBcyb+rZeq5bZSfOBusVGb3O3nXP2WGLpPAULLyZ9CxFSSzdZst1agKiDY6j5JD+UkbEXJqj3SvD5w7yJSP+c5XTuQjngEu3Ra/vRziPQgg1O8XW+IA+rNfynoOOYM+Bd40jAoKk8MowUsoGEDjIgvsCLi4vAbAaBhlZv/99q0Quxp8px96oiExWpvPc4FU8/LkV4PwffPu/oK7NqDQaZWzz55DY5phasKGMfOlDIEzFgCQq46Hs2hpH++IbAXnzjwrYbgtLoX6+6oXc6ZLe5b5hpKImqKeJ4ebEw1p+MkWpI1nhFIhXC3xmwKyGvIXxH4eVYfmnJqaj59091FIV8SEr4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(7416014)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?aSYjCyfXoxsaag38bEPn++W2jkmNEjFtQCXUHkipjGvJKGFzOz6HTfpJeoB9?=
 =?us-ascii?Q?RVDJVWjrBjY5x6X6wWkPFH+8g3fcMPxcqyDA383kHFRMv2flRSRD/UlUkR5W?=
 =?us-ascii?Q?Pyqq8WqizrD9mV+re2oWQztuVbiwsN6nWvdp7WloiSlzXr+d5JXnQn6kMkho?=
 =?us-ascii?Q?2SfacbN6NBd4VvYVWlP20njNGHED/RSdxbF/dvn+Y61a8OZ8+gCTCBz1z7hA?=
 =?us-ascii?Q?/bjKP5TtXCYYrqs61cgKh//Ev4c56v0clriYbDkpboPmDEE7p0putvIrpj/Z?=
 =?us-ascii?Q?INaUEnVgDXuDRO3KMOHuhjksS+ef46EOnCfokomCJU1Gf3g3ZCotJIXeq/8G?=
 =?us-ascii?Q?y0yObMVCBoDNYkcnxnxyxSkcEL9UWFk2USiu1XnjoQJZY8UhUM5NfesPg22/?=
 =?us-ascii?Q?zN8O5O38GdGPV50TGXDkyOeUZ4gsTWDo1xhYbrQ0qedE2+Bl/xIzZnzAX1Bb?=
 =?us-ascii?Q?1vs5Hm1+T+64cJEh4RJxG1qeClDuJ7pQWsDtY+br7P0AVr+5e66qgD44IwI0?=
 =?us-ascii?Q?pJ1pG2HtUcaFByegN3gZwfuE5zhVXTag/dsiCzXD5lNHz4AYnIH2FbIJheb6?=
 =?us-ascii?Q?sI1puk6LufOMD9ZAo8Tna/Colkf/l5L1ZDQZj5OpJTg3Bt/2Ix3y3fsMSnyu?=
 =?us-ascii?Q?WdGFtuoCZYR2YRRQueWXn4EFDDqYHqJz6qOAlg8vujOfbpvAcK5tzQQkSk2K?=
 =?us-ascii?Q?GERYjMVCTCJOtSpTwv/N8xe+56gwnCG99cxoXdiNTdMkfDC1AUwqH/Ug2f0F?=
 =?us-ascii?Q?AC5rvFDTtzJFXgSv1N/Ky6inH15sn3Cdw2Es/nZhstRPNF1sVS+uGjHMB3rW?=
 =?us-ascii?Q?y8rnhkN+KwRK3Am9N65iy1YcUH8YV+pZ90GfJuoX4yhkO4J7NHTy3RyHwOV3?=
 =?us-ascii?Q?X4O/zZOf0k0sTQYATlYSsvb/sMCBy+a6nJiKIy0W+C7GziX6tvhjih+psT8Z?=
 =?us-ascii?Q?e0sqy3OwT4E9dd33dLJDLeNwe2R2b6aVK34epXJlwAp3lcIOEqKFVuHc8Ax/?=
 =?us-ascii?Q?ul9QnIWjG/KGRf+s5yPyNEpNVJfXSzBHDr0VsxUAXl22fwHdZd2g9SybwjD4?=
 =?us-ascii?Q?uECXHjfis0MCT2zhJeIn/Ju41E3k0+4C98U6GLpt4McVQp5wq4NKwIbijaIs?=
 =?us-ascii?Q?1rDsrcTrWCp+6o7DfW9OuJv3r1BXcTEVnH3wCp/aecHbIzRJ5Q13eW5leQ6i?=
 =?us-ascii?Q?kMUlZUAU8Hy8ZW4R5u//OVmceZzpqkWewJ25u7w3aj9wQaD866oIE78cfznJ?=
 =?us-ascii?Q?nipX+zIETqersISMdMR8kFQxt8dD85uaMSLPP1vG595teE1b3DDzJpp41Ul/?=
 =?us-ascii?Q?T1iwLpRqRfZVm3zrzBYHJSvPi/DrHzA9Y5ySS5nWY44xH+6AUtah6ISgi7e5?=
 =?us-ascii?Q?TvghfdgmCLYGo4+bmZVwciQelNMkUJxlgUocZIaBd3reWoFmdvGTkiSMWrjK?=
 =?us-ascii?Q?qR30UTY5G/IeZQb6Tc6dZ8tyoHRFLaNmTNAmXVBLclMe/m4TK2Wia/QBOEVk?=
 =?us-ascii?Q?DoA4KY23Fee1KcT89tBuCxyfbUv/qcLD++4GLXwVwjJbieQr3vS5kocEWs1j?=
 =?us-ascii?Q?qwH+jAnt5DmwNc3fV0Zyb/UTqHZnSqxt8cM/6X3oNjdeNCNDFeL/ItySi9xA?=
 =?us-ascii?Q?aO2YpelKRETn9SYsWP6G017Q1yTrZ5g3MXHEpnxEc5RYHNIcZDKiIph1QjuM?=
 =?us-ascii?Q?neInPUCD8ZPa3VxAdCIp6Oju5waFDnkmzf8u8rOOAqB/u4Ki?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 288c0bd0-5f39-40e6-b2eb-08df54f992c4
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:04:59.5147
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KABe3m/sqG3PVcABCp7R8ia0nlkplnRmfVQ58pxOMrWwpkgqa81iYOMqH4G2JLm0s+P2YIjTQavey001jCv4dQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7536


> The driver gets the driver data of ENETC based on the IP revision, so
> the ENETC PF and VF fail to probe on i.MX952 because its revision(v4.6)
> is not present in enetc_info.
> Add the v4.6 entries to enetc_info.
>=20
> Unlike i.MX95 and i.MX94, the NETC system clock of i.MX952 is 133MHz
> rather than 333MHz. So add the new PF and VF driver data with
> ENETC_CLK_133M for ENETC v4.6.
>=20
> In addition, similar to i.MX94, the PTP timer is function 1 of device
> 0 on the PCIe bus of ENETC 0, so update enetc_get_phc_index_by_pdev()
> to support getting the PHC index for ENETC v4.6. ENETC 1 resides on a
> separate PCIe bus and uses the 'ptp-timer' DT property to reference
> the shared timer (which its VF also inherits via pci_physfn()).
>=20
> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
> ---
>  drivers/net/ethernet/freescale/enetc/enetc.c  | 23 +++++++++++++++++++
>  .../ethernet/freescale/enetc/enetc_ethtool.c  |  1 +
>  .../net/ethernet/freescale/enetc/enetc_hw.h   |  2 ++
>  3 files changed, 26 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c
> b/drivers/net/ethernet/freescale/enetc/enetc.c
> index e3aa117d323d..d0cfe30005e2 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -3820,6 +3820,14 @@ static const struct enetc_drvdata enetc4_pf_data
> =3D {
>  	.eth_ops =3D &enetc4_pf_ethtool_ops,
>  };
>=20
> +static const struct enetc_drvdata enetc4_6_pf_data =3D {
> +	.sysclk_freq =3D ENETC_CLK_133M,
> +	.tx_csum =3D true,
> +	.max_frags =3D ENETC4_MAX_SKB_FRAGS,
> +	.pmac_offset =3D ENETC4_PMAC_OFFSET,
> +	.eth_ops =3D &enetc4_pf_ethtool_ops,
> +};
> +
>  static const struct enetc_drvdata enetc4_ppm_data =3D {
>  	.sysclk_freq =3D ENETC_CLK_333M,
>  	.tx_csum =3D true,
> @@ -3854,6 +3862,13 @@ static const struct enetc_drvdata
> enetc4_s32n79_vf_data =3D {
>  	.eth_ops =3D &enetc_vf_ethtool_ops,
>  };
>=20
> +static const struct enetc_drvdata enetc4_6_vf_data =3D {
> +	.sysclk_freq =3D ENETC_CLK_133M,
> +	.tx_csum =3D true,
> +	.max_frags =3D ENETC4_MAX_SKB_FRAGS,
> +	.eth_ops =3D &enetc_vf_ethtool_ops,
> +};
> +
>  static const struct enetc_platform_info enetc_info[] =3D {
>  	{ .revision =3D ENETC_REV_1_0,
>  	  .dev_id =3D ENETC_DEV_ID_PF,
> @@ -3896,6 +3911,14 @@ static const struct enetc_platform_info
> enetc_info[] =3D {
>  	  .dev_id =3D NXP_ENETC_VF_DEV_ID,
>  	  .data =3D &enetc4_s32n79_vf_data,
>  	},
> +	{ .revision =3D ENETC_REV_4_6,
> +	  .dev_id =3D NXP_ENETC_PF_DEV_ID,
> +	  .data =3D &enetc4_6_pf_data,
> +	},
> +	{ .revision =3D ENETC_REV_4_6,
> +	  .dev_id =3D NXP_ENETC_VF_DEV_ID,
> +	  .data =3D &enetc4_6_vf_data,
> +	},
>  };
>=20
>  int enetc_get_driver_data(struct enetc_si *si)
> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> index dd0654683b09..e9d385fd0929 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> @@ -1149,6 +1149,7 @@ static int enetc_get_phc_index_by_pdev(struct
> enetc_si *si)
>  		devfn =3D PCI_DEVFN(24, 0);
>  		break;
>  	case ENETC_REV_4_3:
> +	case ENETC_REV_4_6:
>  		devfn =3D PCI_DEVFN(0, 1);
>  		break;
>  	default:
> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> index 8e6a9d366d40..e0648f5a0ee3 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_hw.h
> @@ -415,6 +415,7 @@ enum enetc_bdr_type {TX, RX};
>  #define ENETC_REV_4_1		0X0401
>  #define ENETC_REV_4_3		0x0403
>  #define ENETC_REV_4_4		0x0404
> +#define ENETC_REV_4_6		0x0406
>=20
>  #define ENETC_G_EIPBRR1		0x0bfc
>  #define ENETC_G_EPFBLPR(n)	(0xd00 + 4 * (n))
> @@ -1049,6 +1050,7 @@ struct enetc_cbd {
>  	u8 status_flags;
>  };
>=20
> +#define ENETC_CLK_133M		133333333ULL
>  #define ENETC_CLK_333M		333000000ULL
>  #define ENETC_CLK_400M		400000000ULL
>  #define ENETC_CLK_500M		500000000ULL
> --
> 2.43.0

Reviewed-by: Wei Fang <wei.fang@nxp.com>


