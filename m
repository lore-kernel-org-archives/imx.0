Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797921337;
	b=PovRR0tJlJId0klpUBdaYhh3Gsojj4O7YQli+UuYytay9J/dE+8GLDic9tMYxfDqezby
	 IPTfZ9qx/j2b9jqRkQPQy6NbfFbsIIq1lHrBRMiTt/75zJCsV/2ncyw2HBtPgqgmrMj0C
	 j3D73w8+EBFkNm2pG41WM03rw+0kdNY27WfIibECh81y7UsChmwy++1AhS/vBYNFOIhK5
	 o4vamtaa7hS/L/ajM7k7zk4NAof5BGJ5qpil9SynJhIpFNGnHS8mB6N66NX+b8QdLtqYp
	 tqRhmOcbEPwWX8SwrpvJQ3B0FGD7mfb+oLlldNr0wBPZRcTIqzReyl8wkAPurGAbHxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921337;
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
	bh=0orhc98oPqyng3v2kcMj7yNARfXRPlHzsJHA2Ij9eEI=;
	b=dGsTeN2LbSZgIK8AcgofBZT4MTXiMvSt5WOfD+3MRs4j2C6wmtGxxjin09+aYncXhhaT
	 q3pvzd1+xyOj4EOkwPIz/pFp4AaaDE96AyBSDL7BKRfszSUj0mphjPqD3Qn7Cl5UnXOrW
	 ZPB0+vggC8fBvuzDIKI+9xqx8TNoe/OQ2nUMrk+iR6t5HeLFm6vS6O2+p2mlmNQJlVp/M
	 EJ0A7hj/EO4KkczRTkakTFW0ZPruCRSEH6+nhDpU9mnPSsqVYqh/xUh2ecm+kLc72Nzdm
	 b2LDR0QHmh9eusDwDYKhZUyZ8kJyJ3OQVhcUK6YSzLQ/qeegtyxYC5Qzo0vRSHCzqZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YBDYmGk8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.31
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011031.outbound.protection.outlook.com [52.101.65.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A885606A336
	for <imx@lists.linux.dev>; Tue, 22 Dec 2026 06:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A885606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YBDYmGk8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Abi22v1lOwaR0bBV99Uz+9MfYNUZDk2Uiy+R+RwA4HZy7yaSTJUr1HiCWwwQphyJTuSrqQNG4mEyBqJPXxWIKmG5ss9LPefBEBWRSW8XVlc+g6SHhX1dkQuQvF04pffHG8Eaz6PHjokS4k/T56eBo6v/1hV6OhDFiOKh/pqZ8SZGFJSrNYUroW4Cdw50W0BSmt0Y+cSRScKfJYTTanRVVHP+5BGHjXL1dOkREzVn4bE+QaxYGkXiP8F3Bc932/AwtLXdHLHI0lgjPuY/YeSP9PJ+GAnEfu60ajTh5420rfj5vtWcB4/kPVVllXFgS5NYIdTHC+7xuaD83fCKomfoQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0orhc98oPqyng3v2kcMj7yNARfXRPlHzsJHA2Ij9eEI=;
 b=EHsM2LbUolcAnxd8mHmL0DpS1BuSerHvHk0uSYjAknuCyNgCN1U4rM46ZGV3v4GrXHqtwXfyn/bJc+JBJjqFaIQ/HEcHcIIipmlhzjWoVtcaF/BIvsbvPsHL7Xsrvb8kt2XANI68lNlLd5GLyFjhRfxS6Hrbb7N7CU3+E64gC39WyPxCjPJFxdfxhrQJZoURGa65uT552ut5Lb/MOzANQBmocQ0uwNTw6qJqNZNQREG3oHhJTw06dapakLLeZTJWwS481jPxqK9MazAJ+vy58Q0Jw3aFjEq3sGZvam1XaS4MIejnATdK52Q7amN1lOFwhWlwRn1CUA/y0ImGbA9LJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0orhc98oPqyng3v2kcMj7yNARfXRPlHzsJHA2Ij9eEI=;
 b=YBDYmGk8og0kDw/j25CCnqB+ZEosuBg+evVkeG3hggWzRbPgpKLPEqMB9L2W1DV+KV56r1l3NiltIPONMeugCgQ0xflo9tzPKOHf7fTTYxpJ5sGa8NMxG4ohok5l5DDQhkznZeGj2o/HYZrtbwmfBIjFINip9M7TQq4DGkeQxfUvUxG6sfZUZtE52kwnnsBa9fO9QVKEd3wO4aVPw1d+Rb84xDJLnFtc0ewZrKOS+TT7iEWiqBEjKshBh1PBbl71FIVmVeLspWtz6K5VQEEOncsbNE7NeOd10e2Exgm2HWszSxlF6iHQZQPr1qi3TZsHZJamGrbol2zzRTMKF/FGGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by VI0PR04MB10420.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 06:35:34 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:35:33 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Tue, 22 Dec 2026 15:34:39 +0900
Subject: [PATCH v2 2/8] media: amphion: Extract core candidate check
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-amphion-pm-v2-2-95b9b4f5eb58@oss.nxp.com>
References: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
In-Reply-To: <20261222-amphion-pm-v2-0-95b9b4f5eb58@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SI2P153CA0016.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::17) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|VI0PR04MB10420:EE_
X-MS-PublicTrafficType: Email
client-request-id: a94493fd-58fa-4280-890f-1de0850c9b00
request-id: 77742afa-a7cb-4cdf-328a-08df5ff5c80a
X-MS-Office365-Filtering-Correlation-Id: 77742afa-a7cb-4cdf-328a-08df5ff5c80a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|19092799006|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|10067099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	gOl80WVaW6Ylf4z3XncE/tnm68aVxudLabigizlMg2KdQ6N+TzmSwmfBCnaHYlKahCAc0wuOanUyU8rsLHf/BjotFDwf87IWKw+nriaEAdZdFaRpTkXj7ZFF5rRN4ep9dMYeqRqGlLdENHqzJ+VJQWyS5Bxd34k6dcGChBvwycpyC/ba7e09+FYY7Qxtjr8ZAkJQML5CY2gZJmnDylBQEUB3dQzDkfj+k5AfOsC1Ps/WnttqfrX/vqtE6JxoYFsgB4LiLm2HD5tKc+oDUva4t6iVQdvZCu4t8tco/uwIVctFflqBdEMAD+ICNPBA5UWBNXDoujBONiDm2GQCOB7XiJkCSDQ0M/GguQt29V2TwfniehnRwfK4t1dGVeGHFzil2JGgq31mxFfmQdxuOXVu/CHj2RFsBcez4hyHFwcbcuVvXgbGkpRV8v3LGqowvw4GoScHMH4EjEWKXyIGRuuZ7t9H+Tllqzu3IItvQi7NyIf2vPf0DXAjDWaZgQZUdUekH5C21EaAR9uyRNcEoXFzGg+7eUpyHezYZKyyCEUchW3ig6E5k1fAmKnHULStITpb7cp4AEM7sEkaR4G8oMIhCgYw7apIpYOxJvPoyVwTCLEdwmqTumWf9N8sbfVaacuc6Djk2eLFBf7FY25birDPFDK2JWxjeNiQ+pvIuZxQba8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(19092799006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZHQ0VGtsV2xJdUpqdDJTZThtRldDUFVhZ0VDUGNNQzVyV2RncmFLbEFKMTc2?=
 =?utf-8?B?TS9NZWVBU1hLVEl6TnJWNE1JZDMrbE1la0dBajkyTi9DdXZIWUVDOWdZR0Ir?=
 =?utf-8?B?ekV1QU1tb0kzYmV3S0d4eFN3R0o4VXVFZExwdUJETzhYVWFQVkF0bndPSk9U?=
 =?utf-8?B?bExua05PZG9mR0E4S1lRQWRpclp6SzNDYWlJZUJYWFl3RElmV3BWV0RGc3pj?=
 =?utf-8?B?MC9uUkR2SWNvMEROTTU3eXRscG9aR1NkQjlmZXk1QWYybXhBRkdGYmFDMW1o?=
 =?utf-8?B?b3dQZ21Bc2E5V0lwc3dKWkZIcFliL2syYkhib3l2R3dhR0lOdndFTHdKZXhm?=
 =?utf-8?B?SVU5K3h1amgyeStzbTU2a3ZWWHY5SENvdUVFdHFnNXlwWTJyMkVKcGd4WERW?=
 =?utf-8?B?c0R6a3hCSTVEeStjUmxyazNtSkxLSUtPUDNGajdzcGF5OTJLYTJVSXMrc20y?=
 =?utf-8?B?dlNGQmo1VUFaNGZlRkorNGxCaWV6OEEvTzVhRDRJR0JQeUdNN2M3UUFkUWpY?=
 =?utf-8?B?VDdWYTBmdzZJMGVuZXJWeWNmbVB2THBIUmRKemZIV1lteUVxRCs2dkRnTENr?=
 =?utf-8?B?UnhESStOejJ1cTBhYk16Zmp1M25HTFcveXFnY21TSmxvQ1ltLzNZWmNQcGV5?=
 =?utf-8?B?ci9QTDU4eXlOb204R1g2bEhSb3BscVdMa3dzVDRjWDI3TDZwQWEzbjF1Zm5y?=
 =?utf-8?B?aWJ4UjZBaXZRd1luRDdmVzdqM3QyT3VhUGdOSVkrczBoK0EzVzFNeGJDMm41?=
 =?utf-8?B?eWkrNElLY1YvSGtwNWFPWFRrSE1TOWZkYk9QdWt4bDl2TDgwVW55WnAwcVJs?=
 =?utf-8?B?VjBMUjRzbC9HQzBzYXp4OFhSbEhsMzdtRWJLelB3Zk43eE9ZMHMzeTF3d2Jl?=
 =?utf-8?B?SDhjQk9rV2Zrc0xwbGZEcXRUbm1SY1JDVE8rNTdnK3pVaThHT05wdDdHODda?=
 =?utf-8?B?RUpybUp0Tm1yaVZ3aXh0cE8vZU9HdkZ0TWVhUFR6WGZIYWhYZHpHOXNIMWdl?=
 =?utf-8?B?em9YVkVKZnh0WFV1QU9Td0N6NTZCeFFwbmtiMm5peEY3RjlqOEZDajZURCtQ?=
 =?utf-8?B?L2F2MGJwdUlPR1lkNjRWaEdyM1Z2aXdsSEw1MjQxU015ZTMyVHhYeHp1Rzlm?=
 =?utf-8?B?bGZqU0paU0UxRi9uSnJ2WWMxOHlsaFhBYWptTjFVVWo1VG1LV2RVeHl2QzVv?=
 =?utf-8?B?SHkzcmNGUmo0cUtHaXF4TFNqdmRPUmVjSlBMYjlWamcvVXVCL0xQZzdJQXJo?=
 =?utf-8?B?T1gxc1VnYnljTEkvMnZxVlcxZkNTZ0crYXl2aVJUMVRudWp5SkZsS2RoeThC?=
 =?utf-8?B?TmVDTmJSTG9TY3dFbHNyd1QwNSttNzJHejRJbjFDMFJldjIrdTM4SWluZmhM?=
 =?utf-8?B?WVJwMW9ka29ZdTlrZ3V2cDRDNTkxandMQlAxUDJuVyswTHB6Z3QxVGVRZTFz?=
 =?utf-8?B?V2pRN0JCdTFLT3ZHSldGV3A3cWxraVM2eERPRHRmM3RlZkltTmRqbTlqdW1u?=
 =?utf-8?B?SjFDUk9kNWdLMnpnamgrdUZ1YXVVL0RaT1pyRVRDMUtoQ0FxTHNLcExFQnUw?=
 =?utf-8?B?WTByRGd6cGxLTDlEK1FKRW5LUzJaQ2tuK0djci9sRThCR3ExQlVhZFh1SDFn?=
 =?utf-8?B?ajZvS01Fbit5bW5EMzJQajU3LzhNMVJHNUlvTGNlaTNCTnNEUkRNRjcvY01K?=
 =?utf-8?B?Mk1LNGxTN0dpaTZWMmo3aWtlUWVqb3V2RXlhNFVVL2hlejF4UlRGQTYrWFUz?=
 =?utf-8?B?em9uMTV4dnlaY2ZCZUFSWkc3WjFuWStlR08yMVZ6OTRpTnhUVE1kV0hTM21o?=
 =?utf-8?B?QXhLSmdMaVMrdnlVNUdzQWF6U05VT3lSdzdSeWFldEZYY0hJMjZkeFQ4eitK?=
 =?utf-8?B?d1E1VzcwMFoxZ2ZwdE1FcVcyY0M4NTRyZDByMzFaWnVvM3QxV2M2aVphWkxT?=
 =?utf-8?B?a0VlNGRrZVBjVVE4L0Q4YnlETjl6ekI0SVV5WWIvNEhtUEVjUHFIKzlXZEZK?=
 =?utf-8?B?bVdUZjlpL1ZiZHdoVHNmVDhkc0N2NXVWdE9XaDZraUlqSllCdVJBVzBySFpo?=
 =?utf-8?B?djg3SEwxOGNYTXRUSzY2SVQ4NWhPMXE5VHBLMDJ6OTFkdU5XT1lBcCt4ZTdK?=
 =?utf-8?B?RERYSHNuWm93VFk4MTNSNXhtbkd0NUJmT2JjL3NNSG9tZXgycmFMdnRHZHZa?=
 =?utf-8?B?aTJSRGk0aTBRa1B5SnM2TEtVYnp4a0pzczFGb0Q4dG5Cd2FzbC9paWI3c2d2?=
 =?utf-8?B?eTVBeXBCc0JPdlFDVWdjZFhZZ2N4dGFBRnV0aTBiT1NhSW1qdVNmZUsrV3Rn?=
 =?utf-8?B?eWo3bEE1K2NJSFFWR1VMUTZHTUhIRldGazBZd1o2Ynl5OW4xOGlJWHJ5a25X?=
 =?utf-8?Q?8w4Q1aVu3lbGX8L6fn9R3pTo6/CrZSSny3wRI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77742afa-a7cb-4cdf-328a-08df5ff5c80a
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 06:35:33.8727
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iqpkqqfHMu9/gyrvfj1lYH41KdkYMDtGFGgDlPGAW+lIV3qfFChGz2RW9DPq2F5VUYUo/wzH5Uiwkvh2k3Ppc3WGTQFEqLkr8IOe32FiKukdqdgTAyJI5myhqPM/KLSx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10420

Move candidate evaluation into a helper that checks core state and
request count under the core mutex. The scan only needs to track the
best candidate.

No functional change.

Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/vpu_core.c | 42 ++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index 3d71442807f9..60b3f1058325 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -9,6 +9,7 @@
 #include <linux/list.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
@@ -195,30 +196,41 @@ static void vpu_core_update_state(struct vpu_core *core)
 	}
 }
 
