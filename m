Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.245.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638350;
	b=bi82xQS63dCo229VAV6ArgqBDNsHA0WhxfLUyiGAFN/ed3B3m7frmlkpLzPLybBaCyp3
	 NXkBpb1MEbMLOvG4aRZsuLARx1wnEDsmeP5JgiuO9MA5oqQSbS/3xgJwEQIgIrsbPEnC+
	 4FkQm+98Tr2zthejbAcaEAcpOBh2u6+utL6X1Z9oLLkrv8ggkVuxbtgl9P/LgWQsNd18T
	 USC9BJYQc5nsb/1bMQpfvHkVApA2HtEd2Ad0Gqe9xjGvLWYSF00hDBjUuFO/BnHCR1w41
	 D8+8+eOuhGyOcpkSZH2gj/TuCg5m/XIVJ8qsRT0o5tFhhifndwag7mNb1Ws/G3idhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638350;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RLUPZaEHlUlP+tl7uzu27N1lQ/91gmfkaGUgwiLE6UU=;
	b=dueya5RH+wM4kbU5Y94DBOT3WY0ygEJw1sbfI4jqRg4MXd/rZIhTJ+TjU1vzNirHtt2g
	 ibSmxBtMhZ539R4mNUNEiPFGYZAPjAj1/WSlOp1raMEjuA/HlBj10Fu8XMNvsgHriBSV/
	 V5GSN2hi+CxXFGIvoSvp1UwWZ69tfDk7v15CBz1Cy+3ztKOgp9NHvQZWiq+nfmwjingrI
	 0yfCUDg/8FDOPNpaaNU+zcBjSexF8S48JInuJNp8XgrQmea0kfOJoA67j/us2kSCn8if/
	 h9JdThOvULdevHD9yUc8/JPrvCG7Mxh2dZ2hq+SFmbRUQ7kgehl09TlQixQ4OJ/iq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=strlen.de;
	spf=pass smtp.mailfrom=strlen.de;
	arc=none smtp.remote-ip=91.216.245.30
Received: from Chamillionaire.breakpoint.cc (Chamillionaire.breakpoint.cc [91.216.245.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E532606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E532606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=strlen.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=strlen.de
Received: by Chamillionaire.breakpoint.cc (Postfix, from userid 1003)
	id 464ED6028A; Mon, 07 Dec 2026 11:12:21 +0100 (CET)
Date: Mon, 7 Dec 2026 11:12:20 +0100
From: Florian Westphal <fw@strlen.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	David Miller <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, netdev@vger.kernel.org,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: Re: [PATCH 0/22] pull request (net): ipsec 2026-12-01
Message-ID: <axaGhM-b6q-nqMJU@strlen.de>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <38ce7c6f-d0ff-4205-9609-ed3843a190c7@redhat.com>

Paolo Abeni <pabeni@redhat.com> wrote:
> On 12/7/26 10:47, Steffen Klassert wrote:
> > Looks like sashiko can find different issues
> > whenever you resend the same patch.

Yes.

> > So I wonder if it really
> > makes sense to mirror the patches back to the list after they
> > are applied. IMHO all the review should happen before the patches
> > are applied. I'd try the next PR without mirroring the paches,
> > like some other subsystems do as well, unless something stands
> > against that from your side.
> 
> Are all the xfrm patches posted on netdev before being merged? i.e.
> are there any patches landing on `ipsec@lists.linux.dev` only?
> 
> In the general case, the Nipa sashiko is slightly more accurate than
> the public sashiko instance, relaying only on the latter could yield
> worse coverage.

The main issue for netfilter is this causes massive delays in the
delivery pipeline. We've had LPEs going unfixed for months because of
this.

At this point, more AI just defers real fixes with little to no gain,
quite the contrary.

All of the AI tools can still run on merged patches and I would
say that 'ignore sashiko, followup' rather than 'iterate until
it doesn't report anything' becomes mandatory.

Alternatively, submaintainers should perhaps split PRs into
two:

One MR with patches (just like its now), so netdev-sashiko eats
and reports on them too AND an 'AI drive by' MR only containing
nitpick fixes that we really don't need to be re-reviewed a second
time.  That MR could then also contain a lot more patches at once
since it would be a pure MR.

As-is, the process is totally broken, IMO.

I am now deleting security@ reports after superficially reading them
because of the large existing backlog.
