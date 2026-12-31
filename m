Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709620;
	b=mJTXijxfSyB/Nc/fFkO2+zYVgxraE75566EzXOnzgqRIFPq2RUEDk9cIEQ3w/dM2xAbX
	 +2pTvQ9/bNcccPgpqcke0/pEXqPxarmC1EXMERtjDy+wAwf102/4RnMq+C5rFLs6+g1fO
	 sZefWJQs0jH4kSNIqNMukpDnFCVRoNGlmc19v6souHo5BPn4CCn9/Ensa/CKY7ixtDtkp
	 CGkFrNA+yLMICS/krCn7JJCoqsOmTfmcFODZPLgV1YRpbH+oCl/CGTyuF0g7SOujGhW/K
	 Pz83KukmpgaDRXEhn/0AoXQ0SeVQsovWLC/23xPKPhYGRLnDi5z3UabVBYgeD1VCksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709620;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 CC:In-Reply-To:References:Date:Message-ID:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9jRj/KKJlyhP3RrqCRNiNAXrXjnCYrbnITT9CcE4Fks=;
	b=LTJtP6o/JIISujDvo71biCFSLKhmC3+Bnx6bisM0YubMiSZPbLU7AjpXvJMLBRqtxAFM
	 gd10ddodo2/tQlVBqrS6kiDlxOurGx867kltb3hkCckJACsvDq00CcD3eYd96+bPv4moU
	 zaPubJ5aPgNsMaYulX81FIFUB1oxKxAx/zuzeDLxgvQ7L1SZ8XUiAkFSN5P76tlIxOT+G
	 6+EZ0V8fHro3EqxJACm3taG3cyyKPUEhXyWRtAWfiZmrWEC3y1Wq7Qw+aR11GPnsIbOYn
	 2g21vjrwVw4h9vna+egBR9i5Jn1EV7XVE8hn1Eo9hQ0KDKto8YJCqNbTBFGQBlkp1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DTAQGqJD;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC687606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC687606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DTAQGqJD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798709619; x=1830245619;
  h=mime-version:content-transfer-encoding:subject:from:to:
   cc:in-reply-to:references:date:message-id;
  bh=9jRj/KKJlyhP3RrqCRNiNAXrXjnCYrbnITT9CcE4Fks=;
  b=DTAQGqJDbWH622IKKTy9QaJA+bzWTsTQa9r4lp7hi1eWrm0I57d/YEWG
   IbmAbb5y219NOL8o/M0EzqOgUenUlOOtrEGTrkoxBLfjTDFkiHz+lTTiU
   Bxa9zyM0Cj4evs5g97FFos1Kwm3Ip0E6JEJ/otB3kq3vX3LW3VsXahlck
   9A85YnE/jwvVENu+CaJ8slIMVhoGMOE4UtCTJ2mBhJ41ZB3/Zg8pguAmU
   83kx1r+WhBt9VdqMjqPR4kh11FHOqNIlbyNN1L5kyua9eGDyF1dlcuUxU
   yQqmPl14kvqoBv3JT2V68RC8svuoK/xTWtcGxJXfWsgcmcDtnCk0n68k8
   A==;
X-CSE-ConnectionGUID: BX3KzgsYS+G/MvkT0U3vQw==
X-CSE-MsgGUID: glkUaGIYTx6tw6gczJ3S/w==
X-IronPort-AV: E=Sophos;i="6.29,138,1794873600"; 
   d="scan'208";a="38472372"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 09:33:37 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:3095]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id e2fa3c89-f016-4cf0-bb04-184ede4f0119; Thu, 31 Dec 2026 09:33:29 +0000 (UTC)
