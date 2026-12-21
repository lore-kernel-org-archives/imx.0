Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797833576;
	b=ss4Z5mUZ0HRqJsVU8KF+6bnQwFnkSEdA03SeRS63jH3xvI7yLsLVfMQWgC79NN1+MuJn
	 Taz6NnF0oIZV9ALSXp+nE282D7pA7LoKXJ5YzsQXdaD5M/6OtshG1tdPwVGOK1AcEu/km
	 vsIL1b8Ykr6QBj6E8UHpejM5BJyw/fbCeah7W8EwD3QyCy0pumRRR0CC8Dy9bnhOO3s1i
	 2XTsfa8xGLsqkfAYJV4puucTXNpD0AmtN1XDDu32lJb50Wc0GFd6YmAzddFbOxh3IxFV6
	 HEukZX2lo3IMhnzj8sNEVm5EQQxFjGTERc62R8H0XCmNzkLNU6srXciUtCJmUB5Vdpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833576;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=/oLWTn5sKgrv6yiLn149dbdv5314BOPscrgpi0iJEwU=;
	b=oJV34SWpHhL3ZW3Gui+QRnefw8jKW7X2P4DUKB9D/INloezlq349ggV+70brpHXJRcv8
	 D/1SVi00VY34c/iHNt8XkWV9lRzlHLWaiQNtgRxruQGNMLbRWEH3zevlIy5stgcgini1N
	 C1em4Wck2ANsm38D5AkllqTwgzU9vpCJNlLMKB1eYZkMxqFwzc2WoMSZ/VYGIjzLmPOEn
	 iVrkkuUEPJuRRcXX31vJUvpDyuxkOGGv+Kl6ZqgZeJXko13aocYKzLYgH9eNG9ay+bwGV
	 whXLiumD87A79RdTv/B1RAWcbB88tU8/sZ/noYmq6n3nyov8Duahj1XKRV0KPpczf1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kh7CPMna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.27
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010027.outbound.protection.outlook.com [52.101.84.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136D6606A31A
	for <imx@lists.linux.dev>; Mon, 21 Dec 2026 06:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kh7CPMna
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nno1aV01/Bj1PT7RhEtr0HgPW1XKkzpe4ohULo90PE0u8sm614kJ/MsWVUkezvgARhEy4H5U3gisyDQeqrFW+jLQq8n8fLfRDoh/IdtkmRa7aa89peyykrD82f4mfuzVZVQzc1nPKXVoEH+pgV0vZdUnXNOrDk+n964KaeBbPv2XCqceAHBugTiQDyaXBV+rEjkLjkLz2ALsSlhSoiaNY+RVY5y4rI41UyvjgmjTGBDZu1ros1ZAzUiVk+dsE/rcree6DU/VGSemeCzTWt3waJY3WV4Uf4ZOsPxzgKd6RiOGPiQEaDDXqRegrGsGBiSFXgHMHA9QfgJrlPjhWV6JtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/oLWTn5sKgrv6yiLn149dbdv5314BOPscrgpi0iJEwU=;
 b=keEeyrOE/F4AR3BmbTlwbs7mV2Q+BLkJZ7ZKYKpn+dc9PYZb1IsIKB9LQz2MxTpjb3e0zVXMzPB9tX8h0FQN1rC2DGgs/MPZaCpa8w8SL0OGwj5V3UxLr5D9ugJSnuZM+T2pMB1Y3miZYUO+1xDsWa74L6oS8afjMRoshp06La37LUxO3im3pUGtgByXbsJgDWYkzVD1bBFqH7tcEdjNwO41GvN37nDjlahvIqS/o2LoyJaZCpQ8G2wK8/Jfj5YxDccB0Wm4yg3kUN6as+/XYoTNnITnRiVRT1erc7UNXeaeOxdI7n44VwrP4kH1UfW5RZM7BLmWTLUWA85Kzj/i/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/oLWTn5sKgrv6yiLn149dbdv5314BOPscrgpi0iJEwU=;
 b=Kh7CPMna5TlyodJqgFRzebY3Dzn7Ttnj7ItnPQxPhUb03x3ausnO/wF7+KrmJxwTOZcrYHC87Hn5Xapmi8VcDRohOCnRcB6o39L2Id5Bn0dTnKExddzVyifgW3EMC46NBzEOIQrf8tHSVVJb6iYv2+o6W0PbNDBsVjkBSWJTXC78x9feU8RKq3gzkFU5KeXfk12EHoofiRX6BKcb5ugMGHJIIYZRxazASKK/ATpgCW8r7qw9dylEipwh8SF0AeZbqfCHSpvwWZY4nT1cQZGdmfCfUm3JtwgD5iaNB8S71JwXBX1174d7xJNdzDj2GXwXV1af5+GmP46VVaVDtzCDzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by GV1PR04MB9070.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 06:12:51 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:12:51 +0000
Date: Mon, 21 Dec 2026 15:12:40 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Hans Verkuil <hverkuil@kernel.org>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Frank Li <Frank.Li@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, linux-imx@nxp.com, 
	imx@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] media: amphion: Restore VPU setup after power loss