+static int vpu_core_try_candidate(struct vpu_core *core, int best_count)
+{
+	guard(mutex)(&core->lock);
+	dev_dbg(core->dev, "instance_mask = 0x%lx, state = %d\n",
+		core->instance_mask, core->state);
+
+	vpu_core_update_state(core);
+	if (core->state == VPU_CORE_DEINIT)
+		return 0;
+
+	if (core->state == VPU_CORE_ACTIVE && core->request_count < best_count)
+		return core->request_count;
+
+	return -EBUSY;
+}
+
 static struct vpu_core *vpu_core_find_proper_by_type(struct vpu_dev *vpu, u32 type)
 {
 	struct vpu_core *core = NULL;
-	int request_count = INT_MAX;
+	int best_count = INT_MAX;
 	struct vpu_core *c;
 
 	list_for_each_entry(c, &vpu->cores, list) {
-		dev_dbg(c->dev, "instance_mask = 0x%lx, state = %d\n", c->instance_mask, c->state);
+		int count;
+
 		if (c->type != type)
 			continue;
-		mutex_lock(&c->lock);
-		vpu_core_update_state(c);
-		mutex_unlock(&c->lock);
-		if (c->state == VPU_CORE_DEINIT) {
-			core = c;
-			break;
-		}
-		if (c->state != VPU_CORE_ACTIVE)
+
+		count = vpu_core_try_candidate(c, best_count);
+		if (count < 0)
 			continue;
-		if (c->request_count < request_count) {
-			request_count = c->request_count;
-			core = c;
-		}
-		if (!request_count)
+
+		core = c;
+		best_count = count;
+		if (!best_count)
 			break;
 	}
 

-- 
2.54.0

