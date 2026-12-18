Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578887;
	b=Yuh7HFxG3FPaFILoJSBYLkdrKewRMzwkj2SSfuF64PeVnc4QUPQSixkRQR8U7W4KDRYJ
	 cxOoR/oVCztuhhPWIObz0mqx74nJ1srxyTcwvqdUi2FmVWznD57mEMAGLyG+ceykvWjXL
	 Eh/rOCPkJAYgYQwE4l9pdU+xZyG4J7mRXP6eyCWt1NzEij+q9DDUapA3xy3q6HxiMwvBn
	 mChBtGyxmIC8Dxmx09vz0ss5f1F4MkOQtaHOjVi5no1BzmugszjBYdUuFs9rIsk3nwyA6
	 vDCUQXhTqUc0LrG49pWD8Z+avMsfT/Eyg2oM9eyKH9YZlVVwVwh5frZMgcoQvDGobjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578887;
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
	bh=TgUBUEUPtv2lZmL+wlvj5VFHAYH0KFhNBTUlDvI+aLM=;
	b=ur5LgbWGT4zQ5rpiCvD5sFkOV7hSkaEyGYahPsRN3nkziutpHN9G6B7imrV17rLbWOR4
	 oJECoLoo3gjk21zJEW8/RodiucCSNXV8FkXeXk5njBbCk0DjVS9g8ITUtSaW+S7tL1Y+b
	 Qt9V8F55Zr8r/dPqn2PS/Gg6yLdxw0AuevhTPZ02SfWsgQ7fLOC7VozkVo93LciT1tzO5
	 RQNVvJNIuLLKZG93gm9R0aQ6F0ZH2zPOatse4U84R4F65X0rMQY6AMqNUI3STY+1rRD2J
	 mY7c5LumcxlIYa+0NHm86Et+UbyqGCYSNcZ0p6+9xsdGRO/GN3OPPpej1+G4fyfqHgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AuVNp6on;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.49
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011049.outbound.protection.outlook.com [52.101.65.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F19F606A33E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F19F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=AuVNp6on
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HdzWuvjn4bJ/S/KrIYHRpaMxmT8rplf/ncvWDOyrqqK5HCQJq6VCJZiUzQTYkWaPNoSK39qIlVvPVyUBFQ5r38GceSwzNwQ1enj6sfTKeHBw4BTMVpQ51a/eJSWJ6iZNi9t7OxKyzV3NV38YoDg/jTpYaekhh8eB67CP80ppB++F/3Dj6zCEN8ceyoLo9J/09bQklXbYXaNRZvNJtBLoc7xTmh/z4kUgztAs31kjxX9P1uiSz9BT7OA3KAiaejWD1kHz3huJBG8CLN2RYKJ/1kU8y9EhMIUEjhsd1O+u8y7PF1FZGm2IjgUz31FgcZQWFH6WTiwNW4hhr4a1TS6+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgUBUEUPtv2lZmL+wlvj5VFHAYH0KFhNBTUlDvI+aLM=;
 b=o55pDdg05SktWO4WBWqbKXK2okSRVqB7mshFr3QUDgpfEbAQOG/XyBsWfoSjWiz2z5GAEbnoVFu6hhWZkxBVIBHn603Z63FG3Yc4QL0DNHkAP5CgLsLaU8CGJEUrL1/z04X9xmYxRwOWu8f+jnI1oQZDKyKo8VhVBmcdTK5FlNsZy2TecFQI92mOQr8pv842MvafDJUVx7g+FTVxJMvWKkaxPs+wRvTyUzNZv21Sy383qTBBUAcQMvumGLpaL4KEKunSgLOEb4AnSqc/dZufZUQSiEYBUzlpIi2RsxBZ0K3v6LPknE5kNLRpzbHhoX4/2TSBQq2KszKtKgvxKo8C/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TgUBUEUPtv2lZmL+wlvj5VFHAYH0KFhNBTUlDvI+aLM=;
 b=AuVNp6onXdjamUInxQ4nO+3wrSdKa/m8n1XRTv7MWTcSmmtsgiAMtt7NFcw7QK2Q2ZK4VTWTmX/n5sou5BD1eVgYdUJcSaoxK9LPajR2zDjSvOi79SsBP5fC++TJYzIvkbZNXG1fgIauqX7p7xloHzq9n00ZUtYPs1xE4Esbwb3x4coS4YbOuc+xwLlSPsoBuaysvVQNnH8AlD/xufS5PRJZyrJV3abAmt2HxOHaq4d6nT7L8WbnlspAKBzwGrBx39J/wtTDRjOpttxz5GLqDkfrHy3P2zHKZA24V+2I5znWMmKih+vvhYNitDFEgIg7u6xl4HXradTFsVff83hEIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by MMZPR04MB12602.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:28:02 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:28:02 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:07 +0900
Subject: [PATCH 2/6] media: amphion: Power cores before checking state
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-2-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0036.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::23)
 To DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|MMZPR04MB12602:EE_
