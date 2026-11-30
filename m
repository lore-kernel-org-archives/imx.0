Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068674;
	b=D5Kxy6sb9ci0W9uwmc4k3b/ZD/BgthwugQS8QxZOLSXzUlTS8tiQEYZlIudqBfWMWPEu
	 moJ5EoLi6+deDMeZCRGWFr9VdZD3vjODSBlbUj4cQSdYKo5U1kZcVoWkPV4erxq9YFuix
	 69KGNG3RXWU6Paf/aCdkPdHi8OHIofYRUUy6QEeKLYjAljNzPQBxcLGx0nJ/5HFjaf94q
	 SMw+K64TozzYANGGJoC8mvcEXCvNziffxWsEc++WhHWf8rUAIbz6dOUWamncrorpAeR6F
	 8D+0Xb5P3o0kSlaL0dMKd5mGkOpqJGpPgUPHr4pYxRqHWMm5jEbrcIqAUlOSbigdFeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068674;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=juVgBczJ+pskzvMyJ82RJ2O4/ymIPNNZ6H0YWUGw0RA=;
	b=YQStgyILEBTHbR4ypLf6BOJU9fBkSSPPgcFAYSTEfP5wrCiJ20uYR91cbGXWWzurZs9j
	 0EOa4IbRKyRDRfcIZ1S0S7C9CgoxQvV15ujnPjA2AK/x2Z1oD+DQ2Y5NXtYFWputSu3+Q
	 Q8p9FqKteifF6yPGnDWK1aK96MCwIKvzLiSU2mA7MfCraNUrZ8CNIr9IZxaoT8EgVOeQk
	 BiwRLiVti8+7eDK6GmS749SqZmdxGynwJv7suve3xbMwigvQ5UalxxN7WbGZxRLGEKXBW
	 lA/VGPAH03iBgAgwMOPKUw6S5L210nh6yXbTspMfMOz2dfGzLmaiiIULym8bf8cfi4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lBL5cc2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.29
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013029.outbound.protection.outlook.com [40.107.162.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31603606A32C
	for <imx@lists.linux.dev>; Mon, 30 Nov 2026 19:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31603606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lBL5cc2Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XnNoqd/fdQrDcUGKjfnZP4qhOQaPYqLtgJSP6HGQ3/gsO4l04uHNj09gfkieJoz0O5I4EmPmWo+bmPrnerZQqReYHRLZ4Hi37hIKmdFT9cUGGpwzqyJavnv5YKZJm7oyH9uiSTYphsyG/jJvgcj0w0xkqMpwazWIPf4K0rm3kdneEAnQdHE4SuQWLDVdmqjBlPYaberZjRWqad0NkyaKBH/iD5q58le+zqAXaP0SWtX0QLki/i/3i+NkQD4f009xfDCkFO9u1INh5sW3z2PpmKkzPybFjOF580/4rdcqMTpcaT3/Pp2bpKq+Cnm12/ICti7NPE5Zx26xVjqrTVBvcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=juVgBczJ+pskzvMyJ82RJ2O4/ymIPNNZ6H0YWUGw0RA=;
 b=VFTmSYSKkpc4rhH6Jn1tcL+hXlIoDEegccVKF7W9f+6W6KOPdo5VSFXbO60M2aXmZ2gkQYHAqu/EiMXUlrwJQGfw0fKu8D5MQC2dAcV2uFJw8aH5/KekBGMQYesm0yEDzrTBZQFALAKBs2Ng+b1jkPSfIRDMsExdvQ9i8rCscGrj45Qi6whbOoCcjIyodC3viQCz7AjM6roc09b2Tk+M0bwOS6UORewq47IQuaL4ioECp3+d9X0yn8v6ZW1lV4ddLXNcQVJgZEfKZQkREuHZsReqlswWyOllD313z49z3ZCcCVCWt8jXDO8oFvj2GZ9c3BWW1WnYdr65/V66z+8+IQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=juVgBczJ+pskzvMyJ82RJ2O4/ymIPNNZ6H0YWUGw0RA=;
 b=lBL5cc2Y1uH0LKOVMBZOx7/koG3jzCzir/+8sxyDXJqIqI6vaafixKQKXiLVduhR/UqVNmTjNt/qur0bHP3RNG+i/AqDERYWCZ4PY26TNMGkKBTSK+MhN+/Lq8wHcHphZgoVRWTZl3xYJvwLPB8RTDyb/FhN5yx5E9DMZrzMncU9PQjzcwMRMleeBseRmNmicsli7H3MTfabC71+F7kXDtOdogsXWNGT2rpckLc+/L1+LjiCPoNRVk7r+C6Rtto5QfxxelQSRsqDHzFKbWg0FClylstJpnDxcF2prRtZvZio4uZ9H19tgiHQIRgWRUjoakvYkqj/T88YawTdwljnfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS5PR04MB10041.eurprd04.prod.outlook.com (2603:10a6:20b:67c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:57:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:57:50 +0000
From: Frank.Li@oss.nxp.com
To: Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Zhu <hongxing.zhu@nxp.com>,
	Sherry Sun <sherry.sun@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: dts: imx8dxl-evk: add missing dma interrupt for pcie0
Date: Mon, 30 Nov 2026 14:57:44 -0500
Message-ID: <179606865916.2102912.5928758094523154038.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125094438.820864-1-stefan.ghetu@nxp.com>
References: <20261125094438.820864-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0009.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS5PR04MB10041:EE_
X-MS-Office365-Filtering-Correlation-Id: 918495f9-77ee-40c0-6571-08df4f1c3675
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|1800799024|376014|23010399003|19092799006|10067099003|56012099006|11063799006|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	89b+/A3TV38UI/0mAeHQQ0wgmvpDVelof7SymKbpAxCQijQUm3v+Soh12W3Zcep1wDbxCVZb8Mav9Yy3DBf4V8+U2Jn7ixgga43kL1KVPtoAe8KP3OprHeHZ4hwAm93ANDxPTv89tV+gx6H1FoEJ7Py7l5LRIkbfMZomn6/I/JUyur50Zxkp+BtJ4gn6JkvpmtSSIdhfnekO4dxKYfohmmRTR60Li2nlECiqM1R95cGwvE02fihZDxTvQF3MZKHbo1PBNHUMTiRKdwmFYR974cHoGkw+6yM59yMQbgaLHRoFaT/5Rvo3E49KSbPjlvr4bBwwupT0/GQRytQuOuaiMlBcYj22jyMcoUSpbci/d6kMg52jKm1hWz4A+uIE1C0D4Sm7qOKl3oUhOaPACqcsEMsSC9DTN3UsfvJzIfK2TDWTgnIA7fLZfd5V6F6BPVhSZUGZuPzhTl0Cu+JIDcRn6704W82VfrPmZFkk+O+dFzSRy06sQTgxSf0kXnV0OAIIZmo/+/Tz6V3u+d+huYTEJARj9Kv7QnF6RKMRdI8dsHchEeanjYx5obCWb8qTDJUvs3NO4XVPN9VDVWyP81hKzUhTwXl5Py9HKU4HNOAhZy41tVpI5MXMnhl6b5O61dFtCOzDm8g/n7nqHYA2+wnewM2lmvBgTbmf20DDetnxh7o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?alpVTnR5R2lDTTE2ZHh5dWpacDhleUdmVWZPN1MxQjhEcUhqRG5ZS0dLWktJ?=
 =?utf-8?B?cm11QlFNeVpoQ0x3VHBhblFScnRKNzJTakpDU2I5Y1dmNUI0dnRpKzc1ZXh3?=
 =?utf-8?B?Z042Qyt0cG02TVg5Z0Y2aVFoeUlDck5OV0JsV05NenViME9VZHZKUVVnOEl5?=
 =?utf-8?B?dkVscmlEbjROMUs2NlBnaGd2SHdWUnJIYThDOUsyZkJUTFdtZ0VvKzJKZUV1?=
 =?utf-8?B?TjR0eHlPTmtFWFJPSWs1OVY4M3JQMXJEQ0p3N2liWXY5TlBnRzl1L2g3a2py?=
 =?utf-8?B?Q0RGeXc3TEtoWnF6R29paXZaNGFQWTcvUDdzdmJVSmdiTTFuNTVpWWRtWmtz?=
 =?utf-8?B?dFZ4S2pQVHY2ZXNJcjk0RkhTMEtZZXpUWGJlNnlvVVVnbkpVUFpxT3M1NDdn?=
 =?utf-8?B?c0R0ODcxeWNPY1lHMTZkT3RVQStDbE1td01vOFpiYnZENHAwdXRRQ01hWWtK?=
 =?utf-8?B?TTlDT1BYV0ZNUSsxOFpVWHlrN2Rvak5VUld0WmhYNFMxRE5QNzV1eFRqS09o?=
 =?utf-8?B?Smt6Smw5VXJQUmY5VG9nTC9KZkw2eWlNb09hdnJJTHBUQnRicDZZVnFqL04z?=
 =?utf-8?B?ek1kMUIzZmJNSklLRGk2a1BrWEMwQ2YwdkdteFQxQk9waFdyTHl6SE1PRndu?=
 =?utf-8?B?aG9Yb3RUTSt4ZGRJYWtFazV0UlQ5RXNIdVR3aDV1STZqYi9YZTVvUWpmTXdJ?=
 =?utf-8?B?L1d6cVV4MDZYTHJVd3NYQjJWLzhMWjlZM2E5eC9kWWloZi9RcTAyYXdHSXRm?=
 =?utf-8?B?cXRwZ2NNZUp2dFQrUXFpamRZc2FVR2xmUS9Ha2NCZ2N2RFZWUnV3QUpXMzNZ?=
 =?utf-8?B?TG02TDBvQzNwREFObFF3M3lRSk1BQTRMckR0YlZKYUNpbHVTOTN5T0JxZDl0?=
 =?utf-8?B?TlczekZ6T2c4SWZuNnZraXJHMkFRMlp4QWRmdzdVb0xDUVFsalpORWpxc01x?=
 =?utf-8?B?eXFFWWozbnRzQWh5SzgvV1RHWTgrcGxuQXBUSjYzSU1kVmhpNE5CNitDRmJW?=
 =?utf-8?B?WlBtN0pxbEd4ZWNzMnBFVUhWMzRpaVZoOTJUSkdWZlB3Zk5IVkMwRTdhSkRm?=
 =?utf-8?B?SFN6ZS90YUVTRnprNmpPMDJwNDZtQVJ1ZVJpWVB6VXFTU3RSZHYwU2lvUnJz?=
 =?utf-8?B?bWV5M1ZYaUdjM2Fkc1M4ZDEzTDhuOUxmR3BCa2ZQY2xUbDZtWjBZTHY2VU9p?=
 =?utf-8?B?Mi9rMUxGTnA5K0pjS1BIK1ZoMGxGSUM2VkNqcTBVekl2em9LaUxPaWFITWh5?=
 =?utf-8?B?dVcxdlR6N1JQYjZEUnB4a1BnbDJwV3RMV3FPTEppQ3JYR3BhQUdXTE85Um9B?=
 =?utf-8?B?OWoxbHdkdFJISmozR21QaG9nZUY1am4vdHNpOTVGTEorNDVTSk5YM0xiMlFp?=
 =?utf-8?B?VHlRTHY3K0Z4MGZyZk83Yk9aNGo0bWZ5a1VjeHoyWTQxK1FpUW5ZK0l0RFEy?=
 =?utf-8?B?cnV5VkJPUnNzVWxiR2pERlVYdVphQ3FkdzZTVFRLeWRDYjMzV1pRSFdSMUpC?=
 =?utf-8?B?N0hSL2owQ25WQ2VNWjhQQWNBN3lhRk1BRFlVeXJZRlhBblBRUWc1UWtveEdy?=
 =?utf-8?B?bktJSVdVUkUxSU9FYm1mMk5YdDcxbmF6Q2h6S2U4YTg5eFEyMkZjYUxkVkZo?=
 =?utf-8?B?WVFkWFJ3czlJTXNPREFZQU5nQzVoVk5teVlhQ1NLa1BTMkp0Z0hPMmtpdHBK?=
 =?utf-8?B?QlliSUV5UUt5eDhtUUhwTUlHUTc1eFVXcHJxcnJ2bnYvM2N1VXJEOTNla3l4?=
 =?utf-8?B?eWRMdlVERzJJd1pkUXczbXMwd3BNOEgzREt3RUI0L3ZTV2VoSy9MOUxXam92?=
 =?utf-8?B?QmxnbFdHSjU2WUM0WmdaeGRZNWFXQW9BcTEyekllc3JFNy8xMDQyUWZvOHBF?=
 =?utf-8?B?TTZEQ3dUaEdkSkpmeU5qaVdWeVBvZEdCcEZ3ajFyMlRzbDhudFJXVGZzcUdU?=
 =?utf-8?B?Y1pwWUlmTWpBblplejFBMUhxVXYvMVJLL1NEY1MrUXpSNHcwaURqQ3RXTmZO?=
 =?utf-8?B?bk93TFRScUtJMGVaVVlFM1BHV0VUVTA2WDBuM202bURLY2NHTW5DSUd6R1ho?=
 =?utf-8?B?bFdjWUlyQ2FFL0hFSXNSMEl5cFBZN2NKWHR4MWpqU2ZoZyt3dERvcGVwR01X?=
 =?utf-8?B?bFF3RW5sUTkrODZSY3JTUURJUUVnZzI0WVVKYVpUb3doVzIzeXFOOFlieVlQ?=
 =?utf-8?B?MUJpSmJXaVN0UE1nUmxaNEcrYmJEOXVoRFAxOWJSdkZyMFBTV1dtNTNLN1dv?=
 =?utf-8?B?b1laYnVYTTBxdk9vL01vcDVjSmRCNUN1SHMyRjVIRjV0azZiU1JxZkN6SllL?=
 =?utf-8?B?OXBPS2RrZGdxclV0VEJUclZQLzJpcWRYd1MwN2RIME02M3JhaWJqajVuSFh2?=
 =?utf-8?Q?NOaUnC7LM0ZwLiFRcLntUs7FelJUMwVKVQfkr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 918495f9-77ee-40c0-6571-08df4f1c3675
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:57:50.1999
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7eYImVZP6oS8TfTfDpJ7EdMLDPZ75le0bm9Yx1HbHVDpiwfwQDUKXGUIuyjQQjalFoZKPQakAr+++0liwKZf/fb3JfwQrUDkAS5PY7M3C5vuanSabW1QLIOOpZ5JAE94
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB10041

From: Frank Li <Frank.Li@nxp.com>


On Wed, 25 Nov 2026 11:44:38 +0200, Stefan Ghetu wrote:
> Add missing dma interrupt for pcie0 on imx8dxl-evk, otherwise it may
> print "Invalid eDMA IRQs found" error log.

Applied, thanks!

[1/1] arm64: dts: imx8dxl-evk: add missing dma interrupt for pcie0
      commit: 2a4c9d653870ba716cb65bcd1d151f7c77858a39

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
