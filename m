Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796712381;
	b=We1rzhbZ6Zzfvo/yX7VHItv3BWa46BdSvUDcjMvw+4l/Y8DY6VfgOY4q9RaHQQeSMkfj
	 I/2vTFE4m7KAQxaMYFqUQp/wV0emvQNKB1OEdVk41SexNMZY0M8ZqkRZpQRVPSPRfArP4
	 /Ai1CFMbXXnNBYk0v58ZrADNPvAGNCMRetON+gkDhdC8OjUr6+gSz63vCD673GgDu79cq
	 fWa1/9CPW7NCr+ObZPyqFQ1PTdpoVd5rV4mQ0fPrDlEGE+nezMYXGsUGofJ2kp1JcPvW4
	 C5QJ6ktQu5L7fRPx9HlWSu6xy26Y/Nc3xF9Ph17JbK7yOSOqMLDhs9kCxxMug9u3Pqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712381;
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
	bh=QJmvfC18a9+cnMc/bmcvjQN9LoRstzAMo/NYqdPOR1g=;
	b=3oaGy1SpZnDcMhx8bYgtv3+bhz2MhjuREsqUF338SDhsRTdl7OmhUph77A19JQH+Fhm3
	 8yREqUsVDIjGBjply8o34lVAYICv5EQ4mATwpqQiz+fP6DZiQzf9AwFOnH6JHpszSbjTR
	 vVDPmeI8mmgEQFMMwB4gMzeHvmCoc1qaZbfVKDHxvogCHMql7g6gwACBhKBij5a5/VK0g
	 IQ+lxSjcbVrxZx9saSWU7oWfrAzgK8sin9p9IQtbxcX51TfpV0WFjMAMaY42q/tuJuJZt
	 9iwNwvvu6BT/yDa9ZI1x8G7qky/iUEWqhzNMUZTYY8Ai/FwowahHwn+Gk4cnVxuaRuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=V9zfUww9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148C6606A31D
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 06:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=V9zfUww9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9T1BHziBUFqWZ65RI8rs7+royXze0WouHLDnkrFpviAj9noq1H86wwVBKiQpUTw3gjQniAP1CChGd2mIWPOocDwsQZrJk2gaTMahlJZFtSGOb0+9y9wftXTDkgh6yNNbf0RK3JdKcQhCPvm68Jp0m8TKpHx/ly/BGVrFfKhWl79bqFAiMQZZYnkp6GCjc9SB4aPX/k75LtC58c8OlI3rpxEWEpOIaCQH9iqiaiYNht4vghjvVUT4BecKPJzyzKeOuMeVJ5orBbGE+v94yCiZVCm1axWt2LXAaneZfycHsMXP1JYtFeN/giKN9raMbQ8xJN/C5tg9Y6Fcv+WougIcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QJmvfC18a9+cnMc/bmcvjQN9LoRstzAMo/NYqdPOR1g=;
 b=QpTJQL/8eeu2PvZjhtXl8BrDow7eWGGpTGBD7ya6NrtbsgB9iYEHZqVpqHyjqqg0PMggq01+9Q3s4f6m1jGNJzwSepse+TKT3sI3OPdY/177TykvqyV3M3786m+hlrXB63jX7eVB7Em+hGb0Yj2FQP6R4bD/hWgXel7JSXXuv27mZoT3I8FT6FHrN1BMcVOIt3sp+4t/9OwmZsPDvHT9sm5AVf4uBJtMC7WsVBpkgbXbMtve3KBAso05C8Vl3jpWJukSLgMi9mFWXfE1OdeKmw3YBmBpci7slMbm+RdD+YLC3wcA1ePtQeaBwWPsGSvya5qoYLH9dC7nB5gwt3Cv3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QJmvfC18a9+cnMc/bmcvjQN9LoRstzAMo/NYqdPOR1g=;
 b=V9zfUww9xXdyIV4iwQHw3fL4OLFLJcw52nMxISECCeuLtA5t9OJZepebk48BvQb6TZKhsRXdrtTMJsJ2cK5mckQ0WXn9KXI24VDTl3FHQewlOItZSXrr63L7ONejPDK4rPNR7DOhyXxUTheeSE8UEQXiJt72yQLn5ccJJkJbSk0NBWI8FbSLbcwpndi6OfaZrFjdeWIR3RiXOQvYiWX258iwAbZvDgTajiAhb62DwCFJqIdPt08NoCP9YL8ekAqnfk1ldzHbxKcxQ5hKd7BE4OIZQEt/1OPBcjD2ICY9vsVJ5mjet5qhpYJtcu2viqHKn0uTK4HM0Cb131yHgUyJHw==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DB8PR04MB6939.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 06:46:17 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:46:17 +0000
