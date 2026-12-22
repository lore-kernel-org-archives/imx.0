Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921343;
	b=5lG9s9hjW22HeawHBoosW8jut6cXZiNH8lob04Eawq4h20kDLKDXkCs7pSiLxAeKWMBR
	 9SYetHgEiXrnQXVFHHg+LSaDKVEJGVD4L4KmnJiqdlTyQix5stX+OPBRkADK1idrTfWVg
	 gsEopE70MC8NcOYzRkrRSkiH7s2C/nl8fNI8WRSQ2KXf2hW3sUX8WcNd+p31oLHiCOwX1
	 P3GLaQv95Uh4dwnxDBHaoyfyuw2PFryd+CKrsw+BbC5lPOHS0ChmKwD21zcKM+8fP3NNg
	 NKnvu7Z+sTH8iCUHVsMx+f7ZGTQ5FCOcaayHFpzzOSrSkpb3mIv6UGxxRyuwf2ROF5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921343;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Y+PqiopiRSaTkgNa9Uo32242iLCajltWETZu1XE9DhY=;
	b=3y9bke9rZqFgHKMNWCOW9BlMvSFSKl7b5if0LsyZCLzNNyRdIwGmqWTBQ1ILpDWpHoN6
	 g/wuJ2qkMQrHARWbOIIiKLf21E2INIHl65qULniYGP4L1hWXHulDBt6fEbvi+F+518hU9
	 Dp2OxcDrRWX4D4/YBoN2+cT5ha39ChlUPieA0LcY4tZOAlP4kCJrrH1+vNYwSBVtosMqp
	 ghQD2l3DaMdwpGEOr/i7TDBtIhBtVzXHvMG5zXZ/hN5ry02oEhZLIDNxtEmd805PKg2GZ
	 gVHpTZCJdjL4gBJ+lFPw2uAbRm9+pW2fmBRyPdmafzcuWWZrfrEAdYaCg7UR8UwY2Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MSyBNrd7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.66
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013066.outbound.protection.outlook.com [52.101.72.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D55A606A31A
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D55A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MSyBNrd7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qpbhwzRibLSXfJDmSfHiCaylSTR8Y2PrNffecGiXzCuTB4dISKf4uX8PAVGFXuxlwSKecpjpl1Cl+IXlMYtyGxPOgJ8wHlTnBfJisiBzWDsz9khOAVLkjOeNmc5mvOFcVuBj7S6L/vTNr/N6P5ImZquINf1dS1K+8Hh3wCvYiiKUrwL50uZc9MwY8U9pzaVxvS0F8IUCJQvCQoK3LC6SxQYB4VocrExRpNNvNdq/Ly8aoXrMe3N2x58zgulsHbeiXA5ZMCubok27+V26Wa85oVW59CmLvLtKVqTdYkLtnH4e7DIMJPFcoR9DzQz90lybu3S1poMJRezwC3wqq+m7lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y+PqiopiRSaTkgNa9Uo32242iLCajltWETZu1XE9DhY=;
 b=P0MppMWQaQoOFKBD5nLYUL4xmFk6aOwX2MHKw34/Ei7spd8SZ3uAWQv8Kbk3x0jvot2j+c343um/FOkV6Te0j0cc0xhaZ3+QnGeppacLewO5Ek1+uVIL6BFEEegrtoLxB4f/9HTGUBSA11dpiXSgFueK9VXYnnmBvnLaESgFWIRbvXNsZ+BxAT7ZUFdLy/owh9En1M9gLxFX1vY/f9RiBfAaGIzajlWNRvAphmGlV/+ISSBZ9kBFengpgdbU1jfv2JkwuGEdFv40EnqpNEEV1AJKgXcRNjCh+twnIGi41hC2zwJZMww3HElPQExZIWvuqDL+s40Jrn2D+o/RVvD2Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y+PqiopiRSaTkgNa9Uo32242iLCajltWETZu1XE9DhY=;
 b=MSyBNrd7atZJrRa/IJSYBKRrJn/9aGkJTzLT+pUrNP3nLyN1HJqOOEqQmMtYNrhMWQpMUW9GFLqIjD2StK6yXeKKK+b9fnKHed5uPDyQ9InfYFBt13yqV3EfiG+sShXHhzWAHjFROxBsX6knaXB/8cHELAKkeojG0g2ot0SlPozNpnVHL/EfqDmHZIJ1zpQ/V9a6jWaGVNL5v/UxcekBPOPo2ZbTucPu+ahy7ChZjauxkW96Pi7ivifw7K9uhZdJG26FPr6SQBTaZDQkEvI1tYOge93Z0h8b8lKg1JkK0TrVR3ScU/E44x0SNFZ2YLeZcqG5OlsIUAf8mzAeIChoyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by AS8PR04MB8070.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:40 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:40 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:40 +0900
Subject: [PATCH v2 3/8] media: amphion: Power cores before checking state
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-3-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2PR01CA0030.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::15) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|AS8PR04MB8070:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9c9582d6-447a-45f9-bead-fc44f459a89d
request-id: eeca1882-887f-4a50-e73d-08df5ff5cbd0
X-MS-Office365-Filtering-Correlation-Id: eeca1882-887f-4a50-e73d-08df5ff5cbd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|19092799006|1800799024|10067099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021135927099003|261009223027099003|261021121427099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	MkaQ3KpTUPnFk2Cnso9P47bvU+bzrSnZnUiAY+F3oX+T88OOa8Ez50BWCKCKKrODyZWB1oCTjS8zjch+uB7SF1f8ASiNj16ymXcRrIM5jOx3gsbh6bOyU9YeN8Cjsn1w8+5twf67zL/tvLR3uEvbq8++bcQORve7nDho653kwDpjumbAIJRx3LhFAp8t3T+F8zcqFMI+m+MTfcSadI0ylW3zGMBX6KwHX8ByNejnp0c9ui8nuSvGAybNCxMQEhvknVCPFlcEQc0sza8SWR19VCuTq11/orqsUHAcaP1Wn2l3k2veaI/Qt/Fh/+lKjIRurbm5cAuOXA4yk0ZrjwqRV9C4GA8c26RXPpnYEVWHWPH7eyYLBfTE3NxF4ogXNw++43l8PYdCmbzRTHkIUxcySIRoGm47GSWpToxIhs94O+IWy2kk2IpvJJZ/YxIa23/GCxlmnNjLc2PYHlYztcIwGkm61d5AaExIm1QrBngjr0PGf4dRcgockwebuWBIqwmkEC5DnnPB7ab/7mZfXUHrgU46cEaBZVxxutlPTlhaw00q8oAzhur3GSfrcBJ3u4jSMpzaESZv2p1K62eNIEHNRyZ5D4dbfcQ6GJFkJvV3BRcu/aUmixI4V365x4fSwdl1UC2Bkws2g5EYg7u1YnMIz+BNzRGGwkSBU1kKcHgeC8I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(19092799006)(1800799024)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021135927099003)(261009223027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SU5FZCszRkRiZU9EdnU2UUxacFRQbVhheFV1UVE4K3lDNm9nc2JiekNtNFFj?=
 =?utf-8?B?djF6SDhBdllhaFZ2NHlsZVVsclh4NGw0dUF5eXZMTkE2RFYxQjFQY3VDQTZY?=
 =?utf-8?B?WlFXZ0dkL0NoUCsySnhpRS9hVjJuVys3OVI2VG5LMytxaEErSlByRHQrTVps?=
 =?utf-8?B?eENtcGlOL1B2SXJsb2VRdUpXczMrLyt5NG11cVZGNkZPT3N0RTVZT08wbDM3?=
 =?utf-8?B?NGNvK09zclN2MCtyVEhiOXVlUjhpeklTcVo3cC9RVldFRTZzamVtMFgrQVlu?=
 =?utf-8?B?elI5akRpZWU2a2pSaENhUzhPYno1a1RzSHBFSnp5OG52T2wrQkxzMFB5WEFE?=
 =?utf-8?B?SlNlaE5UQ3I5b252UGFkWlZwcERNUW1XOU5PVTl6NkR3MzVldGJwaW5UYXR6?=
 =?utf-8?B?Sis2aEp3WlhBWWtpZnFOUHE1bXAva1BwekRCVGZsZEh0YjVNZlRwOTNrQ0VE?=
 =?utf-8?B?aTJCM002OGdhU0ZUMVFucEJ5ZWxvOFZLc2hTOS9PREpRU2wybUhDM3l1S2ho?=
 =?utf-8?B?OU4wL0IxVXR2NUUwa0trbnF0bFV1MEdQLzBURGRpVytySlVQa3JnR3Zqc0F3?=
 =?utf-8?B?L2t2eUJBejEyUTNXbUxxZm9CSzF3aktsMGcxdVIyOU5pNklTaXpoQjVRMFNi?=
 =?utf-8?B?cC9oSzNZeXFoTVlwcXkzeGg0S25kb0svYWxrVE1GdW9BcVhLNGVGUHA1eE1X?=
 =?utf-8?B?ZkhveFhDL1JWTUtIRXpGakhUYzZ6bnBtQVJSS2N2WnlKaVhPV0lPNnVLbUcr?=
 =?utf-8?B?bHU0UTd1eFJPRmpLR1ZlQmNzVElxSlFVRllwdTZkUDk4Q2ttUExsQ05rV1Mz?=
 =?utf-8?B?UnNPQytVZDA5ZVcxQUhMSUVCY3grSnR1YVNqaHYwMEFBa3k5ZmYzYXJYclM0?=
 =?utf-8?B?R3QrRC9sMWs1NFlUQnVmbEdPaHV3ZGtiZHkvWGVwMTk5dk5VNDlUK2NFTmV1?=
 =?utf-8?B?Ym9uQTRSMGdDY0FsdDdZa2dhLzlIZGl3VXJqeTExV2haeW9LKy9VSkhWVXJy?=
 =?utf-8?B?RVdjWjYyS2lBbmpDaktRZDNqWXREWHFWaEduQzlUbXpHMlJsck5TMVNiaTNt?=
 =?utf-8?B?KzNNVGVrQXR5b2ZWTTExMllFbjJWL0NpajJEQ1V5WjJjWkNMczBjMkY2dXN0?=
 =?utf-8?B?RTB0OENoNEVsbUcrWW53YmtQcFFwcXRuS2NjelhBb1h5d0VqUUpjZUVNTkdL?=
 =?utf-8?B?UFNwOEdDUEFLdUhGSVR1NmxYeHZkamM3eUc4bEVhc0w0aDBDVFhodDU5dG9L?=
 =?utf-8?B?TDg4Y2N5SnFHQURmWXNqRkZoUTFEckZKZnFsR2o4eXE0VkZTd1FoVHRFdDdj?=
 =?utf-8?B?YzNLSDBGMGxScFB3S3pKSFZoSTFjVHRMVlJqR2orNEdNOHhxMWpsQ3NUTURY?=
 =?utf-8?B?WEZJMnRXQlBnNUQ2VGN6ZEQvTWVZS081eFN1cWlzNmdETG03bzB6MmN6ZFVp?=
 =?utf-8?B?d1E4YzVzRXBnWDczMVkrMHhudmhPd2tWZFM2RG1CWXVzL0JJc3RWMFVSK21u?=
 =?utf-8?B?SWtGQ1NhVHNpcm4yRElRZGJteGgwZEl6M0tCZFVHOFIwcTZ4Uk9wUXVIc3Vj?=
 =?utf-8?B?c284SnZTcEpTUUJ0RGMxUmhiamtYcEFFT0p6U0MzYXR0YlhJSzB0TzJZQ1ZS?=
 =?utf-8?B?ZDBoVzVLWndOVWNkM1dSbW9LekZ5V3I4cEVnSlJvNHZlNTV6RXVGNHJuM1Vt?=
 =?utf-8?B?VHZOUmJGbDFwV3Nzem55bUlzZ2RGL2NEa2RQQ1JteUMzam5KN28wOGQ5dEVS?=
 =?utf-8?B?TWc1VWNBbWI2RXYzcFU2MGo0dk03dXprajJTMDZ2YWtnamhWdHdPZ1g3Qkho?=
 =?utf-8?B?UUxvMVZBSFF5YWFRSWNLc24vZXUyQkFzUHhEL0FSZUsrTW4xREJCSzY2M2RR?=
 =?utf-8?B?YXVwT2hqYi9XVE95OGtBWGRrVUNIbG55NFlObTl1dERkVUFKZkNPb1BmUHJD?=
 =?utf-8?B?VVpwNnp0aDJyL3loclFTclJvejFva0hIcUZDK1VqdHpNSmlkZVpVb0lFc3NS?=
 =?utf-8?B?bnJVbEM5NE00UDQ0cmdJcVlyMXJwSGp2L1IwSlB1THVBRU1wMlloOXI2RWNF?=
 =?utf-8?B?a1lxQjJ0eW1ZQThQNWNCSWNGUXBwU0JmWVd0UnRoV1dtRnpNaDA1OXJoK0xV?=
 =?utf-8?B?OWdHRTc3NXlQL3Y1RUdla1R6ZndPUWJXOTE1djV4WXhIcFYvSlVRS2xkV0lP?=
 =?utf-8?B?WXBvM3ZUYlVzdDhONzFuTlB3TWRXck1mUU9sTEl3K0h5c25TOFBndlFqYTFk?=
 =?utf-8?B?SnRhV3p5YkxWak9vbDhMeUZxTitIZFNJMERTOEdWTnNtOWRLUjJtMHlmd05T?=
 =?utf-8?B?dWw3NVFzbExLK0RUWjU1d0FnVDgvNm41RUpXR0tSRURET0grNVQ4WHYyWERF?=
 =?utf-8?Q?hCOZLu78lh4Vo/c0fOTYr2Sy3M+KbFDYKbG4M?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eeca1882-887f-4a50-e73d-08df5ff5cbd0
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:40.2152
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XEectymPkAo9tMy2dogWRlFfVEHL/Jsoi+WWa+IGkisvP5Ly5o2t2t5yzvxq4aJ/fpdmj44nNSlN+M1o524OpSZX4OPWa/3uZcWTqPWQsQNbCLhJJOpcx4te8EDYIiV3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8070

Core selection reads CPUWAIT before taking a runtime PM reference.
The register remains accessible in the default low-power mode on
i.MX8Q. With full runtime power-off enabled for testing on an
i.MX8QM MEK, this read caused a kernel panic.

Resume each candidate before reading CPUWAIT and skip cores that
fail to resume. Keep the selected core powered through firmware
boot or restore.

Fixes: 0202a665bf17 ("media: amphion: fix a bug that vpu core may not resume after suspend")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 60b3f1058325..4742420b9e37 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -198,10 +198,16 @@ static void vpu_core_update_state(struct vpu_core *core)
 
 static int vpu_core_try_candidate(struct vpu_core *core, int best_count)
 {
+	int ret;
+
 	guard(mutex)(&core->lock);
 	dev_dbg(core->dev, "instance_mask = 0x%lx, state = %d\n",
 		core->instance_mask, core->state);
 
+	ret = pm_runtime_resume_and_get(core->dev);
+	if (ret < 0)
+		return ret;
+
 	vpu_core_update_state(core);
 	if (core->state == VPU_CORE_DEINIT)
 		return 0;
@@ -209,6 +215,7 @@ static int vpu_core_try_candidate(struct vpu_core *core, int best_count)
 	if (core->state == VPU_CORE_ACTIVE && core->request_count < best_count)
 		return core->request_count;
 
+	pm_runtime_put_sync(core->dev);
 	return -EBUSY;
 }
 
@@ -228,6 +235,8 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
 		if (count < 0)
 			continue;
 
+		if (core)
+			pm_runtime_put_sync(core->dev);
 		core = c;
 		best_count = count;
 		if (!best_count)
@@ -384,12 +393,6 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
 		goto exit;
 
 	mutex_lock(&core->lock);
-	ret = pm_runtime_resume_and_get(core->dev);
-	if (ret < 0) {
-		mutex_unlock(&core->lock);
-		core = NULL;
-		goto exit;
-	}
 
 	if (core->state == VPU_CORE_DEINIT) {
 		if (vpu_iface_get_power_state(core))

-- 
2.54.0