X-Farcaster-Flow-ID: e2fa3c89-f016-4cf0-bb04-184ede4f0119
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:33:29 +0000
Received: from dev-dsk-akiyano-1c-2138b29d.eu-west-1.amazon.com (172.19.83.6)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 09:33:26 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 net] net: ena: extend support to 256 reset reasons
From: Arthur Kiyanovski <akiyano@amazon.com>
To: Gilad Ben Yakov <giladben@amazon.com>
CC: Jakub Kicinski <kuba@kernel.org>, <netdev@vger.kernel.org>, Eric Dumazet
	<edumazet@google.com>, Paolo Abeni <pabeni@redhat.com>, David Woodhouse
	<dwmw@amazon.com>, Zorik Machulsky <zorik@amazon.com>, Alexander Matushevsky
	<matua@amazon.com>, Saeed Bshara <saeedb@amazon.com>, Matt Wilson
	<msw@amazon.com>, Anthony Liguori <aliguori@amazon.com>, Nafea Bshara
	<nafea@amazon.com>, Evgeny Schmeilin <evgenys@amazon.com>, Netanel Belgazal
	<netanel@amazon.com>, Ali Saidi <alisaidi@amazon.com>, Benjamin Herrenschmidt
	<benh@amazon.com>, Arthur Kiyanovski <akiyano@amazon.com>, David Arinzon
	<darinzon@amazon.com>, Evgeny Ostrovsky <evostrov@amazon.com>, Ofir Tabachnik
	<ofirt@amazon.com>, Yuval Sarna <ysarna@amazon.com>, Shai Brandes
	<shaibran@amazon.com>, <ena-linux-upstream-maintainers@amazon.com>, "Osama
 Abboud" <osamaabb@amazon.com>
In-Reply-To: <20261231091402.3128-1-giladben@amazon.com>
References: <20261231091402.3128-1-giladben@amazon.com>
Date: Thu, 31 Dec 2026 09:33:15 +0000
Message-ID: <179870959517.431.13985755632446147532.b4-review@b4>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