From: Wei Fang <wei.fang@nxp.com>
To: "Clark Wang (OSS)" <xiaoning.wang@oss.nxp.com>
CC: Claudiu Manoil <claudiu.manoil@nxp.com>, Vladimir Oltean
	<vladimir.oltean@nxp.com>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Richard Cochran <richardcochran@gmail.com>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Clark Wang <xiaoning.wang@nxp.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "Daniel Baluta (OSS)" <daniel.baluta@oss.nxp.com>,
	"frieder.schrempf@kontron.de" <frieder.schrempf@kontron.de>, Rob Herring
	<robh@kernel.org>
Subject: RE: [PATCH net-next V3 3/7] net: enetc: netc-blk-ctrl: share ENETC
 port MDIO PHY address config
Thread-Topic: [PATCH net-next V3 3/7] net: enetc: netc-blk-ctrl: share ENETC
 port MDIO PHY address config
Thread-Index: AQHdhi1MsXOt3AaKwUSwjy45rSEtUbdSsbGw
Date: Tue, 8 Dec 2026 06:46:17 +0000
Message-ID:
 <AS4PR04MB93389DC81C488F9D37EA682388562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-4-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-4-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DB8PR04MB6939:EE_
x-ms-publictraffictype: Email
client-request-id: 7b78ec9e-74c4-4fa4-b125-7075d5ea9fe1
request-id: 3f0be4ae-64ef-4733-95bf-08df54f6f5b6
x-ms-office365-filtering-correlation-id: 3f0be4ae-64ef-4733-95bf-08df54f6f5b6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|7416014|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|3023799007|38070700021|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003;
x-microsoft-antispam-message-info:
 nfy3f/jdEHDgxwP2/d8K3uhCKtDdXhs3mMii0UvGwugjRDDiTxgET7GPxvoXEVC+f2+GPXSkV6bLP8s/r6eiPdKPu5UKDPRopJj+1BcdNwvrNfzNFyWMqIzmF4si6KyecdR724vE9PDl+l26woHjXCvoXcfkpoL79RRwbgd4ormdsM/IQw3dZlx3ACXVuT6LWxo/+JqBalODJSKzGSxX1GPtMUsIXBipoEz5qoa+zczXNsNGFrId3fM1yWmbyZOvyP6SKBF140S9DZJ1De9gk0O/eWgOZsnbhP9/Pjmz6E/1iwslU/y7dJ8dCOrdISWVxelNUgSP9r3iHkKegTNvSDEwgGRmQrhanbKA4iZl97BjEyOxgUmNmdKDstWaUK3xBelsJyeqI7Yk+usDSQa6bfkXHhTNlNXyJvIygwNI92ThCUF5VN+C5ToGoRpMoh1nhbgOMnK4csFaRnk5WRu+LsSLec5SKTm6K20SF/lv57QheBW4CF24QkORMf9uIVG1jRs+rhBe3cLw/PFggrt2Mzn3i1aQdfzoxlo0UZmtT4ioiYe5LYnDyGg7ddTYbFcGI1X/gCO2t8At8Ibe+RbQ7b5ohhIOyfuzSl3kpGuJtf7hZx9L37hWe7T50kGsZvX6e0dOaAuvDwq5B1ykhWAvoKN7PwJIS1ERRCOxXNGelfkwm+SK3XshNuJSWPSSAyFLHU1uJ80Cz2b2ZtfVA/kGyEFlB5AD6/rFzQkewCiHkfs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YdNJXMsmzNVSt8ChYas5tdsYGiC+m1t0vlXo8u+asU3Z5gTxcu4JLOt75fjI?=
 =?us-ascii?Q?bVz1zM/AF7RryRUVnKthnpVkQVYH+dxavJRrHqkzhLOUU/ZLRicgSlxxg2le?=
 =?us-ascii?Q?k4ognr14hhB3ZHqc0ya8zSPOSccxldlOobHpwuYbCWfNUO+u4+MO3pEQ4taL?=
 =?us-ascii?Q?Szw7w8XUvIUQRYXZH2qBMi9u5a3OeVz33MNAm0XtYhwp8YxFBxJL7YBmkXr2?=
 =?us-ascii?Q?lywmFs+BBf4pAQv6Frtd4yFkg2oUcLKAiUCfBw/7sA2cQ2ZI+W2WsStcEa3i?=
 =?us-ascii?Q?2qrrhhFPAvQOKphvyBlBmNNRg8SCedr3Hur34eFaC8XwL52Q8njuP0GgEQzK?=
 =?us-ascii?Q?qLaIdqLc7TE5H7SDCGum854ThIhX7aldIlDPZuVBHbi+P/HQ6lAGdyg2bnMd?=
 =?us-ascii?Q?NX7RIvqJ36Xf33gXxZwBNhUhmAs4zqik/UstCiAtQ4RydkGCBxGdZgIBxslI?=
 =?us-ascii?Q?aPd13UoCZXcQ53U2dk7KQFnfHfybGi4PRPJEckxqG9AIXWo0wviEI+5Qp3XQ?=
 =?us-ascii?Q?FaIHg/mqrj+Q0QV5L8OOxWfgaaqH0umHSBYMqN3ONMClXaZQkKdA8BfbKyFj?=
 =?us-ascii?Q?SD06Q+10VvEvZrYp4mQN5ALwVZfhSbEKeDDNqGITJZkrXW8rcsvPv6c3uJl7?=
 =?us-ascii?Q?BTlAvpPHD0nQ/ZrVOYrb+jyBtmdhCP1biDaESSFC+Oci48MztYblHYqX+TPB?=
 =?us-ascii?Q?RpUvZYefysyvhazp9I+UVDKK8Cb/cyxWW9E6+i8USFow7R39oQDyg56PbaI7?=
 =?us-ascii?Q?cLsSb2zmCsAJOQftjbsDBN9zREA8rmrAu2cCEg/4ULzM5sFmap6OPWN2Q9hA?=
 =?us-ascii?Q?3Q27AxKFUSkIBWsiCGnRX3A/SSM+FQVbrh2znnqHavVMYkM8YsIrZppldA4S?=
 =?us-ascii?Q?BlFRrjWnY1M2sUj8sihXd32s14ShY4ZQ2dhjBc58dJqhs1oYVt/EJXULfqTN?=
 =?us-ascii?Q?MpXpasUisjNw6X8D2uh6u5SYofBhrbtQwVzltkgpCE4Zy2O6Wgqg9/ngPnvh?=
 =?us-ascii?Q?V2aBaBX0WcaFdLn3nIIEYNWYF1F7vrp8kwHOdenO9k8wzNWMuA4mBVQ3/Sha?=
 =?us-ascii?Q?iqgixXhNCLygF7TuM6xlvvPudXdYyjmJ6PufZM0Z2PO/1QeAfJsKv18GxUwc?=
 =?us-ascii?Q?W8nxIWGL3D+HZIjNpSIA2iFU237habUy2QMJk4xINONrOfhFvypZvfT5wA3x?=
 =?us-ascii?Q?spHI+3WVsgtTA20umhaU5QyImIgBoFMfNNLbpoJtj4GO6lPXM+Gw7o/vdfdo?=
 =?us-ascii?Q?IRS6b29vEwatoydCCQf+lpuPMsg2WdVqwd5VncR4QBOZw5HRhm7n8pSmZEKF?=
 =?us-ascii?Q?uQvU2xTeEtl8Nu5zZYIJhj4jcSp91XNb5eQ/fQaliWI/Gat+6rORWSC3VeNF?=
 =?us-ascii?Q?jQAulO1Cjel6QGGhskWMbK6mlmjat994p0lQQYr2K3tw6Mvpxrsz9ZtPxgHW?=
 =?us-ascii?Q?yI1z1sI2bQPaHcwMU4TQi9KT23eerBZ4G07d2cXujQPZ9xNHMRysVIWdhR3f?=
 =?us-ascii?Q?gSvrVGLJtEvNbCgmaA4YdLdja8bcA7bcxlmV9ktvt3W5/uec0Fw4QVmwuj+s?=
 =?us-ascii?Q?UPcP9iwqkkWK5yQme7AhGUO76bBxx2UHjEdIUMlnpP8F4+y+8qbfgDipE1Fy?=
 =?us-ascii?Q?Vn1A549hqGrqTFftZZa0boUfihBSQm6Rhkaasiwr4+lTCrU4gtqjDZ5cCD7Z?=
 =?us-ascii?Q?3ea7lk5HVi1qnu/4yonpH84JXk/hzKwkLjYL3YYwJS/rzrNy?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f0be4ae-64ef-4733-95bf-08df54f6f5b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:46:17.0381
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZZSyS55gOUwPXnF3ks5V9Ou6QWDaloU4ykTo7QJEP7vP2flPm6NLQrxyVRSgTEmF37SgOaUG0chyjEHlLlH9mA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6939

