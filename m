Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713241;
	b=ewsI6OVre/oy0r7cZKyvcDhcIKGqlLvT8CndPrAwuY7Iant9EVf/mxiFWvH6uxuKEyRW
	 pOMsqdsIXEBmehFHG4xAlIynAH3YWJfil36Btu79sKRwJs8727z3LYo7G+Q8KrdLMNi3T
	 WM0CPyqIVJhxypQ0QSxVYlBt5gH0Vf0O8W0L6fCoT4W/ZcPzOh8pWCYBc/YyLnYTpY/J2
	 m0QR2luMCgJch7Otw2fFF7Pe7GmgUtxD4fzB4xcAvtvZq10DZyTg8XzTo6oKZJaR7y4N9
	 qqEFf9cefNhyX7PfKl2uFWSVe8GxA3BHodFqOh52QFpYgIICzdAR8gPPg06QzTDQybw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713241;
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
	bh=5+BZay01v6gkRueG0wlu1lYJIsdkxG1/Dy/7HFyBy5U=;
	b=Q+nVntgZNgsgw9N1XfOUCo1QnQ/LXJmQRHz1o9KtO5lKUY5G66cCvI+m7zMuQPAqnT+n
	 CHEX7nkOXcxetH2WsFvzF6yCxMwO0pucarxcb3HDydGgHhy1QzRvmKiN0OuSJm6SzhTtV
	 dW89WY6WP1YgcX5XxwaY5MDcF7G2fOssXzw1U03BQUQoYmCM3iyB92mohhE4ZMpsmy6IC
	 g4eGii54qeyNFO80rHr44LhEtKwXS6wDrW5+87HngFo/IJ9JXwgoeIV48x5HTn36KZaDD
	 p8qz50Q8eg7okcdSRyBn9tylH/6b0u5vh03JonsYcAGklHil155P6K3/Rz/nHz5rtlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AnRwcg0C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011024.outbound.protection.outlook.com [52.101.70.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B265B606A681
	for <imx@lists.linux.dev>; Tue,  8 Dec 2026 07:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B265B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AnRwcg0C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qk9YZwuVM2cqx/pBiQrUfJnEKIOb+zfKzoTprUz8j+F75jb/s7pV//dKu6k9dhbh5OJHRLkRWgU2QMf7frhz/8lx1aQ9qCAGP7FX0PSEotdjHyfyx2vy+RH/jVc89Etmq006HX7miq1ooEbRJTSG44obTqPszS3buUN/w/3tp/GmauBVKQ2D/4NmhxL6bD/99OFK4JKkkJg55pD+obTcEU2VWaOxH17QOrxxqq0ZNDNyp5nkw+ThL28fNmRWXmjoYsd6InM91AKOXQyJjp74A26R5Q7nG8wQi8Idjd2x5dsj0e0N4M9lY1ROrv/+XeNHNd/cXsDLvLy5f6uHmkI+/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5+BZay01v6gkRueG0wlu1lYJIsdkxG1/Dy/7HFyBy5U=;
 b=bOAFzo7AHy9z3GgX376RRW5NFVwn0FwiS92DL012VTqmHOnc36bqdNly+1CMGdpmwVlCWusNSQsqDJXV1ulQxRMU+8J+A4TsCdDF+XmXQg7uHnlcVxi2Kyz1czbSkKA9cdXLguRSNhmB+28NytLWfPmO9/8Kn4W4Hfjcx/bvwpOrXuLRsJozwcsA/KsXOjwdyAJmT9QXGESATgDmfQetUKgARjBVpPeM4AS6PEaCJAPDDf1N+rfzAAR4o7Qdbaplo8mx5aLx+E8rOnhGgxg7iheqRVLqRXJHDD+WTJvDjJwqbNYqP1y83x3w3o3Pp1RpNjQOhHhZKai///TSDzgy6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+BZay01v6gkRueG0wlu1lYJIsdkxG1/Dy/7HFyBy5U=;
 b=AnRwcg0CVtZ5Qr7zj+gV1n9lt7gNX4RzkbQjboPJJk7tw1dpfsdB4PLLYfFH3satWs5RY1q1yUKf4zpfRNFkI/HMIU/O5lZ1iOqM3FPUY0urEiluOP6X3kUZv4uKfxrU+mCvmHMOYjjsQe8wDB3k+57CBjzKXBldI1EmnrZ5Ni+aSXAfEU6OLr6cU0TTW5idqBFRgs7Enp2r+/MeOL/ManfS0AVEyeJIcfx7RfqAMAPITbUa9y1VcU99C6e4eMHphjHrGlEnoXCxjleqbCyPXT+XDH9nEFKBEUu2BeDPNb7mj7WIxH+/IoubAWz/4J7+/0+lWwGQjW8t5U5Ro6dNjQ==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AM8PR04MB7220.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 07:00:37 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:00:37 +0000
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
Subject: RE: [PATCH net-next V3 4/7] net: enetc: add i.MX952 NETC blocks
 control support
Thread-Topic: [PATCH net-next V3 4/7] net: enetc: add i.MX952 NETC blocks
 control support
Thread-Index: AQHdhi1Q3AWpV6EcwEe1aQjFAzzANbdStVfg
Date: Tue, 8 Dec 2026 07:00:37 +0000
Message-ID:
 <AS4PR04MB9338A41A6341D87CDDE3DA0A88562@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261207092735.3028324-1-xiaoning.wang@oss.nxp.com>
 <20261207092735.3028324-5-xiaoning.wang@oss.nxp.com>
In-Reply-To: <20261207092735.3028324-5-xiaoning.wang@oss.nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AM8PR04MB7220:EE_
x-ms-publictraffictype: Email
client-request-id: 53534e02-ea2b-4bda-aef5-db4b30c207b5
request-id: 0722eddd-4b8a-4a55-65e7-08df54f8f6af
x-ms-office365-filtering-correlation-id: 0722eddd-4b8a-4a55-65e7-08df54f8f6af
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|19092799006|376014|7416014|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|38070700021;
x-microsoft-antispam-message-info:
 yZLVj6v/P3gQ/F/75A1exVAwo0ZsNQNn3K2f6TrDDq3N2GQfyRyeLgtobPVHtvVjpLv5vsNkoU2oaavHQsJ0seWQhTpe3CYlR+Jkid73hLemvtGIDY0nSEJy2er+bdjGREnPMhmhdwI+W+3P0CuJx//zv+f74UqY5VxWLCVyqQDQf+xauaEVBWegMkWFq1WRM/xW8Dfr1jEOEfSzjeJozTRULELpLo2tmbxWpIsURf8b0TuFnoZ1m/K7iARBMqZmRocFVso8haU+OUOFe0I4/U8bSqD53jbGSql9ZJ6IglI1/hWTEtXvXfH//SEYeCZHVSLSx5Kp13h3wvchLW2gLownOTmfJ0moYbivVtOYkkM1eEzAjIRsAUpgzbAS8F7mOXPo/5g8JocP91H+8jxDfxbZJQjNls9KBQksC1nMuRkFAXEuBVfzF7/NnHvEkS6O1IWUTvf2fBgzXFORaypsTjvGqdHmIkKZnmBFBRnv+degh66pAsKryA3Vs83VLI7h3GKXhBPsz9cfkMVLG+bQzSmyjrt+1olYinYv/rm6MUBL9M/UWLL1bo2LWuBtYcki4HTvbSFD/POyTDnFeuF2gR4lGpZsZrhKuHxw9gOhWh7L3obWV+Yp3ROQMd7PsTVf6DQOaOCdMYssJ5R2Dk/fFipLyCtmy62lBoqS2/pSxgNcwVwGdRu5ZsIVQeLuOgYfJO8+PnZ8bm3jgY3hCIhrqI5fAsp9auU6cigrIrQygRI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(7416014)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?d6tEe3Y7OD8W8/Pf8IzSheKROPN+6GphIAsBo1o2PRNaMOv8wEgwZHSDVPLN?=
 =?us-ascii?Q?nNxNRJRL9rCCL/UtADoldXCY48hHfQJ4SjRAefpcnAjjzL9F9B6Gmug0kvXS?=
 =?us-ascii?Q?L/ELgR11AwUTfEeai5JNsNSq/SBKHDI2ULtvJgtXxeeziBR0YlvQcusXJCIG?=
 =?us-ascii?Q?Gj86Uyi4srDMwZKkNRqlLxEP7nc9zbVbuxdaNpEaJB4Tr+xvl8gFu8epcZmy?=
 =?us-ascii?Q?aaWGSM4N1OpBRuER/XeofYspVkuEK42GmfC1nADF22Cu+LFhinuN3e2gN8J2?=
 =?us-ascii?Q?z6KacSCqLpyAFgJ5DX5KVCWkkSkG4n3Nmkc2BoMOVnDqacwOk47kxATO7BAe?=
 =?us-ascii?Q?6N/ntrq0JjciN9EMORB1jk1LrF+xoigXN/UTBzl8JISiLsURt+PqT9qYronu?=
 =?us-ascii?Q?u5HDyycCMxV9cL27ni7rq7tr2ZEGBlHtqIuJZjDcSe59Bx0tKwFBzDbWdbdj?=
 =?us-ascii?Q?Sf978eurmSPB1Qr29eM2BJJmP0wCixhnpYamupbsMbnPS/2L0ShW6tsTHxrc?=
 =?us-ascii?Q?Q8s2uYcD3ihKfno3yORLCa0GPxn7lq3VudDei4kJOrFfCaBoZzVu2fGw1ep9?=
 =?us-ascii?Q?Ndb8ucbIaVKskMhG/rvZFB0tfa8pEndzS2nHa0dVbcr/roRvsIyhk67aJjYl?=
 =?us-ascii?Q?DQR+O/nPldfzaUKSZagRuqIgxC/fdXlOhzXSp361dTSUGPihvbrKNXaOY/wU?=
 =?us-ascii?Q?18fB6fmDXBI5wtoS4uZfeDtjMIDaP/g2MK9FNPb3XgkbZ/wilb9nl5rReYUA?=
 =?us-ascii?Q?zabkLEFT1QNGX511J+Q2dp1HwSIsW2H1QfX/Msct6pD4O7Ci5VRzSEsDFgPK?=
 =?us-ascii?Q?SkLLsHT8YPtq4DPb7ZBRPosjeiVB78iG/NibvzA7OCTEmwe+y1494a+HDl5W?=
 =?us-ascii?Q?fe2iyHJcB4TSAzmWJheXhBuetP7dsAFRKC6KuGSoqaR9GSU4xypFHjTcki0v?=
 =?us-ascii?Q?rqFo9RCAw1SrxiuqGt+n77B+OsodKKWFSbvLqo1oZVQZpNq0DPoYbJMYg15K?=
 =?us-ascii?Q?q82ZmKx5YKvEeNOLc19prjW5QZ9aqyXrdtIWJhGKrnKrIDwxPVDieikCxRJk?=
 =?us-ascii?Q?cRnRDyLGiwhbzGsT9yyqpVHU8y4IktxWHakXDtFD1RRaYPy4hR1v9dWFy1wZ?=
 =?us-ascii?Q?NERkApQv+DmmaAmzpCkqw73E91Myav12bx0sv4aJP7gztYxzG5gar5rqI5zn?=
 =?us-ascii?Q?qvgopkl8gq1+ZPsz0KVzkSYOFNDdPsozsKiKYpJtwsKMpi6ax/6eV81DwXPY?=
 =?us-ascii?Q?/VVIaRNQT5HkVdcTlBo8zdTFqa4teZC31Yc5g3pvMBhN/u53CI1BBeOrk66a?=
 =?us-ascii?Q?KLcBle/onfX83mYD4zYf+jxbuA92jM3rTs28R3W+tP4niL9F2s9V+rLmRm18?=
 =?us-ascii?Q?PQLXm/mEba/udbwQoJT6E7g2YPAxucs+NtVD4vLoMyMunTQfXG5/gYHKLKeb?=
 =?us-ascii?Q?CpM944OcE5XMC49dQL60YVdrXlX26DMasgIZ402lbLmD0EbWGhnMOIVuP1xw?=
 =?us-ascii?Q?+jdgLI51lO89VNiByimhynULljSWqVOyoPOWiCBsxIgDZ7gBDE3ANAJXCLDc?=
 =?us-ascii?Q?L9cVfn8Ka5plQCKnkQSd84QqZhvH/SxV9K5Ks3tMTGxwtdsClXF3+FW/jwm0?=
 =?us-ascii?Q?yZjh6c3jGKpHyOEbP8qLIFfY/NzvwtjVmt8Bkyu4QZZK7Djcsup0SzokAE5k?=
 =?us-ascii?Q?HdSpxciAUqy/XksQM0MrsIyx7WweKBA/EP5c7XFZyD7IJSIg?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0722eddd-4b8a-4a55-65e7-08df54f8f6af
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:00:37.6907
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2moEZIiwnDd+8SGZVGgP01hbcufcW5LmqjfJjIZdu4fhRWfg810F5ETU7k5hWwmUwt+b94gn8mfTDnrm/zD9zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7220

> +static int imx952_netcmix_init(struct platform_device *pdev)
> +{
> +	struct netc_blk_ctrl *priv =3D platform_get_drvdata(pdev);
> +	u32 val;
> +	int err;
> +
> +	/* Default setting of MII protocol */
> +	val =3D MII_PROT(0, MII_PROT_RGMII) | MII_PROT(1,
> MII_PROT_RGMII);
> +
> +	err =3D imx95_netcmix_get_mii_prot(priv, &val, 0);

I see imx95_netcmix_get_mii_prot() is also used for i.MX952. Now
fixed_links_mask makes sense. But after further reflection, I think
checking fixed_links_mask in imx95_netcmix_get_mii_prot() is
unnecessary. Because the mii_proto can be parsed by
netc_of_get_link_mii_protocol().

> +	if (err)
> +		return err;
> +
> +	netc_reg_write(priv->netcmix, IMX95_CFG_LINK_MII_PROT, val);
> +
> +	return 0;
> +}

