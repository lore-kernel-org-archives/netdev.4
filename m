Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011745;
	b=kNESoOv/s3FdP16+GJcFbWNy6uAAZGxGRAaRV4yAgnpkBFR1TFjkgeA0p6VVvWRj7x68
	 fich+fB6wpgJkEaXKQO3icklPfyBFr9+6jWiy5uvI8UWOhhcEMnYdn0JIWjiQm42/wrX0
	 atm0QAxIj1klu8VVVdf0Tk1n2SMkJsmiM6o/yIxVXFeivyRae96icdSjBSDyodN63A6Iu
	 /ESDtYGRlxebpxTxwSUkONyLiz1D3tnKc0D/OpT/rG25TVBz5iI6Sfq4sRtaQBVDOpIsh
	 gW1AK0KzWNfUgE5veu6o1OnagtCXwmaFrunMcBeT/9JCDqf7FLKrCJc8c0WWfOu2QQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LPPRdtV49QubXK/kDOwxLV0G1aV6RqSMcmPH1xMDhcM=;
	b=s1zOTHHZCOd3gGbAY+fmibHakUcklbabBXwpG6MuBRskpDzWAOcmW5xuYVKFv5Gjc1tj
	 IIUFe4bB5nPimdN+47M1s0z7xrhGU3ddXrKL/U2T2Jo7dC7uhmqbKUUfMSCBJ+RYMNU4l
	 tSBGQjIa5RCxfTCZoMGA5LOObxOG9/F6IpTBlvRwucOcySFaeuFZ94dlTb7YWlEJTSTfO
	 YVkoKOoBEWSo2ITrGq+tTz02mbqbpmURcJn5iJaZliKW+1kIAfKj98yrh/f1CUVd7nkdl
	 +CoQ8GzO4Vi7yqoaTa1OfnHGDSpWMHFbzZVywaQYVdpnnn/CPBQbHJV8wAB/dWLYzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdxepBeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6428606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdxepBeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51ED1F000D9;
	Wed, 23 Dec 2026 07:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798011745;
	bh=LPPRdtV49QubXK/kDOwxLV0G1aV6RqSMcmPH1xMDhcM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wdxepBeJg7vsU/AJnml/459uKgPhqXZKc04JdosVjdC1BSM+fc+7PYUb1+ZaxgfTR
	 YZIsVb2gdbfEObrVin3j+qrP3cGSj7wWR6wEkKIQz8bp322UAZrzvGbN2hONZyytKh
	 rDi8hUihIFLbjMF2NaXaj8/SbspYHnYgcmWbYp4w=
Date: Wed, 23 Dec 2026 08:42:21 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Anh Quynh <quynhanhhh75@gmail.com>
Cc: security@kernel.org, mst@redhat.com, jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org
Subject: Re:
Message-ID: <2026122350-generous-editor-0726@gregkh>
References: <CAOzJNUROL0BrCo0rAeizPSF8RCYjxtgQOyjbngrAJwzkfS+NZA@mail.gmail.com>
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
In-Reply-To: <CAOzJNUROL0BrCo0rAeizPSF8RCYjxtgQOyjbngrAJwzkfS+NZA@mail.gmail.com>

On Wed, Dec 23, 2026 at 02:38:02PM +0700, Anh Quynh wrote:
> Reporter: Quynh Anh quynhanhhh75@gmail.com

No subject and sent to security@kernel.org AND a public list at the same
time?  Please point your LLM at our documentation and have it try again :)
