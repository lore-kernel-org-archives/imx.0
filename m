Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921350;
	b=Cv9kWVp3dY8piUiDRJagC6s2E0GyKEjSaXT+dA5afyXRgecM2b2bCzoLdzmP89lt4k9r
	 HZ+ROlvNwnIMreqgUd9vmzihtF7KjnzAw3h0V4xXh85FrsKOyIm0+oclOlFJLYXsiMW6U
	 NfdVldSBnXZ+mHHDTw+Rfpl3c4a8omD65kVzMs7iPZerxuJPNEYE+cds91DN9XPlYYb7f
	 IwBjIf7S2a7dnbiIJJeKhN9Yry5fmd0Rpg1ZjIa2WcE11DxXTEs34RCHg0VULj8V1x67j
	 zEdju6ZgDX4KQSlAZslTRvqlrVWGhnlfrjApj5y5nAbgvReLtpaVow7IQYI5K2g/tuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921350;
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
	bh=k/dbDIyihCPLv+96XvKjrVGXceLeCWMtxqtyAidK9mc=;
	b=5kTXIe4VYkcO8HQoCxt88kdC5yZR5BGpdRzuXd390J7lMiG4zswUcEbEupV+jC/HM8Su
	 TiYS3Ut4so4/cY6+OCJ7qe5B+lsax1R6FImmMUondqjLJfi2H1rs/QfbDxIYAgtFEruC3
	 NYyRhV4llL5BIrqB4Hq4jUFjrdVIEmn5ENX2qg/M6EwlDvMxZXXxfWQVQOe//0QIzC7D1
	 0mog3MrE0YgrCBek8fRMH51/FHfl4a6Ft2gt29jWNxkkMK9Ff9830k2yTNT9Re2saJI2c
	 3NMuONQI4+UH6nI4v9S9WGdw2dI4jmbbUz0ipo7HIfVYJPRfxDttZNdP0s0UIkxFCUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BuyCQfKk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013026.outbound.protection.outlook.com [40.107.162.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B4E606A334
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B4E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BuyCQfKk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j+Zrh9rkF6OnDhImWBVd1zJ2wE5YVBBX7bS0Wa1PHafJ/nlu0Yp4DJbeggFTm0vhr16F4bpKisybe1D5KSzyK1a+d7bjJEzqsIbvpaW+VZbiEmcOI629l0bvG/QSHawFUBb28NlACbRDL+PTeJrJKpNTenLugemIKMBYua2HYNztKqKyQ49KGcPyfdaw2iuk0eeKGnb5DRV/l6KCn5ID/SOO6JtSg5Y9+bOAhtfHl1wIiRhgwQ7nq+kju5Mx6LK440k6Q/uj7yv2ClC/cppAxMWfUfF/9tlcmoUXTR5rEUCcv8RGJRXoFLvFl0RGfuy5+mYqNm7l9hO7epM/ftIQxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k/dbDIyihCPLv+96XvKjrVGXceLeCWMtxqtyAidK9mc=;
 b=YeOYjQeXIyy7IWEcgpS6Enu6Zl/XyA2qj1C/+NaoFrlkoEk3+HKgfBXd8TLZff3k/OAIThYo4CQ6BCPbtAn1F/Xv0CIwlPDc7aWyUxDFUPmUprpuSbCn/DMMjhQJbWTzpMHLHYkUSP7A2acTM/Uar2o3fMaJOnIZSPUdIbdad59v4ByMms+t8FeK2mymzI3rHPNPqPiUMfO92xR0DivZzgLt3b0bpSOOA5j1wl4ipm+0f1FO4gilV8P2ISbctunJCCGAQqx0OIvkPgloJV4TM2pDi994J1PB6IBBgAJU4/jUFATVMm2ECxG5aq5C5mKQK2MCskvQz6oM3sObjSxqvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k/dbDIyihCPLv+96XvKjrVGXceLeCWMtxqtyAidK9mc=;
 b=BuyCQfKkmhbkVSA/lWnSicAGcGtmFN2uRgyTvGEbHGY//hjkyFYAOqZlh9KMq18AcTZZ/lxOBBC9i0OoDVvYe7HaVbrkskFZ6XTLq8I+wmqLLEQ11FQ+X+FDa6oz8uX6nbHOuLLKT/+dIlMKJc9qtiVy1paQSDCDbBe8FeiJSIylSMDhh16Xp1fe6TGFJ0qXpVv0CqofJbtgjnobhVgheFTqCz6mVKFuDLDu7v2KyibtGbTElnqB++cfCEDrQFZIIy56evUIo00fgPq1QzAThbAEUG8Ix4ExJSvIIwZrVLU/dmsTngO992RKJE+RUuX/091b1zIWmSAWJ1UjpR0CGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by VI0PR04MB10102.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:46 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:46 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:41 +0900
Subject: [PATCH v2 4/8] media: amphion: Try hung cores only as a fallback
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-4-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2PR01CA0035.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::13) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|VI0PR04MB10102:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37dda601-c3ae-4eb4-8677-b7cf21ee18a7
request-id: 9f5ab94e-c8ae-415e-c847-08df5ff5cf66
X-MS-Office365-Filtering-Correlation-Id: 9f5ab94e-c8ae-415e-c847-08df5ff5cf66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	HjzugLisG14rSlrDrlWALeS/apRa3uv4wgNEote1sLKO0RpbMa7x6OzwGCzJjysxhuaqbFqnVUHatE/R7G2eCuNmSonyT0qHjgbln53JZED1zr4SSkpSkuRsk5BjuwHYdoCFVaRxBwcIjEzJ7FeGn7h8vDjiBakUx3259skLheT5zDxyTm9o3Thr/o45tvltxvrsddOxIBtQ6L/4ELZIrAXMEUNttFn8e9uJL3aVdRQNj5K/7wXGTAgO1elPgPssFT78CYXqqjVnMe/nqejMYR/mmkNbq6A9wKFjMgaIiPk87bUNLALcKuQu/RxYxGFbrePuZDq2hXbgIo9aYUUTQyobXvXP7Y1yKPhxzKwyCK11cCE3w6NF8RKad2tMHso/+u9ysDyuTzZVwQcE8m4ENtIy1FK8wID18NgiHHYE4LxKTTv7YpC4XRu1BUuif3eLxQsWw9j62kQV5Lb9Sl8oOVH92Dr02q2z2qCglQ/w3p422VckOifcaVnaSYbPuU3V8HAnJLgrjbDHMY2RAQOXtgGgMhMarB7opve8KkVlrEzwYzjr576/idPRLa3ccx0bXgYOUmOhgTnOfuCWNrnupB1dD+LYkhfBkMyK0b8vWKbgS3akRRgWkPeNuFev7yJEs3KROJ2eeWyUX9uTgOGPq8F5fIJ4hsdcX4CUyPb9/28=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUlucE90cVJrZFVqRGU3SXNpZkRsOG92SUVnNFF5RjhOTmwvdmFpVUtIUVEr?=
 =?utf-8?B?THNSdnpQN1dlMUp1ZE1HaHUvV1VMOEYwM0lTa3pXZ0N2dGdpcVU0UUg3VjBz?=
 =?utf-8?B?MjRkc2IwTGNJb2dwWHR3RlBOOThKZ0tVVDRrUUJHbHNDR3B0UEZBb2ZzU0pr?=
 =?utf-8?B?M1NzN1B2RytSdk05cmllV2lsMDJ6VUh2U09OQ2VrZWFqcFRNU3R5MHpScVpI?=
 =?utf-8?B?L0tabHpQK0Nua2JaTDhrZ3hKWWFncGp1ZG1DZzBqWS95UVpUdG1QQ3ZseHk2?=
 =?utf-8?B?T3NzNldVWmYwQUpuNitlRW5YdDdzL0RvN2RBYXJwcjYyOThBMk9DSDJDbFdJ?=
 =?utf-8?B?dm4zVzN4dm1BalpvQTRsMVRHMEtsUGtQa3ZiQ1NIMjFQSlVlSXhidXU2N0VR?=
 =?utf-8?B?bk9KQjB2WkJHcmg5cXFkVkJPZG4ycEk5TGdwUXRqbmN2ZGo3amQwd251aUlu?=
 =?utf-8?B?SjI4d1VYTWdENHhqV3FOUEFaWGZJUnpGeFh4M0hQVXZsa29ldUhsR05XVFpJ?=
 =?utf-8?B?elZGdlowTUx1UFMwUXNGckF2NElRWjVicU5IaS9KaVpwSHRGa0Y2TVNxLzVS?=
 =?utf-8?B?MXNsL1VaRk5ISlJxbGg0R05RdWJmVUVaNjZpZGhSaWpiWDk5MldpczlUc2hE?=
 =?utf-8?B?Q3Z3U1FEY0Jabkt4RVdPSXhVcUhBanRXUyt1a1F2dE9ZYWt5alExWXZCNndR?=
 =?utf-8?B?QWFwb1BHNFBud3I3WHV5VUFET3g2d3EyaC9Tdm5KeDFXOGVUamNoeWx5U3dt?=
 =?utf-8?B?WmhQWDhwMGhoY3E5dlBCbDdkMGtPQnVldTBEOWU0ZEtpaGZkbXVibHNILzNw?=
 =?utf-8?B?cjVDQVpqQzMzZFJiVStCb01jbnZvWFR1S1hTZzREK0l5eE5tWUVaeUYrVzMw?=
 =?utf-8?B?YWZMVGlMQWtrSEh5Q09YRkpOdzJxbXRuY2JyNkhrQUZsQUZwYkJlR1VYeE5a?=
 =?utf-8?B?UVYyNGxXUHBvQUFSb09vY3pqb01jVCtYNmwwOWNEU2E4d1I5L2pEWUdFMFd4?=
 =?utf-8?B?TXl1RjJ4QWdhRlUrWFdwczJFTTk0dG1DaFJ5SmpQNWt5cVJ3MWVTVVlIVjVo?=
 =?utf-8?B?YS9jV1BuVVNvRXowQldCRE8vb0NEZE11dmNvaS9vb2hUTHpBWE1YZ3VtREhK?=
 =?utf-8?B?Wlo2Uk40cXh2Tnp6N0dkM0tDb1FCd05zNlhaQ0M0VVVtMTRSTzE5ZjdHTDZ1?=
 =?utf-8?B?QmhDcWFMZ2N5WFN4NCtvd3FnUDFGSEJsUEh3T3l0THNpbDYxUTl4R2k2Nmp2?=
 =?utf-8?B?M3lRZERHNlVjTktJRkFlZFQrNU15V2ZxbHhvZ0h5Vm5oQUJyaTA4T3F4aklm?=
 =?utf-8?B?YW9aMDBkcmxVOEJqY3RlZTJnTXpOKzE3dEdUeUdPK0N5RE5GRnhlOFpkZnN4?=
 =?utf-8?B?UG9LOEtaL1VpL0dScVg0Z2dKUjlRam5DVjhBczN2RFJEeE9Ldmc5bEQzU0N2?=
 =?utf-8?B?N2xKUDhDUUx3cXlpMiszOTN5RFJpc1RlVDgyMVVMY0JaYm1OMTVGN2tGZHpm?=
 =?utf-8?B?NFJnaVc3a1l6amVsR2x0SkxHMUN6Tkxod3pZZ3pSSm82QVR0SHlsSlFjQVJ6?=
 =?utf-8?B?c0cyaW9hNE1XVHVTc0lMWlFNdkRDZVBvd1R6MUdWWERONmN6N3ZZc1JWQXk5?=
 =?utf-8?B?eXJxMDEvNklHb3NxN2dWTVh4RGxCUzNPankvc084cGFGUVdnT04wN290ZGJU?=
 =?utf-8?B?SnhGdEdSRGRYdXJwT2E5djRxdVJZZ1FGRW1wNk1lRklSb010V3Y2TFBYcm1p?=
 =?utf-8?B?aGc2N3gvWi9ZaEg1dk4zVVhWTCtaZEUyMGEyR1ZrMVBtSjZ4N3hLN3BpcUV0?=
 =?utf-8?B?SVZ5dTFEMGJWaGtUL1lndHJaUzV0MlpMT1pTWkhnZW5MYW1SZG82blJhN2c0?=
 =?utf-8?B?ZnhlS3AzdmVIa0x5a3pCU0cyUWMyVjdrZUszVnpXS0JYZXVsNldkMVJDODhV?=
 =?utf-8?B?MDVsRG1vVExZTGJ2S2g0VThleHBNNWtFQ0VEcys2cERwbGFWM2tRQ0d0WGRj?=
 =?utf-8?B?VHdPN3JVU0IwdHpDeVYyVnd0Z0hnQ2ZhNDlhZEd4NUthb1R1TkFLS2JnY1JR?=
 =?utf-8?B?M0t2TTdRcXJBQW8yTzJpWTAydlRTRUdubTkxVE05NzNpK2xzQ3d0Nm5WSmw0?=
 =?utf-8?B?RGZuNm1qWVNxbGhsZ1RSVDl0QXM3YmlPcHpGU004VThtd3BaVzJiTkl4aW5U?=
 =?utf-8?B?bzMyT1BQQ1IvSW1qU0U5bERiZ3RjRGVTUlNyVEhDM1RoWkdxNXN2Q1VZczRC?=
 =?utf-8?B?ZmdRd2FHcHBTR1RoMFNWWFBXVU9MVVNMaVlLVzFUcFMxRkhOQlpTU2RMTkg5?=
 =?utf-8?B?bzBuQmF1OTRGeGYxUHVZcUVNTUwyRzkzb0l4WjUyQWg3Q1hpWTl5VHJLVEJu?=
 =?utf-8?Q?U2DaR2qKWw99B8OFmbixRwh011/96Bt9M9vAw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f5ab94e-c8ae-415e-c847-08df5ff5cf66
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:46.2801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sww/s4D66E2qPzXtVKgVuNgyuQCeq1vvaMBgnle0UJVS6iOGu4qEsRMYDLX8n8f03Bzwh/lrerpf3Jpvh1B142OTnDbXhjhyWAf0vo472j3YFYVRBlObis5ajBw+7mLJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10102