# Add your code comments below. There is no need to trim or delete
# any existing content -- just insert your comments under the relevant
# lines of code. Lines starting with "> " are quoted diff context and
# lines starting with "| " are comments from other reviewers.
# The final email will be reformatted automatically to include only
# the sections that have your comments.
#
> The driver writes the reset reason to bits 28-31 of the DEV_CTL
> register, which holds only 16 reasons (0-15). Reason 16,
> ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED, added in [1], does not fit
> and is written as 0, so the device sees a normal reset.
> 
> Extend the reset reason to 8 bits. Devices that advertise the
> ENA_ADMIN_EXTENDED_RESET_REASONS capability read the 4 most significant
> bits of the reason from bits 24-27. Bits 28-31 keep the 4 least
> significant bits, so reasons 0-15 are written as before. On a device
> without the capability, a reason above 15 is sent as
> ENA_REGS_RESET_GENERIC.
> 
> [1]: See Fixes.
> 
> Fixes: b37b98a3a0c1 ("net: ena: Add validation for completion descriptors consistency")
> Signed-off-by: Osama Abboud <osamaabb@amazon.com>
> Signed-off-by: Gilad Ben Yakov <giladben@amazon.com>
>
> diff --git a/drivers/net/ethernet/amazon/ena/ena_admin_defs.h b/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
> index 898ecd96b96a..f504e6468121 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
> +++ b/drivers/net/ethernet/amazon/ena/ena_admin_defs.h
> @@ -70,6 +70,7 @@ enum ena_admin_aq_caps_id {
>  	/* ENA SRD customer metrics */
>  	ENA_ADMIN_ENA_SRD_INFO                      = 1,
>  	ENA_ADMIN_CUSTOMER_METRICS                  = 2,
> +	ENA_ADMIN_EXTENDED_RESET_REASONS	    = 3,
>  };
>  
>  enum ena_admin_placement_policy_type {
> diff --git a/drivers/net/ethernet/amazon/ena/ena_com.c b/drivers/net/ethernet/amazon/ena/ena_com.c
> index 9b14cddf4432..4ee853b8811b 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_com.c
> +++ b/drivers/net/ethernet/amazon/ena/ena_com.c
> @@ -2358,6 +2358,7 @@ void ena_com_aenq_intr_handler(struct ena_com_dev *ena_dev, void *data)
>  int ena_com_dev_reset(struct ena_com_dev *ena_dev,
>  		      enum ena_regs_reset_reason_types reset_reason)
>  {
> +	u32 reset_reason_msb, reset_reason_lsb;
>  	u32 stat, timeout, cap, reset_val;
>  	int rc;
>  
> @@ -2383,8 +2384,26 @@ int ena_com_dev_reset(struct ena_com_dev *ena_dev,
>  
>  	/* start reset */
>  	reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
> -	reset_val |= (reset_reason << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
> -		     ENA_REGS_DEV_CTL_RESET_REASON_MASK;
> +
> +	/* For backward compatibility, device will interpret
> +	 * bits 24-27 as MSB, bits 28-31 as LSB
> +	 */
> +	reset_reason_lsb = FIELD_GET(ENA_RESET_REASON_LSB_MASK, reset_reason);
> +
> +	reset_reason_msb = FIELD_GET(ENA_RESET_REASON_MSB_MASK, reset_reason);
> +
> +	reset_val |= reset_reason_lsb << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT;
> +
> +	if (ena_com_get_cap(ena_dev, ENA_ADMIN_EXTENDED_RESET_REASONS))
> +		reset_val |= reset_reason_msb << ENA_REGS_DEV_CTL_RESET_REASON_EXT_SHIFT;
> +	else if (reset_reason_msb) {
> +		/* In case the device does not support intended
> +		 * extended reset reason fallback to generic
> +		 */
> +		reset_val = ENA_REGS_DEV_CTL_DEV_RESET_MASK;
> +		reset_val |= (ENA_REGS_RESET_GENERIC << ENA_REGS_DEV_CTL_RESET_REASON_SHIFT) &
> +			      ENA_REGS_DEV_CTL_RESET_REASON_MASK;
> +	}
>  	writel(reset_val, ena_dev->reg_bar + ENA_REGS_DEV_CTL_OFF);
>  
>  	/* Write again the MMIO read request address */
> diff --git a/drivers/net/ethernet/amazon/ena/ena_com.h b/drivers/net/ethernet/amazon/ena/ena_com.h
> index 64df2c48c9a6..e0253b4d263d 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_com.h
> +++ b/drivers/net/ethernet/amazon/ena/ena_com.h
> @@ -19,6 +19,8 @@
>  #include <linux/wait.h>
>  #include <linux/netdevice.h>
>  
> +#include <linux/bitfield.h>
> +
>  #include "ena_common_defs.h"
>  #include "ena_admin_defs.h"
>  #include "ena_eth_io_defs.h"
> @@ -42,6 +44,14 @@
>  #define ADMIN_CQ_SIZE(depth)	((depth) * sizeof(struct ena_admin_acq_entry))
>  #define ADMIN_AENQ_SIZE(depth)	((depth) * sizeof(struct ena_admin_aenq_entry))
>  
> +/* Macros used to extract LSB/MSB from the
> + * enums defining the reset reasons
> + */
> +#define ENA_RESET_REASON_LSB_OFFSET			    0
> +#define ENA_RESET_REASON_LSB_MASK			    0xf
> +#define ENA_RESET_REASON_MSB_OFFSET			    4
> +#define ENA_RESET_REASON_MSB_MASK			    0xf0
> +
>  #define ENA_CUSTOMER_METRICS_BUFFER_SIZE 512
>  
>  /*****************************************************************************/
> diff --git a/drivers/net/ethernet/amazon/ena/ena_regs_defs.h b/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
> index 51068dc1cc2a..2624500c5936 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
> +++ b/drivers/net/ethernet/amazon/ena/ena_regs_defs.h
> @@ -104,6 +104,8 @@ enum ena_regs_reset_reason_types {
>  #define ENA_REGS_DEV_CTL_QUIESCENT_MASK                     0x4
>  #define ENA_REGS_DEV_CTL_IO_RESUME_SHIFT                    3
>  #define ENA_REGS_DEV_CTL_IO_RESUME_MASK                     0x8
> +#define ENA_REGS_DEV_CTL_RESET_REASON_EXT_SHIFT             24
> +#define ENA_REGS_DEV_CTL_RESET_REASON_EXT_MASK              0xf000000
>  #define ENA_REGS_DEV_CTL_RESET_REASON_SHIFT                 28
>  #define ENA_REGS_DEV_CTL_RESET_REASON_MASK                  0xf0000000
>

Reviewed-by: Arthur Kiyanovski <akiyano@amazon.com>

-- 
Arthur Kiyanovski <akiyano@amazon.com>