Message-ID: <ayjBXqjo3svLeHAQ@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261218-amphion-pm-v1-0-280413ab07de@oss.nxp.com>
 <20261218-amphion-pm-v1-6-280413ab07de@oss.nxp.com>
 <ayU0T5yy7gcjdIb9@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayU0T5yy7gcjdIb9@SMW015318>
X-ClientProxiedBy: SG2PR02CA0128.apcprd02.prod.outlook.com
 (2603:1096:4:188::20) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|GV1PR04MB9070:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5df339f1-1cd2-49f7-882a-cdf3248fcdc1
request-id: 7ebc5015-3282-4590-4afa-08df5f29713c
X-MS-Office365-Filtering-Correlation-Id: 7ebc5015-3282-4590-4afa-08df5f29713c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|4143699003|11063799006|56012099006|260925021911599003|22082099003|18002099003|260925022911599003|260925021311599003|6133799003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	12vk7R49hPIhn3SW11yQYu1S/zF03Od3UfNdqkktehyoWlgWw64s1fYAakDHq4ydCgRIdVkWuxpG3KFIiYw0lKTLiZyTi7s9S4ahEfJ0V8QS41Q1lVZo4mMafyMRVelZKWfbVU4F7T9z3R2ekQcXqwg/7QCNLTWdmCP5pm1ZGxvBs40I4reOj7sLUVeCL+fvwVZnbU44wB+GC4cFuDd7QniFcAPO59KlXu+q0I8L047XTjrTp5A2sCrnlG7coJ7UUtbuPm+r5BmNs5edP3aBUcLW1wNENtFzz2L26yqOk0UwBN8xY3PhvibR5/9Zq3wxeg+TPXxjrZ0RuXdV/JtmPZei/UA6FFwR13c+vR3YupJw/oFwxMIKkbVguE8JASyG5WnvQdQxU8EDKsDq18YWL+5uNDiATzpse96xyj0OcPuQlSca44gbR7EYEh64QNXvXuzGFTSQiY6nqJxUmkahpdr9/2boUG70zPBRsqcrkLEf7+bvFaNoCd9fFnMPDf+goC53zn1/LPYanSclQC4vY6hvkU40rvNqUfqloe1pCtSKY7SSMbEujo+snRvRZmlB9jz1guS9c7c4Twkm/zugnmwLCSVfDLIk5A6a/sNTKUfxBMqxjiiQy3JpH7A/TQ6oMOEA7cAZzy5eZfCOT59HtlUdoSSLSzlneun3rujwiMg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(260925021911599003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(6133799003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ERP1430gRoqC7xneuciMV75b7HtwOfmuCq8uWx0Nr00xmc6cZAuf0TUtphgA?=
 =?us-ascii?Q?mMPAyc9gAwNl7WyDlJqTctWsF4ZgYPiZ/ty7vGkwZI9/sV/HUJjy6LtEUBDQ?=
 =?us-ascii?Q?bAMxuoW2glc2/AbWm4HX/vC7h56Mpm4LenvzkbP+s7qnERHs1dltaN8HdyeQ?=
 =?us-ascii?Q?ySYn3T44wtsg2dmDgfjCO2ky0sM+jibuABdtWPYF3MvemEu8UnwR7cEqT34M?=
 =?us-ascii?Q?3+4+brvWlfbrWbNqsqCX9h56jzGOhD7X3xnLpnK2hEH8g9wyDAlIEw6EO4Li?=
 =?us-ascii?Q?5gi/pz3uDjmoB1yJXZxj2P1wMwQa3WCVnZ+wip1xuIDoS9Q8rQ5K9E+QRkmq?=
 =?us-ascii?Q?zGDCMuizQZQ4lj0kTi4drUYrXaJ5/G3AdOAhlaDpyPOpj+FpNqxYy8r/QY4S?=
 =?us-ascii?Q?LxcCMJOACwvkKHCASHORO2IG6J6y+HdCItdrnrKFmwMalRTDDpJ9rCqwy3eU?=
 =?us-ascii?Q?zQUWGlfgo5ye+/vd50iSxvcCS5T2T9e3nH3vqaEA8lpxnHZBLVHBl+FAs+7e?=
 =?us-ascii?Q?2tHisUcDMVPAA3DpNqYiXS94PCmajPU/JM7hN9iVB+w+P4AH3I9hhDRL+COm?=
 =?us-ascii?Q?yTZT9XKCPcBpl70DbKiEt1DdW8DoOX1jjLVxB9VEXQ6WQDImtqBHlky5fj+e?=
 =?us-ascii?Q?0dWW9PlfOu8ZKu1IAa3vnJIBPkdflPNIiWiCcgCiUP5aokCl6ylpIclNrfMk?=
 =?us-ascii?Q?VvqRopNbVmWbi7NPEKYETbMJ9BxXqs69xD+b++IM7fzMgSlNuiidMK0vk5vN?=
 =?us-ascii?Q?NUPOwu5STZZxLsGJq5ZOb+diANd9IeaFl8+swLCae0CbrLq4i+0lgf6IntVu?=
 =?us-ascii?Q?CrPlZ8pOqHQVHK15fZRBczF1gy0JV7e56hO/A/FOrXVnzPE2H4HR1IWQeWRj?=
 =?us-ascii?Q?1gQ2W1D5alW5zx0xDgL4IwQKFb+pEqGMWaA/iTh6EHqXnFGYJyVM0fGwhsad?=
 =?us-ascii?Q?eB/7e3bIlfXrOMNaQaf61XENzZbVZFVCXrkA42MsbZ2Y5o8JUGGLyaQIIjFP?=
 =?us-ascii?Q?j64MTwFbiscxYbOdwXEVJiu5CSG0CK+NTipH4qnbCbztDtz6M1J4nMJqet86?=
 =?us-ascii?Q?gHxg2z6vbO/w4X+xpuwI0xFySVLKn3JoElDuFFxT5oH60S8fDlq7r5nzonTs?=
 =?us-ascii?Q?KXnUkSoJllVJOhDVcFbE7oxyKI12TEc6LhPVIE3mH8uudlp6sWdZEVLDSDzA?=
 =?us-ascii?Q?vaxn+30yfceKY22xsVnx2sNEULlgatcNNCEd5eKSJHvlSdntKfV9F0QdtnFO?=
 =?us-ascii?Q?pjFbgZi4MvgN+jYe/Ku04Y1oWl1CLfq23OdBXWIHlQkCAAZ5zRPNZKrsAdlY?=
 =?us-ascii?Q?LXVPbFQcmBbBggjjMsRllxev3OdYTTd9lPs6NO9IV24lfSlvx3rk35ooKmjM?=
 =?us-ascii?Q?dnvJ1WOALwvmzt2zSo03osFkTHg39EyJCql2QeUYVhUouQpKYhsElWLzDPpP?=
 =?us-ascii?Q?+KGIFl+Ezai7513cf1KQPxqMo4Q6q995+YCZAdJtcXgJ7U9gCNGAQo62ZvQ3?=
 =?us-ascii?Q?F2MLLEEvCEPMMYFXdTxP1K0mf2cKlNDGkSRHFT6E+Ck6bRkp8h1BX/yiRHRL?=
 =?us-ascii?Q?rpU1O4m4B/aeqT7PtNysmLHPpKVSATcKsbTq1O4lpgiKPaak17RgOk2fPcfE?=
 =?us-ascii?Q?U6ePhFfj7BRg0ZyqJC4QfWvnxb97vKTou9uD7bucHuC+Hcdd3vZlePYrkeZz?=
 =?us-ascii?Q?QWlSTe4FZhg1YUeLLuh88q6A2i+QDFKdvAXWNO4laEI6ze5arTwxbcAW2z0h?=
 =?us-ascii?Q?Ay2VKPrNnXSfYcxYlgMsXwMAiMWbPYF9kJsvUtTeExkyi6gaZeqn?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ebc5015-3282-4590-4afa-08df5f29713c
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:12:51.0859
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xxay20ll8LNDwGOYPnf4x7YUNXhJ0rS+7HMFUUqZzDG+i6ZdwqydNN63T202SbyDKyCQmmxNrZzevprLApjNcDmz4SIFbluqSr+q8ZW965SrUhtcIB5zlKzQLf9kuiJ4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9070

Hi Frank,

On Fri, Dec 18, 2026 at 07:26:38AM -0600, Frank Li wrote:
> On Fri, Dec 18, 2026 at 04:27:11PM +0900, Ming Qian wrote:
> > The driver keeps its hardware setup references across runtime suspend.
> > If the VPU loses power, it loses its hardware configuration, but the
> > driver still treats it as initialized. The firmware can restart, but
> > the decoder produces no frames until the hardware is set up again.
> >
> > Release the setup references on runtime suspend and reacquire them
> > on resume. Serialize hardware setup so no core starts its firmware
> > before shared setup is complete. Keep mailbox channels allocated for
> > runtime-active cores across system sleep and restore their hardware
> > setup before re-enabling runtime PM.
> >
> > Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
> > Signed-off-by: Ming Qian <ming.qian@oss.nxp.com>
> > ---
> >  drivers/media/platform/amphion/vpu.h      |  1 +
> >  drivers/media/platform/amphion/vpu_core.c | 67 ++++++++++++++++++++++---------
> >  drivers/media/platform/amphion/vpu_drv.c  |  3 ++
> >  3 files changed, 53 insertions(+), 18 deletions(-)
> >
> > diff --git a/drivers/media/platform/amphion/vpu.h b/drivers/media/platform/amphion/vpu.h
> > index bfd171a3ded4..bf6415195609 100644
> > --- a/drivers/media/platform/amphion/vpu.h
> > +++ b/drivers/media/platform/amphion/vpu.h
> > @@ -61,6 +61,7 @@ struct vpu_dev {
> >  	struct platform_device *pdev;
> >  	struct device *dev;
> >  	struct mutex lock; /* protect vpu device */
> > +	struct mutex setup_lock; /* Protect hardware setup and its references */
> >  	const struct vpu_resources *res;
> >  	struct list_head cores;
> >
> > diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
> > index 0734d731480d..e0c3ae311694 100644
> > --- a/drivers/media/platform/amphion/vpu_core.c
> > +++ b/drivers/media/platform/amphion/vpu_core.c
> > @@ -250,11 +250,15 @@ static bool vpu_core_is_exist(struct vpu_dev *vpu, struct vpu_core *core)
> >
> >  static void vpu_core_get_vpu(struct vpu_core *core)
> >  {
> > -	core->vpu->get_vpu(core->vpu);
> > +	struct vpu_dev *vpu = core->vpu;
> 
> This type code cleanup use prepare patch or cleanup patch after add
> setup_lock.
> 

Agreed.

> > +
> > +	mutex_lock(&vpu->setup_lock);
> > +	vpu->get_vpu(vpu);
> >  	if (core->type == VPU_CORE_TYPE_ENC)
> > -		core->vpu->get_enc(core->vpu);
> > -	if (core->type == VPU_CORE_TYPE_DEC)
> > -		core->vpu->get_dec(core->vpu);
> > +		vpu->get_enc(vpu);
> > +	else if (core->type == VPU_CORE_TYPE_DEC)
> > +		vpu->get_dec(vpu);
> > +	mutex_unlock(&vpu->setup_lock);
> >  }
> >
> >  static int vpu_core_register(struct device *dev, struct vpu_core *core)
> > @@ -288,7 +292,6 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
> >  	}
> >
> >  	list_add_tail(&core->list, &vpu->cores);
> > -	vpu_core_get_vpu(core);
> >
> >  	return 0;
> >  error:
> > @@ -303,11 +306,27 @@ static int vpu_core_register(struct device *dev, struct vpu_core *core)
> >
> >  static void vpu_core_put_vpu(struct vpu_core *core)
> >  {
> > +	struct vpu_dev *vpu = core->vpu;
> 
> the same here.
> 

Agreed.

> > +
> > +	mutex_lock(&vpu->setup_lock);
> >  	if (core->type == VPU_CORE_TYPE_ENC)
> > -		core->vpu->put_enc(core->vpu);
> > -	if (core->type == VPU_CORE_TYPE_DEC)
> > -		core->vpu->put_dec(core->vpu);
> > -	core->vpu->put_vpu(core->vpu);
> > +		vpu->put_enc(vpu);
> > +	else if (core->type == VPU_CORE_TYPE_DEC)
> > +		vpu->put_dec(vpu);
> > +	vpu->put_vpu(vpu);
> > +	mutex_unlock(&vpu->setup_lock);
> > +}
> > +
> > +static void vpu_core_release_runtime_resources(struct vpu_core *core)
> > +{
> > +	vpu_mbox_free(core);
> > +	vpu_core_put_vpu(core);
> > +}
> > +
> > +static void vpu_core_release_active_resources(struct vpu_core *core)
> > +{
> > +	if (!pm_runtime_status_suspended(core->dev))
> > +		vpu_core_release_runtime_resources(core);
> >  }
> >
> >  static void vpu_core_cancel_work(struct vpu_core *core);
> > @@ -322,7 +341,6 @@ static int vpu_core_unregister(struct device *dev, struct vpu_core *core)
> >  		core->workqueue = NULL;
> >  	}
> >
> > -	vpu_core_put_vpu(core);
> >  	core->vpu = NULL;
> >  	kfree(core->msg_buffer);
> >  	core->msg_buffer = NULL;
> > @@ -708,6 +726,7 @@ static int vpu_core_probe(struct platform_device *pdev)
> >  	pm_runtime_put_sync(dev);
> >  err_runtime_disable:
> >  	pm_runtime_disable(dev);
> > +	vpu_core_release_active_resources(core);
> >
> >  	return ret;
> >  }
> > @@ -721,6 +740,7 @@ static void vpu_core_remove(struct platform_device *pdev)
> >
> >  	vpu_core_remove_dbgfs_file(core);
> >  	pm_runtime_disable(dev);
> > +	vpu_core_release_active_resources(core);
> >
> >  	vpu_core_unregister(core->parent, core);
> >  	memunmap(core->fw.virt);
> > @@ -732,15 +752,21 @@ static void vpu_core_remove(struct platform_device *pdev)
> >  static int __maybe_unused vpu_core_runtime_resume(struct device *dev)
> >  {
> >  	struct vpu_core *core = dev_get_drvdata(dev);
> > +	int ret;
> > +
> > +	vpu_core_get_vpu(core);
> > +	ret = vpu_mbox_request(core);
> > +	if (ret)
> > +		vpu_core_put_vpu(core);
> >
> > -	return vpu_mbox_request(core);
> > +	return ret;
> >  }
> >
> >  static int __maybe_unused vpu_core_runtime_suspend(struct device *dev)
> >  {
> >  	struct vpu_core *core = dev_get_drvdata(dev);
> >
> > -	vpu_mbox_free(core);
> > +	vpu_core_release_runtime_resources(core);
> >  	return 0;
> >  }
> >
> > @@ -774,7 +800,11 @@ static void vpu_core_resume_work(struct vpu_core *core)
> >  static int __maybe_unused vpu_core_resume(struct device *dev)
> >  {
> >  	struct vpu_core *core = dev_get_drvdata(dev);
> > -	int ret = 0;
> > +	int ret;
> > +
> > +	if (!pm_runtime_status_suspended(dev))
> > +		vpu_core_get_vpu(core);
> > +	pm_runtime_enable(dev);
> 
> why enable runtime pm at resume function?
> 
> Frank
> 

It balances the pm_runtime_disable() call in the system suspend
callback. A core can lose its hardware configuration during system
sleep and still appear active to runtime PM after wakeup. In that
case, pm_runtime_resume_and_get() skips the runtime resume callback.
That's why v1 drops the VPU setup references on suspend and
reacquires them on resume, restoring the hardware configuration
before re-enabling runtime PM.

This is more complicated than it needs to be. In v2, I'll use
pm_runtime_force_suspend() and pm_runtime_force_resume() so system
sleep can reuse the runtime PM callbacks for VPU setup.

Regards,
Ming

> >
> >  	mutex_lock(&core->lock);
> >  	ret = pm_runtime_resume_and_get(dev);
> > @@ -782,7 +812,6 @@ static int __maybe_unused vpu_core_resume(struct device *dev)
> >  		mutex_unlock(&core->lock);
> >  		return ret;
> >  	}
> > -	vpu_core_get_vpu(core);
> >
> >  	if (core->request_count) {
> >  		if (!vpu_iface_get_power_state(core))
> > @@ -816,10 +845,12 @@ static int __maybe_unused vpu_core_suspend(struct device *dev)
> >
> >  	vpu_core_cancel_work(core);
> >
> > -	mutex_lock(&core->lock);
> > -	vpu_core_put_vpu(core);
> > -	mutex_unlock(&core->lock);
> > -	return ret;
> > +	/* Keep mailbox channels allocated for open sessions. */
> > +	pm_runtime_disable(dev);
> > +	if (!pm_runtime_status_suspended(dev))
> > +		vpu_core_put_vpu(core);
> > +
> > +	return 0;
> >  }
> >
> >  static const struct dev_pm_ops vpu_core_pm_ops = {
> > diff --git a/drivers/media/platform/amphion/vpu_drv.c b/drivers/media/platform/amphion/vpu_drv.c
> > index 9c6f32c5eae9..e63147da4876 100644
> > --- a/drivers/media/platform/amphion/vpu_drv.c
> > +++ b/drivers/media/platform/amphion/vpu_drv.c
> > @@ -96,6 +96,9 @@ static int vpu_probe(struct platform_device *pdev)
> >
> >  	vpu->pdev = pdev;
> >  	vpu->dev = dev;
> > +	ret = devm_mutex_init(dev, &vpu->setup_lock);
> > +	if (ret)
> > +		return ret;
> >  	mutex_init(&vpu->lock);
> >  	INIT_LIST_HEAD(&vpu->cores);
> >  	platform_set_drvdata(pdev, vpu);
> >
> > --
> > 2.54.0
> >
> >