A failed reset can leave an idle core marked HANG. If low-power mode
preserves the hung firmware, core selection can resume that core
only to reject it and suspend it again. This requests and frees
mailbox channels under the selection lock even if another core is
usable.

Try cores that are not marked HANG first, skipping active cores with
no free instance slots. If no core can be acquired, make one fallback
pass over idle hung cores. A power cycle can stop the hung firmware,
allowing the driver to boot it again.

Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 49 +++++++++++++++++++------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 4742420b9e37..2f7426fecb94 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -3,6 +3,7 @@
  * Copyright 2020-2021 NXP
  */
 
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/interconnect.h>
 #include <linux/ioctl.h>
@@ -196,14 +197,19 @@ static void vpu_core_update_state(struct vpu_core *core)
 	}
 }
 
-static int vpu_core_try_candidate(struct vpu_core *core, int best_count)
+static int vpu_core_try_candidate(struct vpu_core *core, bool recover_hung, int best_count)
 {
+	bool hung;
 	int ret;
 
 	guard(mutex)(&core->lock);
 	dev_dbg(core->dev, "instance_mask = 0x%lx, state = %d\n",
 		core->instance_mask, core->state);
 
+	hung = core->state == VPU_CORE_HANG;
+	if (hung != recover_hung || (hung && core->request_count))
+		return -EBUSY;
+
 	ret = pm_runtime_resume_and_get(core->dev);
 	if (ret < 0)
 		return ret;
@@ -212,14 +218,16 @@ static int vpu_core_try_candidate(struct vpu_core *core, int best_count)
 	if (core->state == VPU_CORE_DEINIT)
 		return 0;
 
-	if (core->state == VPU_CORE_ACTIVE && core->request_count < best_count)
+	if (core->state == VPU_CORE_ACTIVE && core->request_count < best_count &&
+	    !bitmap_full(&core->instance_mask, core->supported_instance_count))
 		return core->request_count;
 
 	pm_runtime_put_sync(core->dev);
 	return -EBUSY;
 }
 
