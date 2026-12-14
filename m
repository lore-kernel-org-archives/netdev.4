Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267498;
	b=W/a3cNv+wvRxGYGMu9QWha8exb1Sw68CrE3bQPW7zX+SMeX+ocvNFBiVCUEB5s6R5bTa
	 HpGkLETVaukWLN6Q24Yzdwv81OgnULjIi8g8VI9mnpYpPs0mLHMiisgsGCrV/WTWD55uR
	 N4fmdDsABs9EJ/I96j15LpBMJxzBUyShQ7O6cY1JHp+2oAsVSCH09ByQCSGb+Vzw8xJvk
	 l/ap3I1Nk6YsW7f3xNYGMn49CqktdZsfHVDwjELChSA69yz5A8lC5vw27UKRexeoIpGP7
	 WY6RjnwkJDm4AYmOwBsRpGSZbTbuVtFIpxBMRnzgd2BdynOSSkWASyBLR0cY8gSmvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=uqdWQ5F0wU2OVnS6AQJQxbe/9Zn5l2pITAbIYJWOVucyhPOmwFIqer9CMQ6SBWV+kA2b
	 6TGzTXm56QTyCI9rRtlqdlIFK9tRdpjxDIl8bumgeFVjImivEFSTu8A9FHce/y3+JTYuB
	 zSRRD5HbrNnv17bwm6h1uhiQCcVfo4QcV4DdK648DfEYJ7Y//muqfJvJzLYdNA73jp4bD
	 pppwyWIHP4HsL0/CioMLgmgyaEFRmEMeYfHe8mk9dqYyRu++6eJQ2ZnAByO5FygWIxRxu
	 QJNQ/mgfKkOYrmmohz/UBQLv0NyOEanBh+Fm6IdSxtNNGHDx15TUVvwKPFzBDVK++Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YffCKP2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B69606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YffCKP2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021A91F00936;
	Mon, 14 Dec 2026 16:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267498;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YffCKP2XsTazLfLbV4PTxL+hOYujvoHhdKiZljptplLO9246CITkNV795zhA14lOu
	 oHeX/RUNEVvoM3G+v4nt2qJHWsIzWN2putDhku92hLs0Ah4Aa4oWFTiuJg9dtIYjNy
	 x1Y6GkcZOhc/E7nC2JkKVcDM5ldbNbHNJT3ERHz7tgMU3LldotGP5pYkPneYj/nLFe
	 3ySHIvvp6vacvFnEljrfRxQimbWZBMwUPN4nsDTVnlA54CXLgh7D7E7NGAJZGs9Or4
	 nKVCTJVEitLSJZV/j3Du/EsXor7B3UempnUo2aLBrqzq+tNO5wpMNnF3kseAS0aEKI
	 6dr3WhNkBpTKA==
From: netdev-bot+sinfo@kernel.org
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, chleroy@kernel.org,
 linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
Date: Mon, 14 Dec 2026 16:58:17 +0000
Message-ID: <179726749754.3294.5401986536800406742@kernel.org>
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
