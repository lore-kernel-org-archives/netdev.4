Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521032;
	b=SAaybGesXIIcedLtf2q5s+VzAY+nKGhwuTPD/uOr5i1chsaTSxL7vXRAm0NSMhhH60CQ
	 ITG2cwxVmRHBkpAUcqJhvgOZG6hTKWYIOgeKMLP3I8hgF7b9ynNjyv4tQHkP90SX6y9c8
	 iQD6RbLlpvoCDxXRkmgRcmjoqtnY4EDCmUUTUu4N/wXsIyWoADbWe0M7rIPaQcn2LSZck
	 Wu/NuQCR/xPvOLsns6qPTuqqCxIgGFEwCeIWjgEe6E1w8UwxOnrrvNW0fAWyAaEs+8msp
	 or7auefzsZGbXE2rc8l6HPkYydwxTHLGPSNGd/9izqjToWGMrMUNPJzePPIwmGfgRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521032;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pbgiGXfgxisaGDJMraZlNPYWOqoWmI5Dd/SPWNwkfeQ=;
	b=m4nuFR7GmrLUMHJWMi62nz2awxtONggo/mCE2a1n4pOK67mJ6ZjgqAm4R7AAlbXtah13
	 hM2wjEE+uLHZ7QP0alXedHfyMx5pnVIdH/GP7pwBAxrfOZ2XSJpyKisdE3MlX306MXywK
	 IFdhNRVxEWKeKnzFa9V3Y/rnHpID/ALc6xrS1OjgwvG+UR6+38hOVZjQPoHG+PlcAJDuU
	 o+5ghp/vsfWR7VrEr0whVSCjdFxZ7hCsrDq1e1HTJzqHYUteVQw+DyV0NE+N28+blyqxq
	 ZLgP44Qhi1CkxbogLyGYf4zoLgiqupLW2jhxUz0eWTT5GwDy7qYSA2aVBaX8bJjB/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RR4/Fudu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBF3606A336
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR4/Fudu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876871F00AC4;
	Thu, 17 Dec 2026 15:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521032;
	bh=pbgiGXfgxisaGDJMraZlNPYWOqoWmI5Dd/SPWNwkfeQ=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=RR4/FudurvBJIunoc3ksSxIYR+8D2fKU3RfOKWXnl2o73ERVAD4qd0Ns0LhOxvSdm
	 bXmyxcM6OvafQJpi1kM072BwAttPivosKgJsCV1Lk8f7pDpxH/T5kYL2+1oCWsNEu2
	 M2wflWDpPKDRPSI8e+yRLNUr4Zs49amaVkY8dnxw38iYdsnXuoaymfCmhK1M5gxtPy
	 eoAadnfwof5iyfS6L9+j6UkVa8dmacB7CdMBBpTvBWLcXKv0lFHmOj4HnIG0n3i2+n
	 DxVTQRHQXDkF5jJG7hN8DGkjoqvLq7xTULTI625rqN4UXuPV8g+D27XRLSU2leNs/j
	 4A58FI1pMR0eQ==
Message-ID: <e2ae0b68-71ab-4008-b21a-bbf1749b8e4f@kernel.org>
Date: Thu, 17 Dec 2026 08:23:51 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] lib: validate UTF-8 continuation bytes when escaping
Content-Language: en-US
To: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
References: <20261216221337.942426-1-stephen@networkplumber.org>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261216221337.942426-1-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 4:13 PM, Stephen Hemminger wrote:
> esc_ctl() takes the length of a multibyte sequence from the lead byte
> and skips that many bytes without checking them, so any byte hidden
> behind a lead byte is never escaped:
> 
>   name of "\xc2\x22" passes the double quote through unchanged
> 
> ss wraps process names in users:(("name",pid=N)), so an owner can pick
> a name that closes the quote or carries a terminal escape sequence.
> 
> Check that the bytes covered by a lead byte are continuations, and fall
> back to esc_all() when they are not.  Also replace the two byte C1
> controls, U+0080 to U+009F, which the single byte test cannot see.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---
>  lib/escape.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 

another set that I only received 1 of the patches in the set.