-static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type)
+static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type,
+						     bool recover_hung)
 {
 	struct vpu_core *core = NULL;
 	int best_count = INT_MAX;
@@ -231,7 +239,7 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
 		if (c->type != type)
 			continue;
 
-		count = vpu_core_try_candidate(c, best_count);
+		count = vpu_core_try_candidate(c, recover_hung, best_count);
 		if (count < 0)
 			continue;
 
@@ -381,19 +389,17 @@ void vpu_inst_put(struct vpu_inst *inst)
 	}
 }
 
-struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
+static struct vpu_core *
+vpu_request_core_by_type(struct vpu_dev *vpu, enum vpu_core_type type, bool recover_hung)
 {
-	struct vpu_core *core = NULL;
+	struct vpu_core *core;
 	int ret;
 
-	mutex_lock(&vpu->lock);
-
-	core = vpu_core_find_proper_by_type(vpu, type);
+	core = vpu_core_find_proper_by_type(vpu, type, recover_hung);
 	if (!core)
-		goto exit;
-
-	mutex_lock(&core->lock);
+		return NULL;
 
+	guard(mutex)(&core->lock);
 	if (core->state == VPU_CORE_DEINIT) {
 		if (vpu_iface_get_power_state(core))
 			ret = vpu_core_restore(core);
@@ -401,17 +407,24 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
 			ret = vpu_core_boot(core, true);
 		if (ret) {
 			pm_runtime_put_sync(core->dev);
-			mutex_unlock(&core->lock);
-			core = NULL;
-			goto exit;
+			return NULL;
 		}
 	}
 
 	core->request_count++;
 
-	mutex_unlock(&core->lock);
-exit:
-	mutex_unlock(&vpu->lock);
+	return core;
+}
+
+struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
+{
+	struct vpu_core *core;
+
+	guard(mutex)(&vpu->lock);
+	core = vpu_request_core_by_type(vpu, type, false);
+	/* An idle hung core may be usable again after power loss. */
+	if (!core)
+		core = vpu_request_core_by_type(vpu, type, true);
 
 	return core;
 }

-- 
2.54.0

