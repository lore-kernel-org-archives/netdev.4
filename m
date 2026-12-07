Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622131;
	b=LVoQITGRCFcttLG34ewZm3CXpGYmUMEbT6GsU7vO6Tqf+TPNFMftWeCdRbB5mCTd/8cT
	 4rUdQz0RXQ6dGRs42YjL/klXKW4P8vAqEf8DOW2r3DHwU7jcwKFgufkcR2NaICdNl+Ydk
	 sSQxQU35mg9B3KDf6SbEa9KZPyw4svnv1Za7YrGqq1+rXx9e6tFsRp84beNbp7YK4LrOM
	 HczE7cizUGFwZAKfXcQx5oWGWcjQotI5Xdy+UNo+NjeJWqy5ttVjWVbi0InSVpV0rq/QR
	 OMZUGfxWK0pz9jzE9Pshbg6nFiO4Gvg+svk+xL7NZQFOUGL5+c9rkV/hKU0AWWsRsDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=c2N4T30IDUi7KRDFsnd/68poRDdWp//Us6LJQx7vdYk=;
	b=AYHsItKl5XfXBzF+Eleq886eAwh+0MP7FMjHag62P35eC7OQjg+OLJl4DXq7PKJx+x/n
	 gD2JgXaZaIH8PH7SphbZ+wQKxuwxk8jn2iwytetalPJkFz+gsjQ2BCsAtm35/FE9ul+BS
	 b5cJeFkoPbeqzy5pvsfTaHxpHSitx9zyUkSmBsj0nH18vsAiXL+BKOEcHQeB+lU2xZX6Z
	 i7l1O/qjZl2lGxE0fjL3L2FpiimgJTLeokAxVEywQVFivF2jWOZfBce0S2CPdDco/4Gxs
	 LOFQ8Qj1JaDnn1dbe/emPnDO1szIBkFqxEE9WiyMuUGOnrO1wIzXo0QjFK4P7qhZ/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=XbVJqicn;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26F8606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=XbVJqicn
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73SIXd2245055;
	Sun, 6 Dec 2026 21:41:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=c2N4T30IDUi7KRDFsnd/68poR
	DdWp//Us6LJQx7vdYk=; b=XbVJqicn9HZfyRdVpRhb92tIBdSRiktQN9XIlZinV
	vWkRqzn362ZfxSmLNrLf+wFlWFU0zsNIjGaIHpCjp9V9iqwSgf2snigFPpRvucLQ
	NseJjNFd/msr4c55KUU8Tcuh4oFpc5waUOzAw7nKyt3rEMLNv5vEUXQTIwxGRsLp
	0pogm+/uZF0xYWshrcIO0Gba0kwy1+kytFxw0uO0y3nbfb2EeGKwRjz054wdL8XG
	LDlzmR705GvNPI1fmnANfC3uGfPInrQwOhI1owNjjtGHlZ7T2u33R8UcvOnA7DG5
	U85m/Dawn+Uo9lwKsbZUV7VcmqJ3Uz2+ZD9WbU2gjJIWg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jd7rd1nra-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 21:41:50 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 6 Dec 2026 21:41:49 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 6 Dec 2026 21:41:49 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id A691F3F7040;
	Sun,  6 Dec 2026 21:41:45 -0800 (PST)
Date: Mon, 7 Dec 2026 11:11:44 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
CC: Sunil Goutham <sgoutham@marvell.com>,
        Geetha sowjanya
	<gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        "Eric
 Dumazet" <edumazet@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        "open list:MARVELL OCTEONTX2 RVU ADMIN FUNCTION DRIVER"
	<netdev@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-af: Prevent double free in
 nix_setup_txvlan()
Message-ID: <axZHGPmWP-OdXPOT@rkannoth-OptiPlex-7090>
References: <20261204143316.649751-2-fourier.thomas@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261204143316.649751-2-fourier.thomas@gmail.com>
X-Proofpoint-GUID: Ryt4TK4_ILDGyGJhzJLzKkRrQyz05J13
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfXyKJfEj6esUeY
 ZREmx19r+p8qD5Kcaw9yHXpEcbyHLXZQg8yrTACV7r2odYeI0enIyzSyKu0In/WyMwbnifiSPDQ
 4fLsDVLxYrjBSXf0gnoLMFAFNXyJaUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX3aqUe0pC5UVq
 QDcrVO6t/sjjMUOfAhXXHSfM3GCB7QC/S9MEAwyjs6FeI6cMk1X0oPsO5pK4zz8l1r2dYK/v7Fb
 nEfsNat3+QQKIVF86yBABVhAS6b96P0Tmu1LeDRa2mwEL7D1MrnwFfyAaClMp3HePAHCYWOBgir
 7Y8xBTU/xmiGoze0Mph6oyow3np1+L5vRlyU/6wwYJgwRKWW1dQ65AyStI9dNVrJtQNZCtyDu+H
 rFqxdgjO2C8iZX4DNDqN5LlImRFn+aazroMykGpO9anMZ4ME3Jv1BVKfi/KlcngwHigMxWTQyT+
 4/BsUM/Qci5dzp2WAyaM6Irq5SHoxVYwymN+6IgWdXL6l/JT5fUVKWLibrl77A2Hn3KrD4cO3M8
 vPJj9mwMoSYru03joI9vOLW8vKB5IR8rrGnoLuoZlYST0NGebZTVLp8NwnESqSCOjCJslEj5ZyF
 oWdsRkLwZLkWmeuDW+w==
X-Proofpoint-ORIG-GUID: Ryt4TK4_ILDGyGJhzJLzKkRrQyz05J13
X-Authority-Analysis: v=2.4 cv=HZyB3SE8 c=1 sm=1 tr=0 ts=6b16471e cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=pGLkceISAAAA:8
 a=M5GUcnROAAAA:8 a=1ZnLsKYxzjhAw3wsTSAA:9 a=CjuIK1q_8ugA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01

On 2026-12-04 at 20:03:15, Thomas Fourier (fourier.thomas@gmail.com) wrote:
> When the entry2pfvf_map allocation fails, nix_setup_txvlan() frees
> vlan->rsrc.bmap and returns -ENOMEM without clearing the pointer. The
> error goes up through rvu_nix_block_init() and rvu_nix_init() to
> rvu_setup_hw_resources(), which jumps to nix_err and calls
> rvu_nix_freemem(). rvu_nix_block_freemem() then calls
> kfree(vlan->rsrc.bmap) a second time.
>
> Set vlan->rsrc.bmap to NULL after freeing it on the error path.
>
> Fixes: 709a4f0c254c ("octeontx2-af: Alloc bitmaps for NIX Tx scheduler queues")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>  drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> index 199723d5ec94..6a5643d5fc3a 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
> @@ -3804,6 +3804,7 @@ static int nix_setup_txvlan(struct rvu *rvu, struct nix_hw *nix_hw)
>
>  free_mem:
>  	kfree(vlan->rsrc.bmap);
> +	vlan->rsrc.bmap = NULL;
>  	return -ENOMEM;
>  }

Thanks,
Reviewed-by: Ratheesh Kannoth <rkannoth@marvell.com>