> -static int imx95_enetc_mdio_phyaddr_config(struct platform_device *pdev)
> +static int netc_enetc_mdio_phyaddr_config(struct netc_blk_ctrl *priv,
> +					  struct device_node *np,
> +					  u32 phy_mask)
> +{
> +	struct device *dev =3D &priv->pdev->dev;
> +	int link_id, addr;
> +
> +	link_id =3D netc_of_get_link_id(priv, np);
> +	if (link_id < 0) {
> +		dev_err(dev, "Failed to get link ID\n");
> +		return link_id;
> +	}
> +

From=20
> +	addr =3D netc_get_phy_addr(np);
> +	if (addr < 0) {
> +		if (addr =3D=3D -ENODEV)
> +			return 0;
> +
> +		dev_err(dev, "Failed to get PHY address\n");
> +		return addr;
> +	}
> +
> +	if (phy_mask & BIT(addr)) {
> +		dev_err(dev,
> +			"Find same PHY address in EMDIO and ENETC
> node\n");
> +		return -EINVAL;
> +	}

to here, there is a same code block in imx94_switch_mdio_phyaddr_config(),
add another common helper would be great.

> +
> +	netc_reg_write(priv->ierb, IERB_LBCR(link_id),
> +		       LBCR_MDIO_PHYAD_PRTAD(addr));
> +
> +	return 0;
> +}
> +