X-MS-PublicTrafficType: Email
client-request-id: 721b6794-6def-4393-ac27-ce2a17eb68e6
request-id: d21d0db5-4cfe-4410-cf7f-08df5cd87349
X-MS-Office365-Filtering-Correlation-Id: d21d0db5-4cfe-4410-cf7f-08df5cd87349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261021135927099003|261026140227099003|56012099006|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uZ+o2rFrhPrCg5AA1g9mGsXWn/+lY5iwwlqa94jlHekPNYwByGs5IoW9OiHcnc7cesMocH+cljB480RtIYIm38AZD9AHG24keHCnWR+44kTPs2pQ01SQLPRGhIg6bzg3N9fLRPEBFVFR1T4gpz4twaEASFuB+BzIV4VRaS6vfnUD+2x12i9WrRynAZHnLN0sOxdQSdXTVV2M2rkJq7/06TtgyqBH4w03Blzk/oO8ZHCZpW8+buWIIYBzSXCQlMcr/8Br9xh7eis8VPev5s4fvB4nvYDle+hoy5fMkfvYnfQyFmReRWocaiEnYnH0Txk79ZEjy/ge+ttFIHE/T9eCEAjDKbiZFoeT9IonaRCPOnj2+WZvPOBp4L0ANVYv3XgVPrrw2kOzKWUz35lRw7ofOUXSZWsCbFm8/2MWpxOtUarDOT/0a2VaKLVniSaONIvS5AjvO7EIkfLLiDIcbFUgyu06oZ3UTm4XGtukrPL+AvnBsMGXS5lchEBcBvJ9B0mJUPNwOlwyapDceGayiLqovzrCLIRR2yF8nQ3UqIxweGAZcOqT0hz/fdoZOg3cEe4Al9flXy6sQnVzIK0eFtl3NpSLa5r1EmdM5YbCD3NJqrvoe4puuWBuZuciwhxryttwnjLXrL+XqTgxLrfTOPbM7eO1GYHmVXi29uNCho7bEI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021135927099003)(261026140227099003)(56012099006)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SXVTbkVxVVN6ajFkaDlZVGRkQ1czTG1EQnpUSURJbVB0bFJqUVI5S29HZUhK?=
 =?utf-8?B?U0dzTG42THNFeFBuLzhzSjE5K2wrT251bWxwVWdvREdxK1pIcEtrZUppR2th?=
 =?utf-8?B?bmliQXRsVjhUdkY2VVpmTWRrUXlKdlNLcTBSWXUzdURHMXdaLzZWcGxYR3pW?=
 =?utf-8?B?Zm56Y0dobE1ZaUpJTmVJVUhTMHdjTFJJaDhZY0hJaVlxbmhFUkFXRTFlNWxC?=
 =?utf-8?B?d2dEMzBZNkNienp2MklhWGpoZWRQejZ6VVEzdzFxNDFMUEhrYm1XSXFtWTZ1?=
 =?utf-8?B?Q002K1ExY3gxV1UvZzdEd1g3ZFh2Z0JQbmFrVkNXaXY5N1UrWkh5WDdOQ2N5?=
 =?utf-8?B?WWRjWmlyeDJqakZDSm84M0lvMnNQWjVUajJncFozTmhwejR0VmxpMmJzd0lm?=
 =?utf-8?B?c1JWUTc3MnBsU20xODEwUFBTcW12MklwNmxJcEZXZGZ3eTRTZkc5U0lzNVVm?=
 =?utf-8?B?YXRlZFNpd3hKYkpsMjYzakYrM1p2dVQwR1hGcnQ1RG5Ga2FsL2NnSDc5Rzdt?=
 =?utf-8?B?b28xcW1ZWm8ydDBjdzBwakhoNUdyNkdYRUszQzQxOUUyN1BndEN1VTdqd0lF?=
 =?utf-8?B?Zzl5MWlmaERobjNiamNoUEVRNktRbmtxWlp3QXpDdlBsS3Rtb2QxQTRZLzAy?=
 =?utf-8?B?bC9NcjJ5ZTYwY0JDOVd4c1cyVnJKU2xVWjJrZXFjNG1UanZyOXVxMlhKaUdE?=
 =?utf-8?B?MkRjUHNOODhnWGVjSmVkY3lISVVzTjNMM3B3ZFBKYmVnV1Jla0hpaU8xdGZt?=
 =?utf-8?B?K0ZaNDRqWmo4OTRhYmtxc0lIdndHblFBenlhTjdabkJDMTBPdzh2em8xd1lW?=
 =?utf-8?B?SXRnZHFFUDEyZ1lta3VDWXlDK29KcHNQdTg0S3NwcnZIa0VxRnUzNkUyUjg0?=
 =?utf-8?B?RDIvMEFER0pjcXErOHJuc0hUZUhlRURhOHhZcFpINHljQTBncmlacDRpTGVZ?=
 =?utf-8?B?RXVnOFlaZ2xpYVhJdVhhMDMrZ0txbEwwMmIzdTA2WTk3U2cxZTduTU1nZHRm?=
 =?utf-8?B?dGt2ZlgyOHVIVUNQZnpXVEdoSSs2N3Jqbmg1aW9Hc2RMZ2JtMkVVMVBkR3lu?=
 =?utf-8?B?Mloyd0Y0OExNSnhXa2U5N25wS0NuRyt0Ri9PRjVtY0MzZ2tCeTdPQ2ltZTlQ?=
 =?utf-8?B?R1c3bU1zWDJiRzZIWE81OTBMeWVhSjd4Z0lzZzR4MFR3Zm1SVWZ5V3Z5WVpC?=
 =?utf-8?B?cy9aR2JQL0FGdEc3TnBQMGFxbU5YdWFqNVVaK3ZNMUFOZFBXUERPT285UnIr?=
 =?utf-8?B?V2dmSTBQWHE3QUNOQzhsSUFGb1FtbmxXN3VNVGxFUkI0TENGWTVQcWJNWWdk?=
 =?utf-8?B?dVEwTHRXb0s1aVgzeE1VMGhHVGVtckhueXFlK1NXSUFZOWhIb3NYcCtkSlpB?=
 =?utf-8?B?R0d3MzNVMFNaRm14dkJyQWR0dTZBcW1wWDhha0hySnBXTm5PU0JDL2dkUDdF?=
 =?utf-8?B?ak53Z003am8wZ1NYZVc3ZS9VKzdyMUdVR1BDODBDVmJ1SlZMYkQwUEgxQ1k3?=
 =?utf-8?B?S0hQanBtVXROQlBTQWxKdjdJQ3NvcGo0Sno1eFBVUk9lcVdqUUxFbEFGSWtC?=
 =?utf-8?B?bFFEM1FjdnRKVXd5bkM2aEdWS213MEtNNjFHZkY0QksxUmFzb0JkeDFuMHlE?=
 =?utf-8?B?M2ZPSmRRUzN1bnBoUkhMK29BTFdHaTRaVUpuT1dIbkRjOE5hVFdybDNjMngw?=
 =?utf-8?B?QmhlQVFQU04rZ1FTTVFESWhUdE1tQWdFWjg4SjdzMk9KNjg3NkV6MVlkMjE2?=
 =?utf-8?B?NHREdlJpcVYzUnhWU2NiRDBWakY2SmJTYURCTmZMR0F1RUxWZGFsTjIvaHRW?=
 =?utf-8?B?cTZnRWs4Z0RKMzM3elJwWGJYNEt2ek82c29uYzk1STRwMENvcWVXT29CZWtp?=
 =?utf-8?B?SHQ0Y2JQWmkzQ3R4VjVrM0k5TWZDMWZlV29xVGdObjJSaXJLSzhXSXVVcXcx?=
 =?utf-8?B?MExDeDJRYk1ic3BGWmNSTDlmMlJMV2Nva0hidE1oWkp2WGlCd1UreEpmaEFN?=
 =?utf-8?B?Tk45eXVua3hFOTVtKzV0b045NmFWWklJd0hVQ1Vibjc2MlBCTGJDbmJFOUVI?=
 =?utf-8?B?R2U1VzBOakRiSFJ0dCt3TjA2WWZoVXhNK2FUNkpucWVPM25uSDRMQkkvckRq?=
 =?utf-8?B?TVpieEhsUDIwRlptc2JDRnZYaEMxdlpodTFFQ01xcDFUN2pORk5MUnd6amRH?=
 =?utf-8?B?cDNMUStYVG1RSGtKRytrcjhzU0hET0k1MWFseUliNDhJU0dBQ2lHVEwxWWJ2?=
 =?utf-8?B?b00walRhdHI0d3Y3NjBVQnVwVnZORWZ1SjJJYmNOckhBNFJETGhoUVhUTDBq?=
 =?utf-8?B?V3FGTDNIY2EydVhWNER0cTJlKzhkL2JVNVZHcy9BS3FmYVI3ODVuMkpqMDUv?=
 =?utf-8?Q?DslfzmX38FKTWLMcHoJ5Ja8ABTczt1DIW/95L?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d21d0db5-4cfe-4410-cf7f-08df5cd87349
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:28:02.7653
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4aSAWQp2UCY8IjX1gKY4pfFMTOAttwbcjpZnjRfGa6yc+HM+T0jnAvDERnqbxP8/qli9G9G/cidioOOBEgOecx27mWW22KAnIKewYGUOlyh8aP4Fhphxk2yPEe7tqpcn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB12602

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
 drivers/media/platform/amphion/vpu_core.c | 34 +++++++++++++++++--------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 3d71442807f9..8bd546174705 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -202,23 +202,33 @@ static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 ty
 	struct vpu_core *c;
 
 	list_for_each_entry(c, &vpu->cores, list) {
+		enum vpu_core_state state;
+		int count;
+
 		dev_dbg(c->dev, "instance_mask = 0x%lx, state = %d\n", c->instance_mask, c->state);
 		if (c->type != type)
 			continue;
 		mutex_lock(&c->lock);
+		if (pm_runtime_resume_and_get(c->dev)) {
+			mutex_unlock(&c->lock);
+			continue;
+		}
 		vpu_core_update_state(c);
+		state = c->state;
+		count = c->request_count;
 		mutex_unlock(&c->lock);
-		if (c->state == VPU_CORE_DEINIT) {
-			core = c;
-			break;
-		}
-		if (c->state != VPU_CORE_ACTIVE)
+
+		if (state != VPU_CORE_DEINIT &&
+		    (state != VPU_CORE_ACTIVE || count >= request_count)) {
+			pm_runtime_put_sync(c->dev);
 			continue;
-		if (c->request_count < request_count) {
-			request_count = c->request_count;
-			core = c;
 		}
-		if (!request_count)
+
+		if (core)
+			pm_runtime_put_sync(core->dev);
+		core = c;
+		request_count = count;
+		if (state == VPU_CORE_DEINIT || !request_count)
 			break;
 	}
 
@@ -372,12 +382,6 @@ struct vpu_core *vpu_request_core(struct vpu_dev *vpu, enum vpu_core_type type)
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

