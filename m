Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796006359;
	b=x0jRmWZbd1UKADrze2luKVATbgzp/bkXg6Pn6svHk1UMxPmGjAzJNauELT2nxWgmZMqU
	 StHz0ZUDcwpdkTvcDkMKEUq6SV8ISFG3yE9gp3NQP3j+tvQYbycveq2NdZ7QyGm9MpKR1
	 u75mvjDbQbg/iXhPYSnkaHNbVDm1We2ljlrQJhBSbNQCPHn2IEY1SIVuuJesZuRdTWdpl
	 EOBt62p6axWJr6Ejl2A8JnWh7GNcXXnLbI31axdIpWieSsP8xo9YlhCyKk7OyvDax7jrc
	 VWzrAVf5kBNwfgIzxJt68mo0fYBdOSMOgdqA3AP9IKO0QudqnQp9hVHa9wMIjC+sfMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006359;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
	b=X2K6EXDbsBc0HQN4cLtWDzf1T4ghY6bL6fAPJdwIFMHOMCBQlP+hyZSMfmQ4hOw4QWNk
	 R5BG4c3GBfliRj7n8gEXLg5T0P/Sp7d5tF5YhKGdpebRwBkU4F3egQI8zKGtsMwnMeoOU
	 fXD0KOyW7ozkrpQZW+VlnftJHYzdSOfiIDcxp8CtZWbBVJn9/Hmz7k6j5Krm5amo9dKe5
	 w0doezaTKvXZofXSR8Z8K1bGHxEjNvsVgjIHbU0xscMsI5i8fxOcBavPSEEHY3XECR+e+
	 WKWk5zwjb79MU3u6m0lS/UzTc1mNDSHZ4YiJQuQEWOKAZ5u102iF/6+uMADlZMxFJBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AoRlvyCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.49
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013049.outbound.protection.outlook.com [52.101.72.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB45606A31D
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 02:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AoRlvyCG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wdipP0Fs2eVHQvNtBym7ATVSTrfwLBHUgC2Vh1Z3EEA2/5E7vQwdbTHhBGYdYQzLZhDS07sx6XUSmuj0x8ALlITeOMgr+Iw30IhuWc+nqOdv8yHZ3TJM0ugaJOeCkYycXN8OEs/ucad4bLB2os7ndrTTVm47SM+oC6pN9oZB+jxC8CyqLh5B2npieA/5yqde3hYC7ZV3YoNVZWZINvMC+qLveuqHAMWsPC04DRwKNcQ0D1HMTJreMf4dTs75uyPKuLvom+RUW/oB6fXRrn1xp+QE7TAjUDBn+4PJvIulO0TQotDjZQFoRStT57IBAyNOzKfYsXZVIh6NK/Rpxj/Pnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
 b=fQ7KkbmwZAAcOydr3EoldLx0MXZYjD+JxDlh8+FUFctKznWvgrUbmpLJejj+NjZHAsPtmet6D6LuW1s1xOEJ+gxd14K+iciAEUnqOPoP3+BzaImdicg2OJv9EE6deq8ykRMY215aFb/mEieHGYfYr+U69x08lrXcI7M7a88XPup3alH4dQmED8a/vxu3pUGWUlNg1sw+PwueW6FXX6tS3TwyhzMUaWxSxHB+tqpprByrTx+iR57q2ogJyIXh6DU3wvP9meAdY0JChF7QgilbZzEgz1JSKhhly5vn2qTzF5qh6AP1OUNQjVIS5Er6/VcwMoBkOQIDeocYusMTRWWXOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
 b=AoRlvyCGOmrG6/UU/VbNYY5tdTM5lrY/DeMkPsE1nLQsoS9NMPnukPVJzz0sud+BpCxisoVKARptewKahwevIKXBzrRmOnAMwGjDIC6Vhsu+yLeit5M3j66akDI6p7aLdrIwSb7Eih9rLIQ3HRAws2OdIxW61bIHTn0CEJ2tnQXZUAY7EVEuidJgMTxeT36d6eJy8nvIQGJq6sO/Y12/drVPDA1o8Ltlh9ZgmRmv+YX6tWPNw/OFNDwJh2v5auIqv0AjiVMDz9H9adSQnRen17NurarAolcvWYv8h24L2cS4BPq8IC9ZAMZiEeq1worh3YByLiQuN4hUn+VT59ZmDg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DB9PR04MB8431.eurprd04.prod.outlook.com (2603:10a6:10:24e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:39:16 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:39:15 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "Wei Fang (OSS)"
	<wei.fang@oss.nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, "andrew@lunn.ch"
	<andrew@lunn.ch>, "olteanv@gmail.com" <olteanv@gmail.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "horms@kernel.org" <horms@kernel.org>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "linusw@kernel.org"
	<linusw@kernel.org>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>
Subject: RE: [PATCH v8 net-next 8/9] net: dsa: netc: add PTP two-step
 timestamping support
Thread-Topic: [PATCH v8 net-next 8/9] net: dsa: netc: add PTP two-step
 timestamping support
Thread-Index: AQHdd9JFrual8XbhpkqJwtDHKU1MD7dBzqMAgAQpGNA=
Date: Mon, 30 Nov 2026 02:39:15 +0000
Message-ID:
 <AS4PR04MB9338C9ACFAE21ABE06E8FE06884E2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261119030534.1892935-1-wei.fang@oss.nxp.com>
 <20261119030534.1892935-9-wei.fang@oss.nxp.com>
 <fa61e083-d6c0-40d2-b25a-f83cad368397@redhat.com>
In-Reply-To: <fa61e083-d6c0-40d2-b25a-f83cad368397@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DB9PR04MB8431:EE_
x-ms-office365-filtering-correlation-id: ed70fdad-b070-4e3b-520c-08df4e8b2043
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|19092799006|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 XBPMgJpGBOq4HiuX/CQK24QGCf1UyCM5FskzrPwZKB8qa2xCsw1g48DjiRTW3+gRuTw5dq1bH5TMqom+q5B0SNN9B3MwiJusGAm6sr3yaS6olyTVHSYLb5NojqXMAUw+Y8MMWvKNjQIBegiYj6ek3CZHlZjIHxMntlp5jc7UOWZDV/BRoiTbxsVF6Cm9oPo4NL4jHrdnYEDfbBtWONM57Kfim7+SCc8mDB9wbY1O9h17rQ5/y0HkGfBdqbK1/Lo6GGXkfM7Lsr7V3kF7WMinC4wdUMalbThgLlVdaZJBOaDKf9fRBL7FkvjRVWeRtk2BzVTDA7+egptmnCuP4cKBGtAeQCW4/OgTbExz8jOk37S+G70kERksYEycChvKMPYxp7uKxD2Fcyet9BFJflWLTVOwyhJufFnMXj3aAqa+Jmdej4YKXdpoXxUYFaHZdiuctTNVA4tEhGYZREKmYfS3td515y5w6tj8ZxNvlAgulQqR5tIFRYIPchf1N+Wh1LAIbuzGip5HRVhl+fJ62pfbvytE0ZkHSjFZBq80X37nqfeC085itpEBe00Pq7xyZMGbJQ6BzDXP9Rya7IxMrfw6QjPisbrCYtxbFAaygVGk7CoWbrGprwZ5k3E8lAcNb0l6vtbGIpIxbyV73F7EnOYlK8aLy+pnDyzouX28fJsthcQZK2vzwbe/AiSiolwPU3QR1Cm9kjVJUhZmc7ZHnFH+5xuaSZipcMG+H4gaMXsnm00=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9338.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L1AxMGd0bC83dnlSTFdvM1dNc01pTDgzSHlRMjZlSmVVc3Y1V1ZqZ1ZRU2h4?=
 =?utf-8?B?cElndjJWYnFZb2t4SkV4Y00wWC84TGhBNkJLM3ZHZ0RQd1dDNzAzSHpzTU5i?=
 =?utf-8?B?dmFrSmJCb0xOVzV5YVFlVTlwYXdTYzB1VzlZN0Nkblc5cVpiVTllTEVwbCtJ?=
 =?utf-8?B?TDl5TG8zTzh6dU93dVFQYlArUHFBWHZ3bFg0UENnSkNoT2c3ZS85YnUzU05E?=
 =?utf-8?B?SVZRTlVkeEtsMUhiWHNiT0NKV3ZjVDRPT2FVUkJzSGJoZUszWUtoVEIwQnU5?=
 =?utf-8?B?T1crSy85aE1Idlhwa3FXSy9DKzk3RHJ3dEZadkp1U1kvOFhRcVlQL2hLT0Ir?=
 =?utf-8?B?aDIvV0pFeE5OVy8ranNRYVlxSzBaYkp3a0NzandCVGJ0YVkrckFVMnFBUks4?=
 =?utf-8?B?MWYrQk1NbmtNZlMvbTlzSDZTZWxYbXliYmZGNnV2dGtkaVprZXlJOC84M1F0?=
 =?utf-8?B?SFZ0R1ZJaUM3M08rdXdFV0dIVDFBY0wzRVU3cTY2QVo2T25iZ1BIYWtFWHM1?=
 =?utf-8?B?ZEZGSFd1S0NYUjkzVisvSTdjQU5zekhLdW9PVXpEUktwdnc0OWdXVWtabDZT?=
 =?utf-8?B?VVRhRkFRb3N2Tmtha0VTUkN0NTFmSysyblJZVlFZcjhwTWNhWEt1cmxRbHBJ?=
 =?utf-8?B?TCt0Z201NThuQlRaa3lhNC8xaWdhS3phRCtoNjhtREJKdHQwRk5Md0J4ZnJx?=
 =?utf-8?B?ZUJkYTBpTFFZRzFFYytPbWM1a2FUcDFPRWVNVW45aUp0ako5VzFtWlIwQ1Fu?=
 =?utf-8?B?dnIwM01lU2hwQVJlODRBdkIwR2JyTWdaTHQ4TjRON29UVjVJMVIxa0VQeXVQ?=
 =?utf-8?B?ZG5XanBjTFJHYVlndUI5N2NlR3puZExkSnV6M0FjdVlITVlxWGNLSnNJc05V?=
 =?utf-8?B?Mmo3MGdNRGQxVHBXdWlrcDFPZGdlS2JFNzE0QzFCVk9uKzJtb0I5czFoUDA1?=
 =?utf-8?B?QkpCRnAvenE2NXVvb05WUjFZMjR6cFMxajVXSFl0aXNaQ2lxSkZ4UXJFRWRj?=
 =?utf-8?B?c1dUTDk3WHNhOHduRy9jMG1qNFVtdDR1TEdOM0d1bEdpZ0Rjb252MzBOZDdX?=
 =?utf-8?B?bmJWYm9Cai9SOWRGaHhnNnZsTjRXMTNnQ2UyNm9hTmZUN3RFaHpsbU5GdndR?=
 =?utf-8?B?TlVUWFZUVFQyNUE3TkR3c0tXYzhFQ0VFTVdrRXlhcmIveGlIQzBxMEhpTWhZ?=
 =?utf-8?B?SEZ1YWo1TWRvbmQyZWlMa05CQzJWMVFqT2FWdXdmOHZRNUJJNXRvQ1ZwcGxM?=
 =?utf-8?B?Ri93VU9MQW0xRFQ0bHl0YU5INVplcEg4NG92c0dFRFZWNGxSYlJFandPdG1l?=
 =?utf-8?B?KzhlSGd1M3l5RmgwMUNQTGdmTEhaRGpXOWN0YzdSK3MwTFhSdWVtUHJZRnlk?=
 =?utf-8?B?RWF4R01kZnlsYktxL0haUUZINS83NGJ4NkQ5bFExeENGay80VDR0dXcrSzRz?=
 =?utf-8?B?MGl1Q0Z3MlBjYkRobTkwcUViS3NmRCtqMisyS1Z2SC9JUlBSZVhlMzl6Q1lx?=
 =?utf-8?B?QVJES0xkdDBIMFFsZjlxOHp6dmc5QlhNYzM4U0MvODVVSlFBbEpQUUhRMjZK?=
 =?utf-8?B?T3BqdXlEa3ZjSWxkSGdPVHNFL1VVTktOeGFZK2RnWWlyOGs0Z3NwRk9YM2Vz?=
 =?utf-8?B?Zk5UekVrcVFReTIwVmw3Q2tLMFhiZlhhbTJ0b1Uwd1NDd0RiTng0NWNZaEhC?=
 =?utf-8?B?V1ZNbks2UGNHbWFTb2p6WWxlUk5jaFk0Z0pqTlZIZVRqZ0hhdS9pVHp6Qy9i?=
 =?utf-8?B?NEZZU2MyVXpzUDRnY3VkbkVIMGdsSTVXWkx3UHZFVnlpSW05aGQzbG9uV3Ru?=
 =?utf-8?B?cU1qR29tWGorRkdGWDFzUzBtV0t6WHRYSm5oV3gzR1YzQ21VNVNUOWRaYVJl?=
 =?utf-8?B?T1lHR0x2bXR6TXNtRmZMT3ZFWTNybmNOa3BrTTZONXNycDluUE5DTDBvd0Y5?=
 =?utf-8?B?OGxVVW1wRm11RUxEOFJHMkduS2IxWEMxWWtucC9odEc5dm5FTFB6L2ZSOHJN?=
 =?utf-8?B?L1paMi90RTE2QmY0VEJFdVdvMEtsVVQ4M2hicHgvbnlMMUhWOC94cXFTNVVF?=
 =?utf-8?B?RDY2ZFpyOGdaOEszWW1yWi82NlRjOERTQmZ2SWxSZGpHZjh1YXd5VDFkRldG?=
 =?utf-8?B?RHlZaEszb1VZVzQ2eElDQkJPaXpXcTMxUGdVOE9iRTgvMjJIdHgxblMza1JP?=
 =?utf-8?B?RXVScmRvZnMrTTRIYVBLbXMvV2VhMzFWZVRveVRTanhHUEJ3QmZVUlF3VzFJ?=
 =?utf-8?B?cGwxbFBUc0RzZlUza2QzUEYvRlFzY3BoOTU2VDQvUzNtZDlHNStIVU1LTUls?=
 =?utf-8?Q?4zyNkyIpPIXeLMP82X?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ed70fdad-b070-4e3b-520c-08df4e8b2043
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 02:39:15.8406
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eBQDU+6ZgJGBf+iZHN4KQ9RpDqPPJf/oiosgdvVFksRN+bv5CbNGo+Xonb7sXJZNGneVSdI+/y6AXM9fxh4Ycg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8431

PiBPbiAxMS8xOS8yNiAwNDowNSwgd2VpLmZhbmdAb3NzLm54cC5jb20gd3JvdGU6DQo+ID4gK3N0
YXRpYyB2b2lkIG5ldGNfcG9ydF90c3RhbXBfdGltZW91dF93b3JrKHN0cnVjdCB3b3JrX3N0cnVj
dCAqd29yaykNCj4gPiArew0KPiA+ICsJc3RydWN0IG5ldGNfcG9ydCAqbnAgPSBjb250YWluZXJf
b2Yod29yaywgc3RydWN0IG5ldGNfcG9ydCwNCj4gPiArCQkJCQkgICAgdHN0YW1wX3RpbWVvdXRf
d29yay53b3JrKTsNCj4gPiArCXN0cnVjdCBza19idWZmX2hlYWQgZnJlZV9saXN0Ow0KPiA+ICsJ
c3RydWN0IHNrX2J1ZmYgKnNrYiwgKnNrYl90bXA7DQo+ID4gKw0KPiA+ICsJX19za2JfcXVldWVf
aGVhZF9pbml0KCZmcmVlX2xpc3QpOw0KPiA+ICsNCj4gPiArCXNwaW5fbG9ja19iaCgmbnAtPnRz
dGFtcF9sb2NrKTsNCj4gPiArCXNrYl9xdWV1ZV93YWxrX3NhZmUoJm5wLT50c3RhbXBfcXVldWUs
IHNrYiwgc2tiX3RtcCkgew0KPiA+ICsJCWlmICh0aW1lX2lzX2FmdGVyX2ppZmZpZXM2NChORVRD
X1NLQl9DQihza2IpLT5wdHBfdHhfdGltZSArDQo+ID4gKwkJCQkJICAgIE5FVENfVFNUQU1QX1RJ
TUVPVVQpKQ0KPiA+ICsJCQljb250aW51ZTsNCj4gDQo+IE5vdCBhIGJsb2NrZXIsIGJ1dCBJIHRo
aW5rIHRoYXQgc3RhcnRpbmcgZnJvbSB0aGUgdGFpbCB3b3VsZCBiZSBiZXR0ZXI6DQo+IHRoZSBs
b29wIGNhbiBiZSBzdG9wIGFzIHNvb24gYXMgbm9uIGV4cGlyZWQgc2tiIGlzIHNlZW4uDQo+IA0K
PiBJbiB0aGUgaG9wZWZ1bGx5IGNvbW1vbiBzY2VuYXJpbyBvZiBubyB0aW1lb3V0cywgdGhlIHdv
cmtlciB3aWxsIHBlZWsNCj4gYSBzaW5nbGUgc2tiLCBpbnN0ZWFkIG9mIHRyYXZlcnNpbmcgYSBw
b3NzaWJseSBsb25nIGxpc3QuDQo+IA0KPiBDYW4gYmUgYSBmb2xsb3ctdXAuDQoNClRoYW5rcywg
SSB3aWxsIHByZXBhcmUgYSBzZXBhcmF0ZSBwYXRjaCB0byBpbXByb3ZlIHRoZSBsb2dpYy4NCg0K
