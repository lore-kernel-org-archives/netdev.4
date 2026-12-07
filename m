Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639321;
	b=mHLViW2WeW1+S8SzLgeXf5kjjs82/mDnC3ZwPWGdT/CdN90SXRuEzQO5Gizql6DZ4qmD
	 MdHdmBWaEFNN8O/fTRBV9phl1YHwvUlB/xYdI4sydt8FGC1Y2GyxgB3rRjJcaZhDXgmqk
	 d2uDKUPFmzF7pyJEkhxW/910g5RWsMB6/oyTKgHMYmYSQYswdxQeZFXpM0BQeENQ5mvI2
	 FBpUELXUTuc4w8LfNQDLKa8zd9XktbBV674VmqsP2o9WDaJIGnuDEECbWS+g+5us+NxZp
	 5G23ljVpiSfwvrCDj5yqr47QgpqywzVcdsGUA1PyMoS/R8VaPYkatk51G/ncSPYY4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639321;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=/pktYpMo0b7c0gGJrL8CK8Bns/yOYULnb33YlTBkxyg=;
	b=opgIPJFmR4pY/Lq04jJZvFo0T25F1v0tjoVKkV3/JjxgOCx8uG1kU3/wuOqVMt0is48q
	 HwgaGszxV1P+7zwoqXdZrK9JZxxmVPcA64t0sIxkdbhoPdE/xaQgcfPagIfHNnQj6x5Cq
	 ogbzqb5rTr0BauM21wnnMeyt/Ehz+P9Ryc/va/SQVbaZnOkSdQoL95VXWNGnkIk83LBSK
	 +wA0sldEhOG+R3mrQlTGY/0cHPGW5JQKR93lQw6JK+jodBu/DRVp6/vMWLk4YPpyFRVby
	 dyUKONIfP2tVbvnIGSl3+YjeiEGca7HFuX4hRk36s3UnmCteiRfZCUIFuznBkqKJ+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Sy6ayoOW;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1533606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1533606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Sy6ayoOW
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A8C85206E5;
	Mon,  7 Dec 2026 11:28:38 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id LtlfCiP8CHa5; Mon,  7 Dec 2026 11:28:37 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 5407220185;
	Mon,  7 Dec 2026 11:28:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 5407220185
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796639317;
	bh=/pktYpMo0b7c0gGJrL8CK8Bns/yOYULnb33YlTBkxyg=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=Sy6ayoOWN7YNrOulaUYrkKPRispSkoMUs0OEdZHOd+PxEhhzMnZoscb62EjKXtpWs
	 qKdTC7cgzKNPwzekR9p9C95/PcyfpwjuvMnoLudEsNndHdZeJ5+Kakvqktl11BWeY4
	 lQvYzoIu9WbBrFVoXxbmVdG03W+4AQ913qTDa2OC+iZpVThJ7/AXVdEqXi3+4LihCI
	 2pLEGTHZsB1H6fKG7nOaE33P0CBCIRaPAJJCJ+FFXUJ4kSMon2D+BdOxZW69tkQC9p
	 2LbOTk2+7oW+RlDKvU0EssQV7tH3WEu7pVsonOlwVFniFmdtyUPmayVeG43wDaH61a
	 15KDWA+k9eSHg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Mon, 7 Dec
 2026 11:28:36 +0100
Received: (nullmailer pid 1204742 invoked by uid 1000);
	Mon, 07 Dec 2026 10:28:36 -0000
Date: Mon, 7 Dec 2026 11:28:36 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, <netdev@vger.kernel.org>
Subject: Re: [PATCH 0/22] pull request (net): ipsec 2026-12-01
Message-ID: <axaKVGNXxqj3d2gK@gauss4>
References: <20261201124252.1163254-1-steffen.klassert@secunet.com>
 <cbb38c8c-db96-4aa2-98f1-4cc57c579b25@redhat.com>
 <axaAnuWPAjcPn60c@gauss4>
 <38ce7c6f-d0ff-4205-9609-ed3843a190c7@redhat.com>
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
In-Reply-To: <38ce7c6f-d0ff-4205-9609-ed3843a190c7@redhat.com>
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-01.secunet.de
 (10.32.0.171)

On Mon, Dec 07, 2026 at 11:02:04AM +0100, Paolo Abeni wrote:
> On 12/7/26 10:47, Steffen Klassert wrote:
> > On Wed, Dec 02, 2026 at 05:06:15PM +0100, Paolo Abeni wrote:
> > ..
> > > Sashiko had some feedback with high and mid priority, could you please
> > > double check if valid or if could be deferred to later work?
> > 
> > Btw. The all the feedback was either already replied on the original
> > patch submisstion, or new. I.e. not found by netdev sashiko when
> > originally posted. Looks like sashiko can find different issues
> > whenever you resend the same patch. So I wonder if it really
> > makes sense to mirror the patches back to the list after they
> > are applied. IMHO all the review should happen before the patches
> > are applied. I'd try the next PR without mirroring the paches,
> > like some other subsystems do as well, unless something stands
> > against that from your side.
> 
> Are all the xfrm patches posted on netdev before being merged? i.e.
> are there any patches landing on `ipsec@lists.linux.dev` only?

Yes, all patches must be posted to netdev as well.

> In the general case, the Nipa sashiko is slightly more accurate than
> the public sashiko instance, relaying only on the latter could yield
> worse coverage.

For ipsec, the only case where we have to rely on the public sashiko
instance is when the patch does not apply directly to net or net-next.
Did not happen with the last PR even though it was quite big, but it
can happen of course.
