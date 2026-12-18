Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797578879;
	b=ZU7Ht/iueaHDkJ8coXKGW3UGpF5gduIqx8fnJvJ87VKSvS2JTu8qCR4PAMgrDmFqZdkM
	 XgVhqWLquLSb2pfkfLst4dxQHBmv2XpXRFOGKl04NC4t5lySETQbgoixi7t0MfBaZnuGZ
	 jrzQzZ5H4ILRLt2R8OPW3PKCgyq1Nx/lz0AmIxu+1n07U1TAaWtOhEpJRVZ24YVt7BbmA
	 nnQLdzeCiTJHu7pbW6BfCr17oe48Q3x62WkfrKsCwNAH6rNUgFA0vAD2v8xrmN0OQvgbQ
	 Lv/Acl27KiBvbijZB2foouTuon1E/SiFPBnJX22UdXnmvqupOXbmdaPawZ5wTEPoJgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578879;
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
	bh=kmRSpyEl/B/LRquvJuqCd1UEbJkox69qrAx3EnUCu2E=;
	b=Vw/4jV3sGvikleWgle3NNMRzeg+xKaX8Y7Cd1O8OquNz+iB2R0SnHRHJe6Xxqyru8OHy
	 GFD3JCw+Mj63qQuygm0J2vNagalNP5dQ+k0vDQczDiV8pSbXvzMj1FHEQDd/7PRkEtlJT
	 rMttwqWboCw5F0Hp8b8aa7TAiXGdXPFuODGBGrSkKB9HaVzKDY7FaFpn39f9rED2HkIHV
	 PqnIXerK/3IbuZoZ75IJgJ82jSfW2D62RGfEoKy9Dq/g1G9KSs80LW5iz9qWGqe+4iFCT
	 zwVIMDMmkjL0YUPNRFscIf2cBMKvwfHPpie6ElxjLvqHdRcKPhZ7BUtWZr+hXYBHvPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ec30kRWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.8
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010008.outbound.protection.outlook.com [52.101.69.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332D9606A32E
	for <imx@lists.linux.dev>; Fri, 18 Dec 2026 07:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332D9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ec30kRWM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SBFYhi63NrcdgGb9luFfk3kq0qJmt+S1YT5u1bXZeglXbeBjq4rtqGoZW7NmjEgXNmSU8RL3Ug8MOEltwPNB5oD7MJe48wXOPDgsMRXQqJAVNz5HVi8WfyrCRQKLa0rtDNFcZOxt32pnGqXXJXlioOinhOHWZ8AlXrAObNO+YovMFIaNdLc/H+84AsyiNg526LWHsH6kSg42TMsbIMKH7uC8tVjalIMitx9H6fQMdg7zneQ2mr13WaxBfzu7TMBmpoVeKmAYt8rOp52z69JqHd+1kt3NBMczE9vfWgkTaNFG/eA1amSyhKB9mffL6styuZRqerQFQUGXXMmXz7kHvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmRSpyEl/B/LRquvJuqCd1UEbJkox69qrAx3EnUCu2E=;
 b=Dx16Zj87aYnHAkkHxwwHyBBTyfIo6v2HbACd0H1ybxlebpL7ZrqdZ6xlxBOC83ava17OJ0OYj/HscoVZctq7/2I6/KUv3lJz/fqOpWdAPbs5MLUi6gIM4ZGXXyu/yGVm+v9xBhZhP/1b97FC0Ur7g619Hdm9FZ6crRFovUkOHMljlkfdJgFdK9p3JeJfpu4VEfyjUg6VjCOYNGeN4lLM/1MpVaxHVhTqqu2YxoKZQm7gdZx8runrWfZLCZFrqX9dNVz+JSw293Zk5v76uGTa5rlhYnbhM90kMy+SasweRY1XTHi1s6sWCuZcVRA6PsLmYL48eWM3tgFo20rE70utKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kmRSpyEl/B/LRquvJuqCd1UEbJkox69qrAx3EnUCu2E=;
 b=ec30kRWM3MWUdx/9/SJWezvTV8prbffD7veuqr4nQeE0z+6C9n2gpjWn36Jq+zHzuOAzaC1GCQEzdsMjnWgbyg/qf8POX8YRY1sgjLdBD0kxsbp9lnPhCt90WHcaY54rUhOJLK9TPad5XuvUX62BCJA3Z/aqXBdA8YSfNurZ1X3yVF1ypLDnLf1foNz0a+wvMKAKmTT4BLh7ICGpv3g3qmt4rD83gKey+NxJCIrR/6es5ij8g8FkvUv7db5sqE5/baZTqQ5ugwmsEmrML3MPbbnCPwqw50zZgEwk3H1znxxzDiYMlE2yQUkNjgiMQoM/XDo/gAOyqhR/A4LfVvSvKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by DBBPR04MB7739.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 07:27:56 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:27:55 +0000
From: Ming Qian <ming.qian@oss.nxp.com>
Date: Fri, 18 Dec 2026 16:27:06 +0900
Subject: [PATCH 1/6] media: amphion: Require runtime PM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-amphion-pm-v1-1-280413ab07de@oss.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
In-Reply-To: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
 linux-imx@nxp.com, imx@lists.linux.dev, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ming Qian <ming.qian@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2P153CA0020.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::7)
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|DBBPR04MB7739:EE_
X-MS-PublicTrafficType: Email
client-request-id: 238c52bb-84d9-4dbc-9af4-309dee1de6e5
request-id: 33ddc2e1-77eb-41f3-d10d-08df5cd86ebc
X-MS-Office365-Filtering-Correlation-Id: 33ddc2e1-77eb-41f3-d10d-08df5cd86ebc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261021135927099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	08r/fNZAyZUFQaiw/D0jpUXPTQjJttzrGd/mMLTaoae25C4TfD2xzRjvMps/W2bebryq1ncoXo7vRgDPruCUuNqVpeoDMITGxXx+KfX5Z5IH8spB1PkMr/rz0Rr8iHpuO0nmul7sckXom/feYy5oJYmcilGvW3HTMdT3bj3ct+Wp5+Xtpms+GHR+Lnad9lIatSSccEozS0EbiGHX6ln7tO/Frlxdmu8aN8q+vWO5VxGaqiMpVHMkjoXAmLRLrlrf2W3dZXDJd1PgP2eYkQ3v3jZQoCZ9SIPnndVI3k7cyyPf1ktgMyP1jCJPrMORVMG3cd+LAQLHBZTFj4xxSHh2iy5VRw7ktCaMua1MANliFzj/vUGHhgqbToQy+WVriRrjC4Wzp5j9dpzBKP72r8ro22YVJcsBBwpWfOsg9hhQDuNkfF4ZDi+bWXIOMGNaGsf8iY+Kd8f74UwJOIbl6jC0IiFXhTv4F1G7lp0AzOU2a0IBsJnGSBDC9HXiOpG3KRWktS+iLwHW0msTlwLy2AG5hRkAgYwLfGne970nrDwXur4aZ/f1iIihilLF2p6ySvN26IVrRdIVQGkGn7wJ+y5wqntZOfdnqsglWan0YS7qTDBed2rnyfWgFtUZnI72oVmi0QwA4vpwWO23RlwrNqWtyZ5DsFvaystrOLZwlYXFEH8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261021135927099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dldLMHlTTHpKWW8zWk5yY1hvc2JScXV2TWNsaTVuUnBpK2FLVWtTQUJMUjZX?=
 =?utf-8?B?WGptRlZBQ1ZFSWZSNjIzcVZkRXQ4ckFCc1lybkFwYUtOdVdabXYvTmZiVVVy?=
 =?utf-8?B?R3ZuaDFySm1iejk5c2FCYjM3SCtsUWo2aEpZbnZSQ2VRdWk5ODZ4VzBjSW4r?=
 =?utf-8?B?RXQ2M0JLdHpqTWlvK25hSHFvdTZ4U1FibGMwVjBxYkIxaGE1WFlOQ09wbXVU?=
 =?utf-8?B?OGNaSUg5eG1xeXBYalU5cWYyU1FaWDNrb2VxTGZYWjVmUVdCSGJBUmFmTFJt?=
 =?utf-8?B?eEx2UkEyUUFYOHhEK3NKNmpMeGNuUUxNU1JZWHpDS1BwZU40NjArMUV4alFz?=
 =?utf-8?B?NjBiVzlrTDBobGprc2FIVHBUNUFKQXZSajVWRU1VNHhpZWhGWTFtd05Ndm5M?=
 =?utf-8?B?TldHaitqRERBSWUxN1poWnV1V3hwQW1DWUZhN0tyS1U4SHk2ZzRLTnQzMEVS?=
 =?utf-8?B?eFdQNVNjeDVVaWlpdE9DQUJhNkIyNU5YOUhjbVppSlNSc09YUG44Uy9DUEFT?=
 =?utf-8?B?UG5zMXVKdDZLR0RrYUcrb0FQSFhLT0FsWWtFREloU3cydkhEWncyRTRqVzk4?=
 =?utf-8?B?MzVnenl0WEJuUFBFQzhPS2tudFhEc09MQ0RCbGdUbldwZVRtTUV0Um4zcHkx?=
 =?utf-8?B?d25HS2RTaU9iOFFHOE1vdi8wNFkrczlWN3A2MlloWXRxQVd5VVpBak51UXND?=
 =?utf-8?B?WEtkTFg3R0dKVy9ubGJEUGQ0QWVIVFdaUXpBdVZtdEJRWklsNVNWdDJRYTg3?=
 =?utf-8?B?SEZiTWhSczkzanVMaXF3bVFuWXRJR2NFZWgrWkZHWFlmSHRpVmZJOFBqRWRj?=
 =?utf-8?B?NDU2RnNJWnRvV3h1R2h6bEJJZTNXNmpldkFaYjZxTmlYNTVHQ3VjSE5LNExk?=
 =?utf-8?B?dEdZem1iM1AxWk5JUG8yNGh5emRmcHg2RG82dW55WHIzbGt2WDQ3N1hYNFky?=
 =?utf-8?B?dTNpU3VJTW9qcVQ2TjlvT0RGUDBRMVgxUE5XUlJ0NllJa0VweGlGVVg4VE9R?=
 =?utf-8?B?M0tQMXRYVktYVXJBOW5MeWFxbTJRazdiYktWQS9xQUJ6MG9GS0xoU3NZYWs1?=
 =?utf-8?B?STdOK1hIcEE5YjNPTDFvQkY5SXVkZC9hNGtqVm9EYUxpMnJzSm1xb2Jjc0VB?=
 =?utf-8?B?dk9aR1I1OGcwOU9EOUhVYzdnNVE3RVJkTk1EdHJFZU9RNTYxSHBObm1uL3Rs?=
 =?utf-8?B?UDl5Vm1DL1JaSXoxQ092Sm1jTnNOQlI1V28ycit2NWRORkNQNDd4di9hK3Z6?=
 =?utf-8?B?LzFoN0VNbFZwbjBvdi82R3JYZVZIOTBTR0dLRW5vZnlDdVZ6MXN6NHpRN3Ir?=
 =?utf-8?B?UTZ6ZDU4V04wS0t5d1ZvUFRUbzVLdkM5eDZJNXFnY01KckJBT2paU3dRK1BY?=
 =?utf-8?B?eWc3RmhSQ0hFbXVrZVFiVC94T1Jkdkt1UHhEazdQcHpkUXZWbXFVek50NVBV?=
 =?utf-8?B?S1hRVFNYR05uMnVWb1NzSnhZb3JNU3RwVm9ubGxVNmZKZ2EwZkczWXVCS1dW?=
 =?utf-8?B?VjBuS21XdHJjLzRXclgxVXdCZGVvS2svTm5ZdzBaelZPODlhVXBMTm4xazNX?=
 =?utf-8?B?enVyVVNncUt1TFU0aTZBSE1DVmpHTnhjcHdERklOZWsrVUxISzVXdE80aE1E?=
 =?utf-8?B?alp0WitmK0VCOWoyYVlpTEdLTU93dW9TbXVNTE92dVRJcEs3bU5Oc01Jdlgr?=
 =?utf-8?B?MzE0VnFlY1JoOXBPZHByTzlrZnhqM29PY0ozZWt2SGE3c2xURE00SUNCalBq?=
 =?utf-8?B?R0VIRkU1Wm5Td1pGbXYvOVh4MmszWldXdzdGYVNQKzVFL1AzcnppZWFtUGlE?=
 =?utf-8?B?WlY3cmRDR2IxMG1YQk5DcUJjRFJFT1ZUN1NmRFNpVDlZaTBCeWhReEwvQWdi?=
 =?utf-8?B?R0lUdzVQSU1KT0lBZUFlMFNselZtWmxjVUNPUDZnMHBKVThVSXRETWM5a3Rr?=
 =?utf-8?B?Y0dqcHBIek8wd0l2b0drNHNGTWcvdmFCWFZ4b0ErWXhVeTJFN2NleHdHNitm?=
 =?utf-8?B?Y2xuZXFZTmxmWFRUTzl0OU9rVDYzWWdCUXVkWEVGZmJhanRnWi9TNmkwOExV?=
 =?utf-8?B?SHFFSjJpMU1mMW9iVzNFWVlaTFpXQk9lcXFtMVk1eEdDdWEreThlZnExSjMw?=
 =?utf-8?B?TEtoSklSelViQ210SlZVc2MvMzZkZlhYUlB5Sk1XL09maWpUZExHOEtJSTdK?=
 =?utf-8?B?bklQeWRqTTQ1dk51UGc4Z0FSdmQyMXhic3hTZ0ZyVFplMStXY3VGdHprdG5M?=
 =?utf-8?B?b2ppbXlTKzZ3UCs4WEo4N3p4WU9HbGIwZS90ZDExYmhHMStFUmRmN05XM3Bw?=
 =?utf-8?B?Vlg5K1RsMkYrcW0rWVFXNkxmQkFsMzgxRE1CeW1vUjRoc1QyUDNGM0FOZ3lu?=
 =?utf-8?Q?bLGGwp8jw0JYr8aQaaI6Yx61dbfO8VDiIG/4y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33ddc2e1-77eb-41f3-d10d-08df5cd86ebc
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:27:55.1409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6/DKYwK1hSH9fmD5/tSOa7CssRVmfTjefKExxBGWA6tqLCCx/QjbUMNFM9K/6tuz3voyFueir8XVDBL4/nOpacn9xMv9Pa31m0mCbDVs4pLZuuFmcMnc42G9MwMz7NRD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7739

With CONFIG_PM=n, an Amphion core can probe successfully even though
its runtime resume callback never runs. Without that callback, the
driver does not request the mailbox channels needed to communicate
with the firmware.

Require CONFIG_PM for Amphion. The supported i.MX8Q platforms
already select it.

Fixes: 42356ecbdb69 ("media: amphion: add amphion vpu entry in Kconfig and Makefile")
Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
---
 drivers/media/platform/amphion/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/amphion/Kconfig b/drivers/media/platform/amphion/Kconfig
index 4a363e07ccc9..875dc480d032 100644
--- a/drivers/media/platform/amphion/Kconfig
+++ b/drivers/media/platform/amphion/Kconfig
@@ -6,6 +6,7 @@ config VIDEO_AMPHION_VPU
 	tristate "Amphion VPU (Video Processing Unit) Codec IP"
 	depends on V4L_MEM2MEM_DRIVERS
 	depends on ARCH_MXC || COMPILE_TEST
+	depends on PM
 	depends on MEDIA_SUPPORT
 	depends on VIDEO_DEV && MAILBOX
 	select MEDIA_CONTROLLER

-- 
2.54.0

