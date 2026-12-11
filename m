Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983884;
	b=USRoTbLMyGmvDCAfOAf4Ci6Xf7KH9yDEyQQ/00MMGs0JWJ9G72nk6c3c3glrz7ZMbVxC
	 hFDBV4G56pualrbMAJfjwfedGWHFQoogFTwh+zhxEHBLULV9kEIO2DTU7uaooYp1qscHF
	 y0vwXb/C7lX3hi7Mj5z+vpb7sqwxh6EGn48gQ0cXrMFXFN6MPbxC/h2i+z/LwZffG+JxM
	 AfJVx8pUcgtQF5pVDd69dS5D4cpzMNc7HVS0a0sZkiPHoJv4wKLCeXCJc5m7fhLLnVBom
	 vmc8ZYGqjh3lwJnbyaGY5rHRyTi5dMLIA7tindEF//TxNC5igkWLsPyw7E68ER+TR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983884;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=9+4BiIVCKcZoW9YxSqt/o8X0fw3EHpKKb+Z9j2PWy7s=;
	b=FkVBdBhU6lIsKwFxUw37Ntl7J4eQKyBMfyQq8jZBnPGa442wCs1pBWI7Dtm1K5VONpll
	 4J3sFbWQVx2o66iYOe1VvNE/q6RUirTalO0kuidx5yyaliUFRDRsPudzOvDsNTgtuHSKL
	 Z3SZfp2uodeZYhgR7esMD2HoCkH2NmiFocqanQG1Mnn41RDZMA7re9uC4sr2xkbvE3z3o
	 bqEtOgBRuecGRwz9Rl/qaqwooB22rODGhhogPcsFIp6rAEA99xVR+X+5cXkUaQCwfOi7q
	 ml49cdBivtS29zNxqED+7sAR54ofn5n6BPJ6hhlZU4tExdOTuZNqw7FF0dplho+Dvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=fzQ19eZh;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F04D606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F04D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=fzQ19eZh
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id E833D207FC;
	Fri, 11 Dec 2026 11:11:20 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id m3naWlPf5hn4; Fri, 11 Dec 2026 11:11:20 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 15CF42067F;
	Fri, 11 Dec 2026 11:11:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 15CF42067F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796983880;
	bh=9+4BiIVCKcZoW9YxSqt/o8X0fw3EHpKKb+Z9j2PWy7s=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=fzQ19eZhaVJGXAgGYYjSZJybAOvi7ScEnjEIpFRqS44Q+iGHY5eC7t3uWhhLzCpG1
	 sBfnr8VAsvF/EXaZalHAy7xhs8N7QwLnwLTYdmE1Wm9VpudOLyuA0rD0thGwxfeYwu
	 EMeKe8ZsWU0NIYZd77HUeOUFXlvJumqCPpmG380duVXBi4+OEYbZJizxXltEMFtrHG
	 qm7syFFvUFCGUIuBqLGV9JucplnPYWzIae2FVbTZ0AXqXqziBS6QiwAoRiNY40m20Q
	 bdxakUxOpyabEkR3n2PRxJuYOXs4kveTsyXuFupHXH2wAkJ/hIyemGNgCSxo2rqMo3
	 VvmzUKMVmU0Vw==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 11:11:19 +0100
Received: (nullmailer pid 1006566 invoked by uid 1000);
	Fri, 11 Dec 2026 10:11:18 -0000
Date: Fri, 11 Dec 2026 11:11:18 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, <netdev@vger.kernel.org>
Subject: Re: [PATCH 0/22] pull request (net): ipsec 2026-12-01
Message-ID: <axvMRs0G4aFieCjN@gauss4>
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
 <cbb38c8c-db96-4aa2-98f1-4cc57c579b25@redhat.com>
 <axaAnuWPAjcPn60c@gauss4>
 <38ce7c6f-d0ff-4205-9609-ed3843a190c7@redhat.com>
 <axaKVGNXxqj3d2gK@gauss4>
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
In-Reply-To: <axaKVGNXxqj3d2gK@gauss4>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Mon, Dec 07, 2026 at 11:28:36AM +0100, Steffen Klassert wrote:
> On Mon, Dec 07, 2026 at 11:02:04AM +0100, Paolo Abeni wrote:
> > On 12/7/26 10:47, Steffen Klassert wrote:
> > > On Wed, Dec 02, 2026 at 05:06:15PM +0100, Paolo Abeni wrote:
> > > ..
> > > > Sashiko had some feedback with high and mid priority, could you please
> > > > double check if valid or if could be deferred to later work?
> > > 
> > > Btw. The all the feedback was either already replied on the original
> > > patch submisstion, or new. I.e. not found by netdev sashiko when
> > > originally posted. Looks like sashiko can find different issues
> > > whenever you resend the same patch. So I wonder if it really
> > > makes sense to mirror the patches back to the list after they
> > > are applied. IMHO all the review should happen before the patches
> > > are applied. I'd try the next PR without mirroring the paches,
> > > like some other subsystems do as well, unless something stands
> > > against that from your side.
> > 
> > Are all the xfrm patches posted on netdev before being merged? i.e.
> > are there any patches landing on `ipsec@lists.linux.dev` only?
> 
> Yes, all patches must be posted to netdev as well.
> 
> > In the general case, the Nipa sashiko is slightly more accurate than
> > the public sashiko instance, relaying only on the latter could yield
> > worse coverage.
> 
> For ipsec, the only case where we have to rely on the public sashiko
> instance is when the patch does not apply directly to net or net-next.
> Did not happen with the last PR even though it was quite big, but it
> can happen of course.

Looks like netdev sashiko can now also use the ipsec tree
as a baseline:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/11982

So all ipsec patches can get review from netdev sashiko
now. I do the next PR without mirroring the patches,
it is easy to switch back in case of problems.
